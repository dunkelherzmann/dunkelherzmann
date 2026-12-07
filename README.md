# Building software without writing code

I work in technical support. I've never been trained as a programmer, and I don't write code. Even so, since the start
of November I've built six desktop apps and started on Android, all public on GitHub. The goal is for every desktop
app to run on macOS, Linux and Windows:

| &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | App | What it's for | Status |
|:-:|---|---|---|
| <img src="https://raw.githubusercontent.com/dunkelherzmann/herbs-terminal/main/app/assets/icon-256.png" alt="" width="40" height="40"> | **[Herb's Terminal](https://github.com/dunkelherzmann/herbs-terminal)** | A terminal for administrators: every tab pairs a shell with a file explorer that follows it over SSH | [Available](https://github.com/dunkelherzmann/herbs-terminal/releases/latest) |
| <img src="https://raw.githubusercontent.com/dunkelherzmann/herbs-download-manager/main/app/assets/icon-128.png" alt="" width="40" height="40"> | **[Herb's Download Manager](https://github.com/dunkelherzmann/herbs-download-manager)** | Downloads over many connections and mirrors, with an Android app | [Available](https://github.com/dunkelherzmann/herbs-download-manager/releases/latest) |
| <img src="https://raw.githubusercontent.com/dunkelherzmann/ptz-control/main/linux/res/icons/128.png" alt="" width="40" height="40"> | **[PTZ Control](https://github.com/dunkelherzmann/ptz-control)** | Reads and sets pan, tilt and zoom on ONVIF and Axis cameras | [Available](https://github.com/dunkelherzmann/ptz-control/releases/latest) |
| <img src="https://raw.githubusercontent.com/dunkelherzmann/herbs-contacts-optimizer/main/app/assets/icon-256.png" alt="" width="40" height="40"> | **[Herb's Contacts Optimizer](https://github.com/dunkelherzmann/herbs-contacts-optimizer)** | Cleans up address books: duplicates, merges, repairs and country codes | [Available](https://github.com/dunkelherzmann/herbs-contacts-optimizer/releases/latest) |
| <img src="https://raw.githubusercontent.com/dunkelherzmann/gallery-syncer/main/app/assets/icon-256.png" alt="" width="40" height="40"> | **[Gallery Syncer](https://github.com/dunkelherzmann/gallery-syncer)** | Moves photos and videos, with their metadata, between a folder, Immich, iCloud Photos, Google Photos and Google Drive | [Available](https://github.com/dunkelherzmann/gallery-syncer/releases/latest) |
| <img src="https://raw.githubusercontent.com/dunkelherzmann/master-control/main/app/assets/icon.png" alt="" width="40" height="40"> | **[Master Control](https://github.com/dunkelherzmann/master-control)** | Lets AI coding agents see and drive a computer, and watch what an app does | [Available](https://github.com/dunkelherzmann/master-control/releases/latest) |
| <img src="https://raw.githubusercontent.com/dunkelherzmann/remixer/main/icon/preview/icon-192.png" alt="" width="40" height="40"> | **[Herb's Remixer](https://github.com/dunkelherzmann/remixer)** | Splits, identifies and tags music (Android) | Early&nbsp;work |

AI coding agents write all the code. My job is the part around it.

## What I actually do

**I decide what the app should do, and how it should feel.** I study the apps that already do each part well, even
ones from other fields, and take the ideas that are proven to work. Then the agent builds our own version and fills
in what nobody does yet.

**I judge results, not code.** I run every build. When something looks unfinished, behaves oddly or misreads what I
meant, I say so. A feature counts as working only when a test has exercised it on every platform.

**I turn corrections into rules.** When I correct the agent, the correction becomes a written rule it reads at the
start of every session. Some examples: menus live inside the window on every platform; secrets never go in the
system keychain; confirmations default to Cancel; a first version must already look finished.

**I keep the process simple.** Every change goes through a branch and a pull request. Tests run on three machines,
the agents land their own work once it passes, and new apps start on the Mac until the prototype is right.

## The setup

- **Three computers:** a Mac that coordinates, plus a Linux laptop and a Windows PC for building and testing their
  versions.
- **Master Control,** my own tool, lets the agents use the Linux and Windows desktops the way a person would, so
  they test the real app rather than a mock-up.
- **A learning loop** reads the agents' session logs. It finds repeated steps, failures and corrections, and turns
  them into scripts and rules, so the same mistake costs less the second time and isn't made a third.
- **A Commander** coordinates crews of agent sessions working in parallel. Each session pulls the next piece of a
  job from a work board, much like a download split into segments.
- **Three fresh-eyed checks:** a Reviewer reads every change before it merges, an Adversary checks every "done"
  claim, and a Designer judges the look before I see it.
- **Heavy jobs wait their turn** on each machine. When a machine goes down, its work moves to the others.
- **Hooks block** the few mistakes that matter most, such as pushing straight to the main branch.

## What I've learned

1. **Being clear matters more than knowing code.** Most bad results trace back to an unclear request, not to the
   agent.
2. **Never trust "it works" without proof.** Check against something the code can't fool: a real device, a recorded
   result, a second tool.
3. **Rules pile up.** Every correction feels worth keeping, and soon the agent reads pages of them each session.
   Pruning is part of the job.
4. **Short sessions beat long ones.** One task per session costs less and goes wrong less often.

## Why this matters for my work

Support engineering is about understanding a system from the outside, reproducing problems and explaining them
plainly. Directing AI agents uses the same skills: specify, verify, explain. These projects show that I can take
an idea from a sentence to a tested app, with all three platforms as the goal.
