# Day 20-b: GitHub Actions Basics

Practice repo: https://github.com/Sk-Minhaj/github-actions-practice-

## What I did
- Created a workflow `.github/workflows/hello.yml`
- Triggered it manually with `workflow_dispatch`
- Added a `checkout` step so the runner has my repo files
- Ran `whoami`, `pwd`, `date`, `ls` to see inside the runner
- Created `ci.yml` that runs on every push to `main`
- Added a repository secret and used it in a step (masked as `***` in logs)

## Concepts
Workflow, Event, Job, Step, Action, Runner, Secrets

## Issue I faced
Job stayed queued with `ubuntu-latest` ("Waiting for a runner").
Fixed by using `runs-on: ubuntu-24.04`.

## Learned
- Every job runs on a fresh GitHub-hosted VM, deleted after the job
- A step can have `run` or `uses`, not both
- Without `checkout`, the runner has no repo files
- Secrets are hidden in logs