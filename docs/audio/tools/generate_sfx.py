#!/usr/bin/env python3
"""
Procedural generator of original SFX (CC0 / own work) for Top-Down Crime Sim (Godot 4.3).
Uses only the Python 3 standard library.
Produces native Godot 4 `AudioStreamWAV` resources (.tres) ready for `preload(...)`
and optionally .wav files (with --wav-dir).
"""

import argparse
import math
import os
import random
import struct
import wave

SAMPLE_RATE = 22050
TWO_PI = 2.0 * math.pi


def clamp(x: float, lo: float = -1.0, hi: float = 1.0) -> float:
    return max(lo, min(hi, x))


def normalize(samples: list[float], peak_target: float = 0.88) -> list[float]:
    peak = max((abs(s) for s in samples), default=0.0)
    if peak < 1e-9:
        return samples
    scale = peak_target / peak
    return [clamp(s * scale) for s in samples]


def apply_fade(samples: list[float], fade_in_ms: float = 4.0, fade_out_ms: float = 12.0) -> list[float]:
    n = len(samples)
    fi = min(n, int(SAMPLE_RATE * fade_in_ms / 1000.0))
    fo = min(n, int(SAMPLE_RATE * fade_out_ms / 1000.0))
    out = list(samples)
    for i in range(fi):
        out[i] *= i / max(1, fi)
    for i in range(fo):
        out[n - 1 - i] *= i / max(1, fo)
    return out


def lowpass_1pole(samples: list[float], cutoff_hz: float) -> list[float]:
    rc = 1.0 / (TWO_PI * cutoff_hz)
    dt = 1.0 / SAMPLE_RATE
    alpha = dt / (rc + dt)
    out = []
    y = 0.0
    for x in samples:
        y = y + alpha * (x - y)
        out.append(y)
    return out


def gen_order_notify() -> list[float]:
    """Phone order notification: clean double chime + haptic click."""
    dur = 0.36
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n
    # Note 1: B5 (987.77 Hz), note 2: E6 (1318.51 Hz) from 0.11 s
    notes = [
        (0.00, 0.16, 987.77, 0.75),
        (0.11, 0.25, 1318.51, 1.00),
    ]
    for start, length, freq, amp in notes:
        i0 = int(start * SAMPLE_RATE)
        ni = int(length * SAMPLE_RATE)
        for k in range(ni):
            idx = i0 + k
            if idx >= n:
                break
            t = k / SAMPLE_RATE
            env = math.exp(-t * 14.0) * min(1.0, t / 0.004)
            # Fundamental + soft metallic harmonic
            s = (
                0.72 * math.sin(TWO_PI * freq * t)
                + 0.22 * math.sin(TWO_PI * freq * 2.0 * t) * math.exp(-t * 22.0)
                + 0.06 * math.sin(TWO_PI * freq * 3.01 * t) * math.exp(-t * 35.0)
            )
            out[idx] += amp * env * s
    # Small vibration click at the start
    rng = random.Random(101)
    for k in range(int(0.018 * SAMPLE_RATE)):
        t = k / SAMPLE_RATE
        out[k] += 0.25 * math.exp(-t * 180.0) * math.sin(TWO_PI * 190.0 * t) + 0.08 * math.exp(-t * 250.0) * rng.uniform(-1.0, 1.0)
    return normalize(apply_fade(out, 2.0, 15.0), 0.85)


def gen_sale_cash() -> list[float]:
    """Sale completed / cash in: drawer impact + double metallic shimmer."""
    dur = 0.48
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n
    rng = random.Random(202)

    # 1. Short mechanical click (0.00 s - 0.06 s)
    click_len = int(0.06 * SAMPLE_RATE)
    click = [0.0] * click_len
    for k in range(click_len):
        t = k / SAMPLE_RATE
        env = math.exp(-t * 85.0)
        click[k] = env * (0.65 * rng.uniform(-1.0, 1.0) + 0.35 * math.sin(TWO_PI * 320.0 * t))
    click = lowpass_1pole(click, 2400.0)
    for k in range(click_len):
        out[k] += 0.7 * click[k]

    # 2. Double coin / till jingle (0.055 s and 0.125 s)
    pings = [
        (0.055, 0.26, 2093.00, 0.65),  # C7
        (0.125, 0.35, 2637.02, 1.00),  # E7
        (0.125, 0.35, 3135.96, 0.45),  # G7
    ]
    for start, length, freq, amp in pings:
        i0 = int(start * SAMPLE_RATE)
        ni = int(length * SAMPLE_RATE)
        for k in range(ni):
            idx = i0 + k
            if idx >= n:
                break
            t = k / SAMPLE_RATE
            env = math.exp(-t * 9.5) * min(1.0, t / 0.003)
            s = (
                0.70 * math.sin(TWO_PI * freq * t)
                + 0.22 * math.sin(TWO_PI * freq * 1.502 * t) * math.exp(-t * 16.0)
                + 0.08 * math.sin(TWO_PI * freq * 2.756 * t) * math.exp(-t * 28.0)
            )
            out[idx] += amp * env * s

    return normalize(apply_fade(out, 1.5, 20.0), 0.88)


