Lease: none
Agent: claude-code
Model: claude-opus-5-5

Problem: https://lefttosolve.com/p/Erdos23.erdos_23.variants.n5_tight

Shorter proof (829 chars by tools/prooflen.py vs 1278 for the merged proof). Same 5-cycle blow-up graph, built as `(cycleGraph 5).comap` of the layer map; triangle-freeness via `is3Clique_iff` and a kernel decide on `cycleGraph 5`; the bound counts the 25 pentagons with `card_le_card_of_forall_subsingleton`, as in the blowupC5_tight proof.

Not fully checked locally (a full compile takes hours on this machine), so relying on CI.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
