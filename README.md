# Building software without writing code

I work in technical support. I've never been trained as a programmer, and I don't write code. Even so, since the start
of November I've built six desktop apps and started on Android, all public on GitHub. The goal is for every desktop
app to run on macOS, Linux and Windows:

- **[Herb's Terminal](https://github.com/dunkelherzmann/herbs-terminal)**: a terminal for administrators, written in Rust and the same on macOS, Linux and Windows. Every tab pairs a shell with a file explorer that follows it over SSH.
- **[Herb's Download Manager](https://github.com/dunkelherzmann/herbs-download-manager)**: fetches a file over many connections and mirrors at once, has a queue and a scheduler, joins HLS and DASH streams without re-encoding, and comes with a browser extension. An Android version shares its Rust core.
- **[PTZ Control](https://github.com/dunkelherzmann/ptz-control)**: reads and sets pan, tilt and zoom on ONVIF and Axis cameras, directly or through an SSH host.
- **[Herb's Contacts Optimizer](https://github.com/dunkelherzmann/herbs-contacts-optimizer)**: cleans up address books. It finds duplicates, merges and repairs contacts, adds country codes, and reads and writes vCard, CSV, Excel, LDIF, jCard and xCard.
- **[Gallery Syncer](https://github.com/dunkelherzmann/gallery-syncer)**: moves photos and videos, with their dates, places and albums, between a folder, Immich, iCloud Photos, Google Photos and Google Drive.
- **[Master Control](https://github.com/dunkelherzmann/master-control)**: lets AI coding agents see and drive a computer, and watch what an app does.
- **[Herb's Remixer](https://github.com/dunkelherzmann/remixer)**: an Android app, in early work, that splits, identifies and tags music. It turns an album saved as one file, a vinyl side or a DJ mix into separate, tagged tracks.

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