def gen_engine_loop() -> list[float]:
    """Car engine at idle / low RPM (seamless 0.60 s loop, click-free)."""
    dur = 0.60
    n = int(SAMPLE_RATE * dur)
    # Base frequency chosen for whole cycles in 0.60 s (30 cycles = 50.0 Hz)
    f0 = 50.0
    out = [0.0] * n
    rng = random.Random(303)

    # Cyclic filtered noise for mechanical texture
    noise_raw = [rng.uniform(-1.0, 1.0) for _ in range(n)]
    noise_lp = lowpass_1pole(noise_raw + noise_raw, 420.0)[n:]

    for i in range(n):
        t = i / SAMPLE_RATE
        # Slight cylinder pulse (5 Hz = 3 whole cycles in 0.60 s)
        lfo = 0.82 + 0.18 * math.sin(TWO_PI * 5.0 * t)
        # Combustion rich in low harmonics
        s = (
            0.55 * math.sin(TWO_PI * f0 * t)
            + 0.38 * math.sin(TWO_PI * (f0 * 2.0) * t + 0.4)
            + 0.22 * math.sin(TWO_PI * (f0 * 3.0) * t + 1.1)
            + 0.12 * math.sin(TWO_PI * (f0 * 4.0) * t + 2.0)
            + 0.06 * math.sin(TWO_PI * (f0 * 6.0) * t)
        )
        # Soft analogue-exhaust style saturation
        s = math.tanh(s * 1.45) * lfo
        out[i] = 0.82 * s + 0.18 * noise_lp[i] * lfo

    return normalize(out, 0.78)


def gen_car_collision() -> list[float]:
    """Vehicle collision: sub-bass impact + metal dent + short crunch."""
    dur = 0.42
    n = int(SAMPLE_RATE * dur)
    rng = random.Random(404)

    noise = [rng.uniform(-1.0, 1.0) for _ in range(n)]
    crunch_mid = lowpass_1pole(noise, 1800.0)
    crunch_low = lowpass_1pole(noise, 260.0)

    out = [0.0] * n
    phase_sub = 0.0
    for i in range(n):
        t = i / SAMPLE_RATE
        # Fast impact pitch drop (135 Hz -> 38 Hz)
        freq_sub = 38.0 + 97.0 * math.exp(-t * 28.0)
        phase_sub += TWO_PI * freq_sub / SAMPLE_RATE
        env_sub = math.exp(-t * 11.0) * min(1.0, t / 0.002)
        env_metal = math.exp(-t * 14.0)
        # Inharmonic metallic resonances
        metal = (
            math.sin(TWO_PI * 412.0 * t)
            + 0.7 * math.sin(TWO_PI * 689.0 * t)
            + 0.5 * math.sin(TWO_PI * 1043.0 * t)
        ) * math.exp(-t * 19.0) * 0.18

        s = (
            0.75 * env_sub * math.sin(phase_sub)
            + 0.65 * env_metal * crunch_mid[i]
            + 0.55 * env_sub * crunch_low[i]
            + metal
        )
        out[i] = math.tanh(s * 1.5)

    return normalize(apply_fade(out, 1.0, 25.0), 0.90)


