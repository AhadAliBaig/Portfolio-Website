## Agent skills

### Issue tracker

Issues and specs are GitHub issues on this public repo, managed with the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

Default five roles (needs-triage, needs-info, ready-for-agent, ready-for-human, wontfix), applied as GitHub labels. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `CONTEXT.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

## Private details

This repo and its GitHub issues are public. Anything committed, or posted in an issue, comment or PR, can be read by anyone.

Private details include server IPs, hostnames, ports, SSH or nginx internals, DNS and registrar account details, keys, tokens, email addresses, and anything about the user's finances or personal life.

- **Flag them.** When an issue, spec, comment, commit or PR would include a private detail, stop and tell the user what it is before posting. Write the public version without it, describing the change in general terms.
- **Maintain them locally.** Record the private detail in the matching gitignored note instead, and keep that note current when the detail changes:
  - `Server Notes.md`: server setup, nginx, deploys
  - `Domain Setup Log.md`: domain, DNS, registrar
  - `Session Handoff.md`: in-progress work between sessions
  - `Long Run Plans.md`: longer term plans
- **Never** move content from those notes into a commit, issue or PR without asking the user first.
