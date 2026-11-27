# Claude Code on a Stick

A portable [Claude Code](https://claude.com/claude-code) you carry on a USB stick. Settings, history and
login live on the stick (`claude-config/`), so it works on any machine without installing anything there.

```
claude.sh           Linux launcher
claude.cmd          Windows launcher
setup-stick.sh      one-time setup (Linux)
setup-stick.ps1     one-time setup (Windows)
bin/                Claude Code binaries (created by setup, not in git)
claude-config/      your settings, history and login (created on first run, not in git)
token.txt           OPTIONAL long-lived token (see below)
```

## Setup

Clone (or copy) this repo onto your stick, then run setup **once on a machine you own** for each OS you want to support.
The scripts install Claude Code with the official installer and copy the binary into `bin/`.

- **Linux:** `bash /path/to/stick/setup-stick.sh`
- **Windows:** in PowerShell on the stick: `powershell -ExecutionPolicy Bypass -File .\setup-stick.ps1`

The stick needs room for the binaries (about 350 MB each) and should be formatted exFAT or NTFS.

## Use

- Linux: `bash /path/to/stick/claude.sh`
- Windows: `.\claude.cmd` from CMD or PowerShell on the stick

The first run asks you to log in; the login is saved on the stick. Tip: `alias claude='bash /path/to/stick/claude.sh'`.

## Login options

1. **Normal login (default):** saved in `claude-config/`.
2. **Long-lived token:** run `claude setup-token`, paste the token into `token.txt`. Use this if option 1 keeps asking you to log in again.

## Security

Anyone with your stick can use your Claude account. If you lose it, log out all sessions / revoke the token at
claude.ai and log in again. Consider putting the stick in a VeraCrypt volume, and don't use it on PCs you don't trust.

`claude-config/` and `token.txt` hold your credentials and are git-ignored. **Never commit them** — if you
fork this repo, check `git status` before pushing.

## Not affiliated

Unofficial helper scripts. Claude Code is a product of Anthropic and is subject to its own terms; this repo
doesn't distribute it, the setup scripts download it from the official installer.