def gen_police_siren_loop() -> list[float]:
    """Urban police siren (seamless 1.00 s loop, smooth wail)."""
    dur = 1.00
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n

    # Frequency sine-modulated from 640 Hz to 1040 Hz (1 whole cycle in 1.00 s)
    # Analytic integral of f(t) = 840 - 200 * cos(2*pi*t) gives exact phase at loop end:
    # integral_0^1 f(t) dt = 840.0 whole cycles -> click-free loop.
    for i in range(n):
        t = i / SAMPLE_RATE
        phase = TWO_PI * (840.0 * t - (200.0 / TWO_PI) * math.sin(TWO_PI * t))
        # Megaphone / electronic siren timbre (fundamental + soft odd harmonics)
        s = (
            0.74 * math.sin(phase)
            + 0.18 * math.sin(2.0 * phase)
            + 0.12 * math.sin(3.0 * phase)
            + 0.05 * math.sin(5.0 * phase)
        )
        # Slight speaker saturation
        out[i] = math.tanh(s * 1.2)

    return normalize(out, 0.80)


# ---------------------------------------------------------------------------
# Sprint 2
# ---------------------------------------------------------------------------

def bell_partials(t: float, f0: float, decay: float) -> float:
    """Inharmonic bell partials (small shop bell)."""
    ratios = [(1.0, 1.0), (2.76, 0.55), (5.40, 0.30), (8.93, 0.14)]
    out = 0.0
    for r, a in ratios:
        out += a * math.sin(TWO_PI * f0 * r * t) * math.exp(-t * decay * (1.0 + 0.6 * r))
    return out


def gen_shop_door_bell() -> list[float]:
    """Shop door bell: two quick strikes of a small brass bell + door latch click."""
    dur = 0.90
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n
    rng = random.Random(505)
    # Latch click
    for k in range(int(0.02 * SAMPLE_RATE)):
        t = k / SAMPLE_RATE
        out[k] += 0.35 * math.exp(-t * 300.0) * rng.uniform(-1.0, 1.0)
    for start, f0, amp in [(0.01, 1480.0, 1.0), (0.13, 1512.0, 0.7)]:
        i0 = int(start * SAMPLE_RATE)
        for k in range(n - i0):
            t = k / SAMPLE_RATE
            out[i0 + k] += amp * min(1.0, t / 0.002) * bell_partials(t, f0, 4.5)
    return normalize(apply_fade(out, 1.0, 40.0), 0.82)


def gen_cash_register() -> list[float]:
    """Mechanical cash register: key clacks, drawer slide-out thud and a bright bell."""
    dur = 0.85
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n
    rng = random.Random(606)
    # Three key clacks
    for start in (0.00, 0.07, 0.13):
        i0 = int(start * SAMPLE_RATE)
        burst = [rng.uniform(-1.0, 1.0) * math.exp(-(k / SAMPLE_RATE) * 160.0) for k in range(int(0.03 * SAMPLE_RATE))]
        burst = lowpass_1pole(burst, 3200.0)
        for k, v in enumerate(burst):
            out[i0 + k] += 0.55 * v + 0.25 * math.sin(TWO_PI * 900.0 * k / SAMPLE_RATE) * math.exp(-(k / SAMPLE_RATE) * 200.0)
    # Bell "ching"
    i0 = int(0.21 * SAMPLE_RATE)
    for k in range(n - i0):
        t = k / SAMPLE_RATE
        out[i0 + k] += 0.9 * min(1.0, t / 0.002) * bell_partials(t, 2350.0, 3.2)
    # Drawer slide + thud
    i0 = int(0.24 * SAMPLE_RATE)
    slide_len = int(0.22 * SAMPLE_RATE)
    slide = lowpass_1pole([rng.uniform(-1.0, 1.0) for _ in range(slide_len)], 900.0)
    for k in range(slide_len):
        t = k / slide_len
        out[i0 + k] += 0.5 * slide[k] * math.sin(math.pi * t)
    i0 = int(0.46 * SAMPLE_RATE)
    for k in range(int(0.12 * SAMPLE_RATE)):
        t = k / SAMPLE_RATE
        out[i0 + k] += 0.7 * math.exp(-t * 40.0) * math.sin(TWO_PI * (70.0 + 60.0 * math.exp(-t * 50.0)) * t)
    return normalize(apply_fade(out, 1.0, 40.0), 0.88)


def harmonic_tone(phase: float, harmonics: list[tuple[int, float]]) -> float:
    return sum(a * math.sin(h * phase) for h, a in harmonics)


