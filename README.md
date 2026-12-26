# NutsoSix Master Suite

One Windows installer for the NutsoSix drum sampler, neural amp and tape chain,
and stem consoles. Tick the plugins you want.

![The installer](docs/setup.png)

## Download

Get **NutsoSix-MasterSuite-1.0.0-Windows-Setup.exe** from the
[latest release](https://github.com/NutsoSix/master-suite/releases/latest).

Requirements: Windows 10/11 x64, a CPU with AVX2, and the Microsoft Edge
WebView2 Runtime (part of Windows 11) for Synergy and the StemDrive consoles.

## What's inside

| Plugin | Version | What it is | Source code |
|---|---|---|---|
| **s3060-AN-Synergy** and **MO** | 3.0.0 | Drum sampler and sequencer through the full Aether NAM | [v3.0.0](https://github.com/NutsoSix/s3060-an-synergy/releases/tag/v3.0.0) |
| **Aether NAM Tape** and **Aether NAM MO** | 0.21.0 | NAM captures, preamps, tape, compressors, EQs, mics, reverb | [v0.21.0](https://github.com/NutsoSix/aether-nam/releases/tag/v0.21.0) |
| **FMX StemDrive** and **MO** | 0.2.3 | Stem console with Flow `.fmx` Spaces | [v0.2.3](https://github.com/NutsoSix/fmx-stemdrive/releases/tag/v0.2.3) |
| **StemDrive Console** | 0.8.2 | Stem console with NAM captures as inserts | [v0.8.2](https://github.com/NutsoSix/stemdrive-console/releases/tag/v0.8.2) |
| **StemDrive Return** | 0.8.1 | Puts one stem on its own DAW track | with StemDrive Console |

The files are the same as in the separate releases. The four standalone apps
and all manuals are included. **MO** means multi-out: the same plugin as an
instrument, with each stem on its own mixer track.

**How it sounds and how to use it:** [GUIDE.txt](GUIDE.txt), also installed with
the suite.

## Good to know

- NAM models, impulse responses and FMX Spaces are not included.
- A plugin that is already installed in a newer version is left alone.
- If you used the separate installers before, they stay in the Windows app list.
  Uninstalling an old one can remove a plugin the suite also installed; run the
  suite again to put it back.
- Close your DAW before installing.

## License

GNU AGPLv3, see [LICENSE](LICENSE). The source of each plugin is attached to its
release, linked above; third-party licenses are installed with the manuals. The
installer script is in [installer](installer). Product names belong to their
owners, and the plugins are not affiliated with them.
