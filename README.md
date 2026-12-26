# NutsoSix Master Suite

One Windows installer for the NutsoSix drum sampler, neural amp and tape chain,
and stem consoles. Tick the plugins you want.

![The installer](docs/setup.png)

## Download

Get **NutsoSix-MasterSuite-1.1.0-Windows-Setup.exe** from the
[latest release](https://github.com/NutsoSix/master-suite/releases/latest).

Requirements: Windows 10/11 x64, a CPU with AVX2, and the Microsoft Edge
WebView2 Runtime (part of Windows 11) for Synergy and the StemDrive consoles.

## What's inside

| Plugin | Version | What it is | Source code |
|---|---|---|---|
| **s3060-AN-Synergy** and **MO** | 3.0.0 | Drum sampler and sequencer through the full Aether NAM | [v3.0.0](https://github.com/NutsoSix/s3060-an-synergy/releases/tag/v3.0.0) |
| **Aether NAM Tape** and **Aether NAM MO** | 0.22.1 | NAM captures, preamps, tape, compressors, EQs, mics, reverb | [v0.22.1](https://github.com/NutsoSix/aether-nam/releases/tag/v0.22.1) |
| **Aether NAM Return** | 0.22.1 | Puts one stem on its own DAW track, through its own full Aether NAM | with Aether NAM Tape |
| **FMX StemDrive** and **MO** | 0.3.0 | Stem console with Flow `.fmx` Spaces | [v0.3.0](https://github.com/NutsoSix/fmx-stemdrive/releases/tag/v0.3.0) |
| **StemDrive Console** | 0.8.3 | Stem console with NAM captures as inserts | [v0.8.3](https://github.com/NutsoSix/stemdrive-console/releases/tag/v0.8.3) |
| **StemDrive Return** | 0.8.1 | Puts one stem on its own DAW track | with StemDrive Console |

The files are the same as in the separate releases. The four standalone apps
and all manuals are included. **MO** means multi-out: the same plugin as an
instrument, with each stem on its own mixer track.

**Every plugin, its sound and first steps:** [GUIDE.txt](GUIDE.txt), also installed
with the suite.

## The sound

Warm, thick and hands-on: the feel of old samplers, tape and studio hardware,
with modern control. Drums go from dark, crunchy 12-bit to heavy and open.
Neural captures bring the tone of real amps, preamps and tape machines. Around
them you get smooth to dirty preamps, tape wobble, compressors that glue or
punch, mastering EQs, and room or slowed reverb that stays in time.

Split a mix into parts and drive each one its own way: grit on the snare, weight
on the bass, a clean top end. Keep it subtle for polish, or push it hard for
dust, crunch and saturation.

## How to use StemDrive Return

Puts one stem on its own audio track. It adds no sound of its own.

1. Put FMX StemDrive or StemDrive Console on the song's track and click
   **StemDrive Split**.
2. Make one audio track per stem and put StemDrive Return on each.
3. Pick the stem in each Return. A new Return takes the next free one.
4. Ableton Live: set *Audio From* to the console's track and *Monitor* to **In**.
   The Return shows green when it adds no latency.
5. Mix each stem like any other track.

Using two consoles in one project? Give each its own **SEND** bus, and set its
Returns to the same bus.

### With the stems in Aether NAM Tape

Aether NAM Tape has the same stem console inside, so Return works with it too.

1. Put Aether NAM Tape on the song's track. In the **STEMS** view, switch it on and
   leave **Mix** at 100%.
2. Choose the **Position**. **Post** gives stems that already have the NAM, tape and
   cab sound. **Pre** gives stems from before the NAM.
3. Click **OPEN CONSOLE** and load **StemDrive Split**. Leave **SEND** on Bus 1.
4. Make one audio track per stem, put StemDrive Return on each and pick the stem.
5. Ableton Live: set *Audio From* to the Aether track and *Monitor* to **In**.

**The sound:** in Post, the whole song hits the amp, tape and cab together, so the
parts share one tone. Then you split it and give each stem its own drive, level and
effects. In Pre, you get the stems from before the NAM, with only the console's drive
on them, ready for a different treatment on every track.

A stem that plays on a Return leaves Aether's own output, so you don't hear it twice.
Set the channel's **Out** to **Return + Master** to keep it in both. Stages after the
console, such as the limiter, don't reach the Returns.

In Post, a Return doesn't count the delay of the stages before the console. If the
stems sound late, switch off NAM oversampling and GPU, or correct it with the track's
delay setting.

Aether NAM MO doesn't use Return: its stems come out on Ch 1-16.

## How to use Aether NAM Return

StemDrive Return and the full Aether NAM in one plugin: each stem gets its own NAM,
preamp, tape, EQs, compressors, mics and reverb.

1. Put StemDrive Console, FMX StemDrive or Aether NAM Tape (STEMS on) on the song's
   track and load **StemDrive Split**. The MO versions don't feed a Return.
2. Make one audio track per stem, put Aether NAM Return on each and pick the stem in
   the bar at the top. A new one takes the next free stem.
3. Ableton Live: set *Audio From* to the console's track and *Monitor* to **In**.
4. Load a NAM model and shape the stem.

Every Return is a full Aether NAM. With NAM models on many stems, use Eco CPU or GPU,
or freeze tracks.

## How to use the MO plugins

Synergy MO, Aether NAM MO and FMX StemDrive MO. **MO** means multi-out: one
instrument that sends each stem to its own mixer track. You don't need StemDrive
Return.

**Ableton Live**

1. Put the MO plugin on a MIDI track.
2. To process a song, open the device's **Sidechain** section and set *Audio From*
   to the song's track. Set the song's track to *Audio To*: **Sends Only**.
3. In Aether NAM MO and Synergy MO, switch STEMDRIVE on in the **STEMS** view. In
   Synergy MO, also set **SOURCE** to **STEMS IN** if you are processing a song.
   Leave it on **3060 MIX** to split your own beat.
4. Load **StemDrive Split** in the console.
5. Make an audio track for each stem. Set *Audio From* to the MIDI track, pick
   Ch 1, Ch 2 and so on (Stem 1, Stem 2 in Synergy MO), and set *Monitor* to **In**.

**Cubase:** add it as an instrument track, activate its extra outputs, switch on
Side-Chain and route the song to it.

**Return or MO?** Use Return to keep the console as an effect on the song's track.
Use MO to have everything come out of one instrument.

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