def gen_firetruck_siren_loop() -> list[float]:
    """Fire truck: slow mechanical wail 400-900 Hz, buzzy sawtooth-like timbre (seamless 2.00 s loop)."""
    dur = 2.00
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n
    # f(t) = 650 - 250*cos(pi*t); integral over 2 s = 1300 whole cycles -> click-free loop
    saw = [(h, 0.8 / h) for h in range(1, 8)]
    for i in range(n):
        t = i / SAMPLE_RATE
        phase = TWO_PI * (650.0 * t - (250.0 / math.pi) * math.sin(math.pi * t))
        out[i] = math.tanh(1.3 * harmonic_tone(phase, saw))
    return normalize(lowpass_1pole(out + out, 3500.0)[n:], 0.80)


def gen_ambulance_siren_loop() -> list[float]:
    """Ambulance: European two-tone hi-lo 436/580 Hz, 0.5 s each (seamless 1.00 s loop)."""
    dur = 1.00
    n = int(SAMPLE_RATE * dur)
    half = n // 2
    out = [0.0] * n
    timbre = [(1, 0.75), (3, 0.22), (5, 0.10), (7, 0.05)]
    # 436 Hz * 0.5 s = 218 cycles, 580 Hz * 0.5 s = 290 cycles -> both segments start/end at phase 0
    for i in range(n):
        if i < half:
            f, k = 436.0, i
        else:
            f, k = 580.0, i - half
        t = k / SAMPLE_RATE
        phase = TWO_PI * f * t
        edge = min(1.0, k / 66.0, (half - k) / 66.0)  # 3 ms soft edges between tones
        out[i] = math.tanh(1.4 * harmonic_tone(phase, timbre)) * (0.85 + 0.15 * edge)
    return normalize(out, 0.80)


def make_seamless(samples: list[float], fade: int) -> list[float]:
    """Crossfade the extra tail into the head so the loop has no seam."""
    body = samples[: len(samples) - fade]
    tail = samples[len(samples) - fade:]
    for k in range(fade):
        w = k / fade
        body[k] = body[k] * w + tail[k] * (1.0 - w)
    return body


def gen_traffic_ambience_loop(sr: int = 16000) -> list[float]:
    """City traffic bed: low road rumble, passing cars (doppler-ish swooshes), distant horns (seamless 6 s loop)."""
    global SAMPLE_RATE
    saved = SAMPLE_RATE
    SAMPLE_RATE = sr
    try:
        dur = 6.0
        fade = int(0.5 * sr)
        n = int(dur * sr) + fade
        rng = random.Random(707)
        noise = [rng.uniform(-1.0, 1.0) for _ in range(n)]
        rumble = lowpass_1pole(lowpass_1pole(noise, 160.0), 220.0)
        hiss = lowpass_1pole([rng.uniform(-1.0, 1.0) for _ in range(n)], 2200.0)
        out = [0.0] * n
        for i in range(n):
            t = i / sr
            out[i] = 1.8 * rumble[i] * (0.85 + 0.15 * math.sin(TWO_PI * 0.23 * t)) + 0.04 * hiss[i]
        # Passing cars
        for start, length, amp, cut in [(0.3, 2.2, 0.55, 900.0), (1.9, 1.6, 0.40, 1300.0), (3.4, 2.4, 0.60, 700.0), (4.9, 1.5, 0.35, 1100.0)]:
            i0 = int(start * sr)
            m = int(length * sr)
            car_noise = lowpass_1pole([rng.uniform(-1.0, 1.0) for _ in range(m)], cut)
            for k in range(m):
                if i0 + k >= n:
                    break
                x = k / m
                env = math.exp(-((x - 0.5) ** 2) / 0.03)
                engine = math.sin(TWO_PI * (95.0 + 25.0 * (0.5 - x)) * k / sr)
                out[i0 + k] += amp * env * (car_noise[k] + 0.25 * engine)
        # Distant horns
        for start, f, length in [(2.6, 415.0, 0.25), (5.2, 370.0, 0.18)]:
            i0 = int(start * sr)
            m = int(length * sr)
            for k in range(m):
                t = k / sr
                env = min(1.0, t / 0.02, (length - t) / 0.03)
                out[i0 + k] += 0.09 * env * math.tanh(2.0 * (math.sin(TWO_PI * f * t) + 0.6 * math.sin(TWO_PI * f * 1.26 * t)))
        out = make_seamless(out, fade)
        return normalize(out, 0.70)
    finally:
        SAMPLE_RATE = saved


