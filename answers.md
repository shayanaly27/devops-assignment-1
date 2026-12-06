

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

## Part 2, Task 3

Commands:
```
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep ERROR server.log | wc -l
grep WARN server.log | wc -l
grep ERROR server.log | grep disk
```

Output:
```
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```

Explanation: `grep ERROR` selects the lines containing ERROR and `wc -l` counts them through the pipe, so there are 5 ERROR lines and 2 WARN lines. Piping the ERROR lines into a second `grep disk` keeps only the lines with both words, giving three "ERROR disk full" lines.

## Part 2, Task 5

Commands:
```
whoami
groups
sudo apt update
```

Output:
```
shayan
shayan adm cdrom sudo dip plugdev users
Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Hit:2 http://security.ubuntu.com/ubuntu resolute-security InRelease
Get:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease [137 kB]
Hit:4 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Get:5 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Packages [960 kB]
Get:6 http://archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Packages [439 kB]
Fetched 1536 kB in 2s (797 kB/s)
122 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

Explanation: I am the user `shayan`, and I belong to the `sudo` group, which allows me to run commands as root. It is safer to use sudo for single commands than to stay logged in as root, because I get root rights only for that one command, the use is logged and needs my password, and a typo cannot damage the whole system the way it could in a permanent root shell.

## Part 3, Task 3

Commands:
```
echo "DevOps assignment 1" >> README.md
git status
git add README.md
git status
git commit -m "Update README"
git status
```

Output:
```
On branch main
Your branch is up to date with 'origin/main'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")

On branch main
Your branch is up to date with 'origin/main'.

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   README.md

[main db7d551] Update README
 1 file changed, 1 insertion(+)

On branch main
Your branch is ahead of 'origin/main' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
```

Explanation:
- After editing README.md, the change is in the **working directory** (modified, not staged).
- After `git add README.md`, the change is in the **staging area**.
- After `git commit`, the change is in the **repository** (the local commit history).

## Part 4, Task 2

Commands:
```
echo "Hello from main" > greeting.txt
git add greeting.txt && git commit -m "Add greeting"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git commit -am "Greeting from A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git commit -am "Greeting from B"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt
```

Output (the conflict):
```
Updating 9076c06..091454a
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
```

greeting.txt with the conflict markers:
```
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

Resolution: I edited the file to keep both greetings and removed the markers, then committed.

Commands:
```
printf 'Hello from A\nHello from B\n' > greeting.txt
git add greeting.txt
git commit -m "Resolve conflict: keep both greetings"
git log --oneline --graph
```

Output:
```
*   d8277e5 Resolve conflict: keep both greetings
|\  
| * 53acff4 Greeting from B
* | 091454a Greeting from A
|/  
* 9076c06 Add greeting
* 8d64032 Edit notes.md
* e44717b Add notes.md
* 86d9090 Part 2: tasks 3 and 5, Part 3 task 3
* 8b3857c Part 2: tasks 1-2
* 524cad6 Part 1: concepts, Part 3 task 3
* db7d551 Update README
* c23d609 Add screenshots
* 8755bde Part 3 task 1: add screenshot
```

Explanation:
- `<<<<<<< HEAD` marks the start of the version from my current branch (main, which already had branch-a merged in), here "Hello from A".
- `=======` separates the two versions of the same lines.
- `>>>>>>> branch-b` marks the end of the incoming version from branch-b, here "Hello from B".
- Git could not resolve this by itself because both branches changed the same line of the same file in different ways after they split. Git cannot know which text I want, or whether I want both, so it stops and asks me to decide.
- The first merge (branch-a) was a fast-forward because main had no new commits. The second merge (branch-b) conflicted because main now contained A's change.

![Part 4 Task 2](screenshots/p4t2.png)

## Part 4, Task 3

Partner: PARTNER_NAME

- My pull request to my partner's repo: PASTE_LINK_1
- My partner's pull request to my repo: PASTE_LINK_2

Review: I left two comments on my partner's pull request, one on a specific line in Files changed, then approved it and merged it.

## Part 4, Task 4

Closed issue: https://github.com/shayanaly27/devops-assignment-1/issues/1

## Part 6, Task 1: sys_report.sh

Script:
```bash
#!/bin/bash
HOST=$(hostname)
TODAY=$(date +%F)
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage of /:"
df -h /
```

Output of one run:
```
Hostname: DESKTOP-M1O32U8
Date: 2026-12-07
User: shayan
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.6G  955G   1% /
```

Explanation: `$(hostname)` and `$(date +%F)` are command substitution. They run the command and store its output in the variables HOST and TODAY. `date +%F` gives the format YYYY-MM-DD.

## Part 6, Task 2: backup_linux.sh

Script:
```bash
#!/bin/bash
SRC="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TS=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SRC" ]; then
    echo "Error: source folder $SRC does not exist" >&2
    exit 1
fi

mkdir -p "$DEST"
tar -czf "$DEST/linux-$TS.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $DEST/linux-$TS.tar.gz"
```

Normal run and archive contents (`tar -tzf`):
```
Error: source folder /home/shayan/assignment/linux does not exist
linux/
linux/report.txt
linux/server.log
linux/run.sh
linux/data/
linux/data/archive/
linux/data/reports/
```

Source folder renamed, script run again, then `echo $?`:
```
Error: source folder /home/shayan/assignment/linux does not exist
exit code: 1
```

Explanation: The script builds the timestamp with `date +%Y-%m-%d-%H%M`, creates the backup folder with `mkdir -p`, and archives the folder with `tar -czf`. If the source folder is missing, it prints an error and exits with code 1, which the output above shows.

![Part 6 Task 2](screenshots/p6a.png)

## Part 6, Task 3: site_check.sh

Script:
```bash
#!/bin/bash
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$CODE" = "200" ]; then
    echo "OK"
else
    echo "FAIL $CODE"
    exit 1
fi
```

With apache2 running, then `echo $?`:
```

## Part 6, Task 4: cron

Commands:
```
crontab -e
crontab -l
tail ~/assignment/cron.log
```

Output of `crontab -l`:
```
*/2 * * * * /home/shayan/devops-assignment-1/scripts/site_check.sh >> /home/shayan/assignment/cron.log 2>&1
```

Last lines of the log:
```
OK
```

Time fields (not installed):
- (a) Every day at 14:30: `30 14 * * *`
- (b) Monday to Friday at 06:00: `0 6 * * 1-5`

Explanation: `*/2` in the minute field means every 2 minutes. `>> file 2>&1` appends normal output and errors to the log. I used absolute paths because cron does not run in my current folder.

![Part 6 Task 4](screenshots/p6c.png)
