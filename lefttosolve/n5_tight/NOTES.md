# Left to Solve: Erdos23.erdos_23.variants.n5_tight (shorter proof)

- Problem: https://lefttosolve.com/p/Erdos23.erdos_23.variants.n5_tight
- Existing merged proof: 1278 chars (prooflen.py). Candidates: final_A.lean (829), final_B.lean (826).
- T.lean = both variants in one file for one local compile (local compile ≈ 3.5 h on this machine).
- Fixed so far: CliqueFree via is3Clique_iff (Mathlib's CliqueFree.comap needs an injective copy);
  `rw [show 25 = ...]` also rewrote `Fin 25`, replaced by `refine (le_of_eq ...).trans ?_`.
- Not yet checked: the two bullets after `card_le_card_of_forall_subsingleton`.