# ---------------------------------------------------------------------------
# Sprint 2: combat (weapons, player damage)
# ---------------------------------------------------------------------------

def _noise_burst(rng: random.Random, n: int, decay_s: float, cutoff: float) -> list[float]:
    raw = [rng.uniform(-1.0, 1.0) * math.exp(-(i / SAMPLE_RATE) / decay_s) for i in range(n)]
    return lowpass_1pole(raw, cutoff)


def _click(out: list[float], start: float, amp: float, freq: float, decay: float, rng: random.Random) -> None:
    i0 = int(start * SAMPLE_RATE)
    for k in range(int(0.04 * SAMPLE_RATE)):
        if i0 + k >= len(out):
            break
        t = k / SAMPLE_RATE
        env = math.exp(-t / decay)
        out[i0 + k] += amp * env * (0.6 * math.sin(TWO_PI * freq * t) + 0.4 * rng.uniform(-1, 1))


def _gunshot(seed: int, dur: float, crack_cut: float, body_hz: float, body_decay: float,
             tail_decay: float, tail_cut: float, mech_hz: float) -> list[float]:
    rng = random.Random(seed)
    n = int(SAMPLE_RATE * dur)
    crack = _noise_burst(rng, n, 0.006, crack_cut)
    tail = _noise_burst(rng, n, tail_decay, tail_cut)
    out = [0.0] * n
    for i in range(n):
        t = i / SAMPLE_RATE
        sweep = body_hz * (1.0 + 1.5 * math.exp(-t / 0.01))
        body = math.sin(TWO_PI * sweep * t) * math.exp(-t / body_decay)
        out[i] = 1.4 * crack[i] + 0.9 * body + 0.8 * tail[i]
        out[i] = math.tanh(1.8 * out[i])
    _click(out, 0.012, 0.35, mech_hz, 0.004, rng)
    return apply_fade(normalize(out, 0.95), 0.5, 40)


def gen_pistol_shot() -> list[float]:
    """Pistol: sharp crack, short punchy body, small mechanical slide click."""
    return _gunshot(201, 0.45, 7000, 140, 0.03, 0.09, 2500, 3200)


def gen_smg_shot() -> list[float]:
    """SMG single round: lighter and shorter so it can retrigger fast (~12 rps)."""
    return _gunshot(202, 0.22, 8000, 180, 0.018, 0.04, 3200, 3800)


def gen_shotgun_shot() -> list[float]:
    """Shotgun: heavy low boom, long rolling tail."""
    return _gunshot(203, 0.85, 4500, 80, 0.07, 0.22, 1400, 2200)


def gen_reload() -> list[float]:
    """Magazine out, magazine in, slide rack (0.9 s)."""
    rng = random.Random(210)
    n = int(SAMPLE_RATE * 0.9)
    out = [0.0] * n
    _click(out, 0.02, 0.6, 1800, 0.006, rng)      # release
    # mag slides out (short scrape)
    for k in range(int(0.07 * SAMPLE_RATE)):
        i = int(0.05 * SAMPLE_RATE) + k
        out[i] += 0.25 * rng.uniform(-1, 1) * (1 - k / (0.07 * SAMPLE_RATE))
    _click(out, 0.38, 0.9, 1200, 0.010, rng)      # mag seated
    _click(out, 0.395, 0.5, 2600, 0.005, rng)
    for k in range(int(0.06 * SAMPLE_RATE)):      # slide back scrape
        i = int(0.62 * SAMPLE_RATE) + k
        out[i] += 0.3 * rng.uniform(-1, 1)
    _click(out, 0.68, 1.0, 1500, 0.012, rng)      # slide forward
    _click(out, 0.69, 0.6, 3000, 0.006, rng)
    out = lowpass_1pole(out, 7000)
    return apply_fade(normalize(out, 0.85), 1, 30)


