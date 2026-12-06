

## Part 1

### Question 1
Problem 1: Developers and operations work separately (silos) and blame each other when a release breaks. DevOps fixes this with shared ownership: both teams work together, share responsibility for the release, and hold blameless reviews.

Problem 2: Releases happen only every three months, so each release is huge, risky and slow, while features finished in two weeks sit waiting. DevOps fixes this with CI/CD: automated builds and tests, and small releases made often, so each change is easier to test and to roll back.

### Question 2
| Stage | Free tool |
|---|---|
| 1. Plan | GitHub Issues |
| 2. Code | Git |
| 3. Build | Docker |
| 4. Test | GitHub Actions (automated tests) |
| 5. Release | GitHub Releases |
| 6. Deploy | GitHub Actions |
| 7. Operate | systemd |
| 8. Monitor | Prometheus |

### Question 3
- Culture: hold a short weekly team meeting and review mistakes without blaming anyone.
- Automation: set up a script or GitHub Actions workflow to run tests on every push.
- Lean: keep changes small, use short branches, and remove steps that waste time.
- Measurement: track how often we merge and how long a pull request takes to be reviewed.
- Sharing: write a README and tips so teammates can learn from each other, and review each other's pull requests.

### Question 4
(a) The four DORA metrics are:
- Deployment frequency (speed)
- Lead time for changes (speed)
- Change failure rate (stability)
- Time to restore service (stability)

(b) Three Ways:
- An automated test that fails a push within minutes: Feedback.
- A blameless review after an outage: Continual learning.
- Releasing small changes every day instead of one big release every quarter: Flow.
