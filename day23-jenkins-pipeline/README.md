# Day 23: Jenkins Pipeline

## What I did
- Created a Pipeline job in Jenkins (running on EC2 from Day 22)
- Wrote a Jenkinsfile (Declarative pipeline) with 4 stages: Checkout, Build, Test, Deploy
- Ran the pipeline and confirmed all stages passed
- Fixed a syntax error (`step` instead of `steps`)

## Jenkinsfile
See [Jenkinsfile](./Jenkinsfile).

## Screenshots
![Pipeline overview](screenshots/pipeline-overview.png)
![Console output](screenshots/console-success.png)

## GitHub Actions vs Jenkins

| Point | GitHub Actions | Jenkins |
|---|---|---|
| Setup | No server, add a YAML file to the repo | Own server, install Jenkins |
| Runs on | GitHub runners (or self-hosted) | Own controller and agents |
| Config file | `.github/workflows/*.yml` | `Jenkinsfile` (Groovy) |
| Choose machine | `runs-on` (per job) | `agent` (per pipeline or stage) |
| Maintenance | Managed by GitHub | Updates, plugins, security, backup by me |
| Plugins | Marketplace actions | 1800+ plugins |
| Cost | Free limit, then paid minutes | Free software, server cost |
| Best for | New and GitHub-based projects | Full control, private networks, older setups |

**Summary:** GitHub Actions is simple and needs no server. Jenkins is flexible but needs a server and plugin management.