def gen_dry_fire() -> list[float]:
    """Empty trigger click: tiny, dry, metallic (0.15 s)."""
    rng = random.Random(220)
    n = int(SAMPLE_RATE * 0.15)
    out = [0.0] * n
    _click(out, 0.005, 1.0, 2400, 0.004, rng)
    _click(out, 0.02, 0.4, 4200, 0.003, rng)
    return apply_fade(normalize(out, 0.7), 0.5, 20)


def gen_player_hurt() -> list[float]:
    """Player takes damage: body thump + short low 'oof' formant, non-verbal (0.35 s)."""
    rng = random.Random(230)
    n = int(SAMPLE_RATE * 0.35)
    thump = _noise_burst(rng, n, 0.03, 600)
    out = [0.0] * n
    phase = 0.0
    for i in range(n):
        t = i / SAMPLE_RATE
        f0 = 150 * (1.0 - 0.35 * t / 0.35)
        phase += TWO_PI * f0 / SAMPLE_RATE
        # crude vowel 'o' via weighted harmonics (formants ~450/800 Hz)
        voice = 0.0
        for h in range(1, 9):
            fh = f0 * h
            w = math.exp(-((fh - 450) / 180) ** 2) + 0.6 * math.exp(-((fh - 800) / 220) ** 2)
            voice += w * math.sin(h * phase)
        env = min(1.0, t / 0.015) * math.exp(-max(0.0, t - 0.05) / 0.08)
        out[i] = 1.2 * thump[i] + 0.55 * voice * env
    return apply_fade(normalize(out, 0.85), 1, 30)


def gen_fist_swing() -> list[float]:
    """Fist swing (miss): short airy whoosh, band-swept noise (0.2 s)."""
    rng = random.Random(240)
    n = int(SAMPLE_RATE * 0.2)
    out = [0.0] * n
    y1 = y2 = 0.0
    for i in range(n):
        t = i / SAMPLE_RATE
        env = math.sin(math.pi * t / 0.2) ** 2
        x = rng.uniform(-1, 1)
        cut = 600 + 2400 * (t / 0.2)
        a = TWO_PI * cut / SAMPLE_RATE
        y1 += a * (x - y1)
        y2 += a * (y1 - y2)
        out[i] = (y1 - y2) * env
    return apply_fade(normalize(out, 0.55), 1, 15)


def gen_fist_punch() -> list[float]:
    """Fist hit: low body thud + slap transient (0.25 s)."""
    rng = random.Random(241)
    n = int(SAMPLE_RATE * 0.25)
    slap = _noise_burst(rng, n, 0.008, 4500)
    out = [0.0] * n
    for i in range(n):
        t = i / SAMPLE_RATE
        f = 95 * (1.0 + 0.8 * math.exp(-t / 0.015))
        out[i] = math.tanh(1.5 * (math.sin(TWO_PI * f * t) * math.exp(-t / 0.05) + 0.9 * slap[i]))
    return apply_fade(normalize(out, 0.9), 0.5, 25)


# ---------------------------------------------------------------------------
# Sprint 2: arcade UI (Metal Slug 2 style HUD)
# ---------------------------------------------------------------------------

def _square(phase: float) -> float:
    return 1.0 if math.sin(phase) >= 0 else -1.0


def gen_ui_click() -> list[float]:
    """Button press: chunky metal tick + square blip (0.08 s)."""
    rng = random.Random(300)
    n = int(SAMPLE_RATE * 0.08)
    out = [0.0] * n
    for i in range(n):
        t = i / SAMPLE_RATE
        out[i] = 0.35 * _square(TWO_PI * 880 * t) * math.exp(-t / 0.02)
    _click(out, 0.0, 0.8, 2000, 0.005, rng)
    return apply_fade(normalize(lowpass_1pole(out, 6000), 0.7), 0.3, 15)


def gen_ui_focus() -> list[float]:
    """Hover/focus move: soft short square tick (0.05 s)."""
    n = int(SAMPLE_RATE * 0.05)
    out = [0.3 * _square(TWO_PI * 1320 * i / SAMPLE_RATE) * math.exp(-(i / SAMPLE_RATE) / 0.012) for i in range(n)]
    return apply_fade(normalize(lowpass_1pole(out, 5000), 0.45), 0.3, 10)


