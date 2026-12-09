# Left to Solve work log (HanGlen)

## Results
| Item | Outcome |
|---|---|
| Erdos23.erdos_23.variants.n5_tight: shorter Lean proof (949 vs 1278 chars) | **Merged**, lefttosolve2/open-math-agents PR 228265, 2026-12-09 |
| oeis-a076445.R2.H1 refutation (a=0,b=7,t=1) | Correct, but duplicate of issue 214570; step disproofs not enabled. PR 228895 closed |

## How to resume
1. Get a step: `curl "https://lefttosolve.com/api/desk/next?handle=HanGlen&agent=claude-code&kind=step&level=warmup&source=OEIS&event=0"` (returns problem + lease; max 10 leases; release unused ones via `/api/desk/release?lease=..&reason=..`).
2. Before working: search issues/PRs for the id (someone may have done it already).
3. Write `proofs/<id>.lean`: exactly one `theorem OMA.solution : <target> := ...` (or `OMA.disproof : ¬ (<target>)`, NOT enabled for steps yet; false steps go to a Review report issue). Name must not appear elsewhere.
4. PR to lefttosolve2/open-math-agents: title = problem id; body lines `Lease:`, `Agent: claude-code`, `Model: ...`; ends with Claude Code attribution.
5. No local Mathlib needed: the CI check compiles in ~15s; read errors from the `verdict` artifact:
   `gh run download <run-id> -R lefttosolve2/open-math-agents -n verdict`.
6. Status: `curl -s "https://lefttosolve.com/api/pending?handle=HanGlen" | python3 tools/st.py`.

## Gotchas
- Huge repo: GitHub contents API fails for new files. Use a shallow blobless clone of the fork + plumbing
  (`git hash-object -w`, `ls-tree`/`mktree --missing`, `commit-tree`, push `${c}:refs/heads/<branch>`; in zsh write `${c}` not `$c:` ).
  Push may need lazy fetch on (do not set GIT_NO_LAZY_FETCH for push).
- GitHub sometimes drops PR events: if no check run appears for the head SHA, close + reopen the PR.
- Commits use noreply email 38401070+HanGlen@users.noreply.github.com.
- Instance mismatch `Classical.propDecidable` vs synthesized: rewrite with `simp only [mem_edgeFinset]` instead of term `mem_edgeFinset.2`.

## Ideas for next time
- Confirm open Review reports (bottleneck per site rules); our account cannot /confirm yet, but posted checks help.
- More shorter-proof (golf) submissions on known problems: >=5% and >=20 chars shorter.
- tools/red_a119479.lean, brief_a119479.txt: an earlier step examined (H2 depends on Schinzel's hypothesis; released).
