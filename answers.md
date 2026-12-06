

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

## Part 2, Task 1

Commands:
```
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
```
/home/shayan/assignment/linux:
data

/home/shayan/assignment/linux/data:
archive  reports

/home/shayan/assignment/linux/data/archive:

/home/shayan/assignment/linux/data/reports:
```

Explanation: `mkdir -p` creates the whole path and any missing parent folders in one command. `ls -R` lists the folders recursively, so I can see both `reports` and `archive` inside `data`.

## Part 2, Task 2

Commands:
```
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

Output:
```
total 4
drwxr-xr-x 4 shayan shayan 4096 Dec  7 01:00 data
-rw-r----- 1 shayan shayan    0 Dec  7 01:01 report.txt
-rwxr-xr-- 1 shayan shayan    0 Dec  7 01:01 run.sh
```

Explanation: The assignment writes `rwr-----`, which looks like a typo, so I used `rw-r-----`, which is 640.
- report.txt = 640: the owner can read and write (6), the group can only read (4), others have no access (0).
- run.sh = 754: the owner can read, write and execute (7), the group can read and execute (5), others can only read (4).

![Part 2 Task 2](screenshots/p2t2.png)