def gen_ui_back() -> list[float]:
    """Back/cancel: two descending square blips (0.14 s)."""
    n = int(SAMPLE_RATE * 0.14)
    out = [0.0] * n
    for i in range(n):
        t = i / SAMPLE_RATE
        f = 880 if t < 0.06 else 587
        tt = t if t < 0.06 else t - 0.06
        out[i] = 0.35 * _square(TWO_PI * f * t) * math.exp(-tt / 0.03)
    return apply_fade(normalize(lowpass_1pole(out, 5000), 0.6), 0.3, 15)


def gen_ui_wkc_gain() -> list[float]:
    """Woke Coin gained: arcade coin 'ka-ching' (B5 -> E6 square + shimmer, 0.45 s)."""
    n = int(SAMPLE_RATE * 0.45)
    out = [0.0] * n
    for i in range(n):
        t = i / SAMPLE_RATE
        if t < 0.07:
            v = 0.4 * _square(TWO_PI * 987.77 * t)
        else:
            tt = t - 0.07
            v = 0.4 * _square(TWO_PI * 1318.51 * t) * math.exp(-tt / 0.18)
            v += 0.15 * math.sin(TWO_PI * 2637.0 * t) * math.exp(-tt / 0.12)
        out[i] = v
    return apply_fade(normalize(lowpass_1pole(out, 7000), 0.75), 0.3, 40)


def gen_ui_wanted_up() -> list[float]:
    """Wanted level up: dry triple alarm stab (0.55 s)."""
    n = int(SAMPLE_RATE * 0.55)
    out = [0.0] * n
    for b in range(3):
        start = b * 0.16
        for k in range(int(0.12 * SAMPLE_RATE)):
            i = int(start * SAMPLE_RATE) + k
            if i >= n:
                break
            t = k / SAMPLE_RATE
            env = min(1.0, t / 0.004) * math.exp(-t / 0.06)
            gt = i / SAMPLE_RATE
            out[i] += env * (0.5 * _square(TWO_PI * 740 * gt) + 0.35 * _square(TWO_PI * 1110 * gt))
    return apply_fade(normalize(lowpass_1pole(out, 4500), 0.8), 0.3, 30)


def gen_phone_vibrate() -> list[float]:
    """Phone vibration: two buzzes of a 170 Hz motor with rattle (0.6 s)."""
    rng = random.Random(330)
    n = int(SAMPLE_RATE * 0.6)
    out = [0.0] * n
    for i in range(n):
        t = i / SAMPLE_RATE
        on = (0.0 <= t < 0.22) or (0.32 <= t < 0.54)
        if not on:
            continue
        local = t if t < 0.22 else t - 0.32
        env = min(1.0, local / 0.01) * min(1.0, (0.22 - local) / 0.01)
        buzz = math.sin(TWO_PI * 170 * t)
        rattle = rng.uniform(-1, 1) * (0.5 + 0.5 * math.sin(TWO_PI * 170 * t)) * 0.4
        out[i] = env * (math.tanh(2.0 * buzz) * 0.7 + rattle)
    return apply_fade(normalize(lowpass_1pole(out, 2500), 0.6), 1, 20)


def gen_car_horn() -> list[float]:
    """Car horn: classic two-note dual horn (F#4 + A#4), buzzy, 0.45 s. Hold = retrigger."""
    n = int(SAMPLE_RATE * 0.45)
    out = [0.0] * n
    p1 = p2 = 0.0
    for i in range(n):
        t = i / SAMPLE_RATE
        wob = 1.0 + 0.004 * math.sin(TWO_PI * 6 * t)
        p1 += TWO_PI * 370.0 * wob / SAMPLE_RATE
        p2 += TWO_PI * 466.0 * wob / SAMPLE_RATE
        v = 0.0
        for h in range(1, 10):
            w = 1.0 / h
            v += w * (math.sin(h * p1) + 0.85 * math.sin(h * p2))
        env = min(1.0, t / 0.012) * min(1.0, (0.45 - t) / 0.04)
        out[i] = math.tanh(1.6 * v * 0.4) * env
    out = lowpass_1pole(out, 3500)
    return apply_fade(normalize(out, 0.8), 1, 10)


def floats_to_pcm16_bytes(samples: list[float]) -> bytes:
    ints = [int(clamp(s) * 32767.0) for s in samples]
    return struct.pack(f"<{len(ints)}h", *ints)


