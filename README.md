# IPTV-Monitoring-Automation
A Linux-based IPTV monitoring project using Bash, Python, and cron to automate stream availability checks.
# IPTV Stream Monitoring & Playlist Automation

**Personal project | Linux, Bash, Python, cron, curl, M3U playlists**

## Project overview

I built a small IPTV setup as a hands-on Linux and networking project using an Android device running Termux and a Debian environment. The system uses a Python-based script and an M3U playlist to make publicly listed live-TV streams accessible to a Samsung Smart TV. I also created a Bash monitoring script and scheduled it with cron to run every five minutes, writing results to a log file.

The part most relevant to an automation role is the **scheduled monitoring workflow**: a repetitive check runs automatically, and its output can be reviewed later instead of checking streams manually.

## The problem I wanted to solve

When a playlist contains multiple streaming channels, it can be hard to tell which ones are available without checking them individually. I wanted to practice using Linux scripts, scheduled tasks and logs to make those checks more repeatable.

## What I built

- **Linux environment:** Set up Termux with Debian on an Android device for a lightweight home lab.
- **Playlist workflow:** Worked with `.m3u` playlist data and a Python script / `curl` to serve or obtain stream information for testing on a Samsung Smart TV.
- **Automated monitoring:** Wrote a `monitor.sh` script to check stream availability.
- **Scheduling:** Configured a cron job to run the monitoring script every **5 minutes**.
- **Logging:** Recorded monitoring results in `iptv.log`, including `ONLINE` and `OFFLINE` entries.
- **Basic reporting:** Used Linux commands such as `grep` and `wc -l` to count results and review availability.

## Workflow

```text
Public live-TV playlist / test streams
                |
                v
      IPTV playlist workflow
                |
                v
         Samsung Smart TV

        cron (every 5 min)
                |
                v
           monitor.sh
                |
                v
            iptv.log
                |
                v
   Review ONLINE/OFFLINE counts
```

## What this demonstrates

| Skill | Evidence in project |
| --- | --- |
| Automation | cron runs checks without manual intervention |
| Scripting | `monitor.sh` and Python-based setup |
| Linux administration | Working in Debian / Termux |
| Monitoring and logging | `iptv.log` records results for later review |
| Troubleshooting | Checking stream availability and investigating offline results |
| Networking and integration | Playlist URLs and Smart TV playback testing |

## Tools and technologies

- Android / Termux / Debian Linux
- Bash shell scripting
- `cron`
- Python
- `curl`, `grep`, `wc`
- M3U playlists
- Samsung Smart TV (test client)

## Results and lessons learned

I successfully tested playlist playback on a Samsung Smart TV and set up recurring monitoring that produced log entries I could analyze. The project helped me practice **automating repetitive checks**, organizing operational data, and troubleshooting a lightweight service running on Linux.

This is a **personal learning project**, not a production monitoring platform. It does not claim enterprise-grade alerting, retries or uptime guarantees.

## Evidence to add before sharing

1. A screenshot of the saved cron schedule (`crontab -l`).
2. A screenshot or redacted excerpt of `iptv.log` showing recent `ONLINE` and `OFFLINE` checks.
3. A screenshot of your `monitor.sh` (or the script file itself, after removing passwords, tokens and private network details).
4. Optional: a screenshot of the playlist displaying on the TV (avoid copyrighted channel content).

**Privacy and copyright note:** Share only your own scripts, configuration examples and permissible public test streams. Do not upload secrets, private IP details you do not want public, paid IPTV credentials, or copyrighted media.

## Future improvements

- Separate configuration from the monitoring script.
- Add clearer timestamps, error handling and useful failure messages.
- Generate an availability summary from logs.
- Add notifications for repeated failures.
- Document setup and recovery steps so others can run the project.

## How this relates to an IT automation role

This project shows how I approach a manual activity, identify a repeatable check, and automate it with a scheduled script and logging. I would like to apply the same principles to business workflows such as record synchronization, notifications and operational reporting.
