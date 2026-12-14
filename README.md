# .github

Default community health files, issue and discussion templates, and reusable repository rulesets for my GitHub repositories.

GitHub applies the community files in this repository to every repository on my account that does not define its own version.

## What is inside

| Path | Purpose |
| --- | --- |
| `CODE_OF_CONDUCT.md` | Expected behavior in the community |
| `CONTRIBUTING.md` | How to report bugs, suggest ideas, and send changes |
| `SECURITY.md` | How to report vulnerabilities privately |
| `SUPPORT.md` | Where to get help and how to support the projects |
| `ACCESSIBILITY.md` | Accessibility commitment and how to report barriers |
| `FUNDING.yml` | Sponsorship links (fill in when ready) |
| `PULL_REQUEST_TEMPLATE.md` | Default pull request template |
| `ISSUE_TEMPLATE/` | Bug report, feature request, and question templates |
| `DISCUSSION_TEMPLATE/` | Forms for the Ideas and Q&A discussion categories |
| `CODEOWNERS` | Code owner for this repository (not inherited by other repositories) |
| `rulesets/` | Ready-to-import branch and tag rulesets, plus a script to apply them |

## Rulesets

The `rulesets/` folder holds a reusable pack of repository rules:

- `protect-default-branch.json`: blocks deletion and force pushes on the default branch and requires changes to go through a pull request with resolved conversations.
- `protect-tags.json`: protects `v*` tags from being deleted, moved, or overwritten.

### Apply with the GitHub CLI

```bash
gh auth login
./rulesets/apply-rulesets.sh owner/repository
```

To apply only one file:

```bash
./rulesets/apply-rulesets.sh owner/repository rulesets/protect-tags.json
```

### Apply through the web interface

In the target repository, go to **Settings > Rules > Rulesets > New ruleset > Import a ruleset** and upload one of the JSON files.

## Notes

- Some files, such as `CODEOWNERS`, `LICENSE`, and workflows, are not inherited and must live in each repository.
- Issue and discussion forms only appear in repositories that have the related features enabled.

## License

Released under the [MIT License](LICENSE).