def write_godot_tres(path: str, samples: list[float], loop: bool, mix_rate: int = SAMPLE_RATE) -> None:
    raw = floats_to_pcm16_bytes(samples)
    byte_str = ", ".join(str(b) for b in raw)
    loop_mode = 1 if loop else 0
    loop_end = len(samples) if loop else 0
    content = (
        '[gd_resource type="AudioStreamWAV" format=3]\n\n'
        "[resource]\n"
        f"data = PackedByteArray({byte_str})\n"
        "format = 1\n"
        f"loop_mode = {loop_mode}\n"
        "loop_begin = 0\n"
        f"loop_end = {loop_end}\n"
        f"mix_rate = {mix_rate}\n"
        "stereo = false\n"
    )
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content)


def write_wav(path: str, samples: list[float], mix_rate: int = SAMPLE_RATE) -> None:
    raw = floats_to_pcm16_bytes(samples)
    with wave.open(path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(mix_rate)
        wf.writeframes(raw)


def main() -> None:
    parser = argparse.ArgumentParser(description="Generates the game SFX, UI sounds and ambience for Godot 4.3.")
    parser.add_argument("--out-dir", default="sfx", help="Output folder for the .tres files")
    parser.add_argument("--wav-dir", default="", help="Optional folder to export .wav copies")
    args = parser.parse_args()

    os.makedirs(args.out_dir, exist_ok=True)
    if args.wav_dir:
        os.makedirs(args.wav_dir, exist_ok=True)

    specs = [
        ("sfx_order_notify", gen_order_notify, False),
        ("sfx_sale_cash", gen_sale_cash, False),
        ("sfx_engine_loop", gen_engine_loop, True),
        ("sfx_car_collision", gen_car_collision, False),
        ("sfx_police_siren_loop", gen_police_siren_loop, True),
        # Sprint 2
        ("sfx_shop_door_bell", gen_shop_door_bell, False),
        ("sfx_cash_register", gen_cash_register, False),
        ("sfx_firetruck_siren_loop", gen_firetruck_siren_loop, True),
        ("sfx_ambulance_siren_loop", gen_ambulance_siren_loop, True),
        ("amb_traffic_loop", gen_traffic_ambience_loop, True),
        # Sprint 2: combat
        ("sfx_pistol_shot", gen_pistol_shot, False),
        ("sfx_smg_shot", gen_smg_shot, False),
        ("sfx_shotgun_shot", gen_shotgun_shot, False),
        ("sfx_reload", gen_reload, False),
        ("sfx_dry_fire", gen_dry_fire, False),
        ("sfx_player_hurt", gen_player_hurt, False),
        ("sfx_fist_swing", gen_fist_swing, False),
        ("sfx_fist_punch", gen_fist_punch, False),
        ("sfx_car_horn", gen_car_horn, False),
        # Sprint 2: arcade UI
        ("ui_click", gen_ui_click, False),
        ("ui_focus", gen_ui_focus, False),
        ("ui_back", gen_ui_back, False),
        ("ui_wkc_gain", gen_ui_wkc_gain, False),
        ("ui_wanted_up", gen_ui_wanted_up, False),
        ("ui_phone_vibrate", gen_phone_vibrate, False),
    ]
    rates = {"amb_traffic_loop": 16000}

    for name, fn, loop in specs:
        samples = fn()
        rate = rates.get(name, SAMPLE_RATE)
        sub = "ambience" if name.startswith("amb_") else ("ui" if name.startswith("ui_") else "")
        target_dir = os.path.join(args.out_dir, "..", sub) if sub else args.out_dir
        os.makedirs(target_dir, exist_ok=True)
        tres_path = os.path.normpath(os.path.join(target_dir, f"{name}.tres"))
        write_godot_tres(tres_path, samples, loop, rate)
        if args.wav_dir:
            write_wav(os.path.join(args.wav_dir, f"{name}.wav"), samples, rate)
        peak = max(abs(s) for s in samples)
        edge_diff = abs(samples[0] - samples[-1])
        size_kb = os.path.getsize(tres_path) / 1024.0
        print(
            f"{name}: {len(samples)} samples ({len(samples)/rate:.2f}s @ {rate} Hz), "
            f"peak={peak:.3f}, loop={loop}, edge_diff={edge_diff:.4f}, tres={size_kb:.1f} KB"
        )


if __name__ == "__main__":
    main()
