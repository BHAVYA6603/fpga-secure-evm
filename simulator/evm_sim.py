"""Bit-accurate Python behavioral replica of rtl/evm_control.v and rtl/seven_seg_display.v."""

from dataclasses import dataclass

SEVEN_SEG_MAP: dict[int, int] = {
    0: 0b11000000,
    1: 0b11111001,
    2: 0b10100100,
    3: 0b10110000,
    4: 0b10000000,
}


@dataclass(frozen=True)
class EvmStepResult:
    """Outputs of one clock edge of the EVM FSM."""

    state: str
    display_value: int
    seven_seg: int
    vote_done: bool
    duplicate_vote: bool
    counts: tuple[int, int, int]


class FpgaEvmFSM:
    """Models the hardware security FSM in rtl/evm_control.v."""

    def __init__(self) -> None:
        self.state = "IDLE"
        self.display_value = 0
        self.counts = [0, 0, 0]

    def step(self, reset: bool, vote_enable: bool, candidate_btn: int) -> EvmStepResult:
        if reset:
            self.state = "IDLE"
            self.display_value = 0
            self.counts = [0, 0, 0]
            return EvmStepResult(
                state=self.state,
                display_value=0,
                seven_seg=SEVEN_SEG_MAP[0],
                vote_done=False,
                duplicate_vote=False,
                counts=(0, 0, 0),
            )

        vote_done = False
        duplicate_vote = False
        valid_onehot = candidate_btn in (0b001, 0b010, 0b100)
        any_btn = candidate_btn != 0

        if self.state == "IDLE":
            self.display_value = 0
            if vote_enable:
                self.state = "READY"
        elif self.state == "READY":
            if not vote_enable:
                self.state = "IDLE"
            elif valid_onehot:
                if candidate_btn == 0b001:
                    self.counts[0] += 1
                    self.display_value = 1
                elif candidate_btn == 0b010:
                    self.counts[1] += 1
                    self.display_value = 2
                else:
                    self.counts[2] += 1
                    self.display_value = 3
                vote_done = True
                self.state = "VOTED"
        elif self.state == "VOTED":
            self.display_value = 4
            if not vote_enable:
                self.state = "IDLE"
            elif any_btn:
                duplicate_vote = True

        return EvmStepResult(
            state=self.state,
            display_value=self.display_value,
            seven_seg=SEVEN_SEG_MAP.get(self.display_value, 0b11111111),
            vote_done=vote_done,
            duplicate_vote=duplicate_vote,
            counts=(self.counts[0], self.counts[1], self.counts[2]),
        )


def main() -> None:
    evm = FpgaEvmFSM()
    sequence = [
        ("Reset", True, False, 0b000),
        ("Unauthorized press blocked", False, False, 0b001),
        ("Voter 1 authorized", False, True, 0b000),
        ("Voter 1 casts C1", False, True, 0b001),
        ("Voter 1 duplicate blocked", False, True, 0b010),
        ("Disable window", False, False, 0b000),
        ("Voter 2 authorized", False, True, 0b000),
        ("Multi-button press rejected", False, True, 0b011),
        ("Voter 2 casts C3", False, True, 0b100),
    ]
    for label, rst, en, btn in sequence:
        res = evm.step(reset=rst, vote_enable=en, candidate_btn=btn)
        print(
            f"{label:28s} | state={res.state:5s} | vote_done={str(res.vote_done):5s} | "
            f"dup={str(res.duplicate_vote):5s} | counts={res.counts}"
        )


if __name__ == "__main__":
    main()
