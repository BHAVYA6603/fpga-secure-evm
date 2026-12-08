"""Automated verification tests for Secure FPGA-Based EVM FSM logic."""

import unittest

from simulator.evm_sim import FpgaEvmFSM, SEVEN_SEG_MAP


class FpgaEvmTests(unittest.TestCase):
    def test_unauthorized_vote_blocked(self) -> None:
        evm = FpgaEvmFSM()
        res = evm.step(reset=False, vote_enable=False, candidate_btn=0b001)
        self.assertEqual(res.state, "IDLE")
        self.assertFalse(res.vote_done)
        self.assertEqual(res.counts, (0, 0, 0))

    def test_duplicate_vote_prevented_and_multi_button_rejected(self) -> None:
        evm = FpgaEvmFSM()
        evm.step(reset=False, vote_enable=True, candidate_btn=0b000)

        # Simultaneous button press (0b101) must not record a vote
        invalid = evm.step(reset=False, vote_enable=True, candidate_btn=0b101)
        self.assertFalse(invalid.vote_done)
        self.assertEqual(invalid.state, "READY")

        # Valid vote for Candidate 2
        valid = evm.step(reset=False, vote_enable=True, candidate_btn=0b010)
        self.assertTrue(valid.vote_done)
        self.assertEqual(valid.display_value, 2)
        self.assertEqual(valid.seven_seg, SEVEN_SEG_MAP[2])
        self.assertEqual(valid.counts, (0, 1, 0))

        # Second attempt in same voter authorization window triggers duplicate_vote
        dup = evm.step(reset=False, vote_enable=True, candidate_btn=0b001)
        self.assertFalse(dup.vote_done)
        self.assertTrue(dup.duplicate_vote)
        self.assertEqual(dup.counts, (0, 1, 0))

    def test_multi_voter_tally_and_reset(self) -> None:
        evm = FpgaEvmFSM()
        for btn in (0b001, 0b100, 0b001):
            evm.step(reset=False, vote_enable=True, candidate_btn=0b000)
            evm.step(reset=False, vote_enable=True, candidate_btn=btn)
            evm.step(reset=False, vote_enable=False, candidate_btn=0b000)

        self.assertEqual(evm.counts, [2, 0, 1])

        rst = evm.step(reset=True, vote_enable=False, candidate_btn=0b000)
        self.assertEqual(rst.counts, (0, 0, 0))
        self.assertEqual(rst.state, "IDLE")


if __name__ == "__main__":
    unittest.main()
