#!/usr/bin/env python3
"""
Gerador procedural de SFX originais (CC0 / autoria própria) para Top-Down Crime Sim (Godot 4.3).
Usa apenas a biblioteca padrão do Python 3.
Produz recursos nativos Godot 4 `AudioStreamWAV` (.tres) prontos a usar com `preload(...)`
e opcionalmente ficheiros .wav (com --wav).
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
    """Notificação de pedido no telemóvel: duplo chime urbano limpo + clique tátil."""
    dur = 0.36
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n
    # Nota 1: B5 (987.77 Hz), Nota 2: E6 (1318.51 Hz) a partir de 0.11s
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
            # Fundamental + harmónico metálico suave
            s = (
                0.72 * math.sin(TWO_PI * freq * t)
                + 0.22 * math.sin(TWO_PI * freq * 2.0 * t) * math.exp(-t * 22.0)
                + 0.06 * math.sin(TWO_PI * freq * 3.01 * t) * math.exp(-t * 35.0)
            )
            out[idx] += amp * env * s
    # Pequeno clique de vibração no início
    rng = random.Random(101)
    for k in range(int(0.018 * SAMPLE_RATE)):
        t = k / SAMPLE_RATE
        out[k] += 0.25 * math.exp(-t * 180.0) * math.sin(TWO_PI * 190.0 * t) + 0.08 * math.exp(-t * 250.0) * rng.uniform(-1.0, 1.0)
    return normalize(apply_fade(out, 2.0, 15.0), 0.85)


def gen_sale_cash() -> list[float]:
    """Venda concluída / entrada de dinheiro: impacto de gaveta + duplo brilho metálico."""
    dur = 0.48
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n
    rng = random.Random(202)

    # 1. Estalido mecânico curto (0.00s - 0.06s)
    click_len = int(0.06 * SAMPLE_RATE)
    click = [0.0] * click_len
    for k in range(click_len):
        t = k / SAMPLE_RATE
        env = math.exp(-t * 85.0)
        click[k] = env * (0.65 * rng.uniform(-1.0, 1.0) + 0.35 * math.sin(TWO_PI * 320.0 * t))
    click = lowpass_1pole(click, 2400.0)
    for k in range(click_len):
        out[k] += 0.7 * click[k]

    # 2. Duplo tintilar de moedas / registadora (0.055s e 0.13s)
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
    """Motor de carro em idle/baixa rotação (loop perfeito de 0.60s, sem cliques)."""
    dur = 0.60
    n = int(SAMPLE_RATE * dur)
    # Frequência base escolhida com ciclos exatos em 0.60s (30 ciclos = 50.0 Hz)
    f0 = 50.0
    out = [0.0] * n
    rng = random.Random(303)

    # Ruído filtrado cíclico para textura mecânica
    noise_raw = [rng.uniform(-1.0, 1.0) for _ in range(n)]
    noise_lp = lowpass_1pole(noise_raw + noise_raw, 420.0)[n:]

    for i in range(n):
        t = i / SAMPLE_RATE
        # Ligeira pulsação de cilindros (5 Hz = 3 ciclos exatos em 0.60s)
        lfo = 0.82 + 0.18 * math.sin(TWO_PI * 5.0 * t)
        # Combustão rica em harmónicos graves
        s = (
            0.55 * math.sin(TWO_PI * f0 * t)
            + 0.38 * math.sin(TWO_PI * (f0 * 2.0) * t + 0.4)
            + 0.22 * math.sin(TWO_PI * (f0 * 3.0) * t + 1.1)
            + 0.12 * math.sin(TWO_PI * (f0 * 4.0) * t + 2.0)
            + 0.06 * math.sin(TWO_PI * (f0 * 6.0) * t)
        )
        # Saturação suave tipo escape analógico
        s = math.tanh(s * 1.45) * lfo
        out[i] = 0.82 * s + 0.18 * noise_lp[i] * lfo

    return normalize(out, 0.78)


def gen_car_collision() -> list[float]:
    """Colisão de veículo: impacto sub-grave + amolgadela metálica + estilhaço curto."""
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
        # Queda rápida de pitch do impacto (135 Hz -> 38 Hz)
        freq_sub = 38.0 + 97.0 * math.exp(-t * 28.0)
        phase_sub += TWO_PI * freq_sub / SAMPLE_RATE
        env_sub = math.exp(-t * 11.0) * min(1.0, t / 0.002)
        env_metal = math.exp(-t * 14.0)
        # Ressonâncias metálicas inarmónicas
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
    """Sirene policial urbana (loop perfeito de 1.00s, variação wail suave)."""
    dur = 1.00
    n = int(SAMPLE_RATE * dur)
    out = [0.0] * n

    # Frequência modulada sinusoidalmente de 640 Hz a 1040 Hz (1 ciclo exato em 1.00s)
    # Integral analítica de f(t) = 840 - 200 * cos(2*pi*t) garante fase exata no fim do loop!
    # integral_0^1 f(t) dt = 840.0 ciclos exatos -> loop sem qualquer clique!
    for i in range(n):
        t = i / SAMPLE_RATE
        phase = TWO_PI * (840.0 * t - (200.0 / TWO_PI) * math.sin(TWO_PI * t))
        # Timbre tipo megafone / sirene eletrónica (fundamental + harmónicos ímpares suaves)
        s = (
            0.74 * math.sin(phase)
            + 0.18 * math.sin(2.0 * phase)
            + 0.12 * math.sin(3.0 * phase)
            + 0.05 * math.sin(5.0 * phase)
        )
        # Ligeira saturação de altifalante
        out[i] = math.tanh(s * 1.2)

    return normalize(out, 0.80)


def floats_to_pcm16_bytes(samples: list[float]) -> bytes:
    ints = [int(clamp(s) * 32767.0) for s in samples]
    return struct.pack(f"<{len(ints)}h", *ints)


def write_godot_tres(path: str, samples: list[float], loop: bool) -> None:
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
        f"mix_rate = {SAMPLE_RATE}\n"
        "stereo = false\n"
    )
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content)


def write_wav(path: str, samples: list[float]) -> None:
    raw = floats_to_pcm16_bytes(samples)
    with wave.open(path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(SAMPLE_RATE)
        wf.writeframes(raw)


def main() -> None:
    parser = argparse.ArgumentParser(description="Gera os SFX base do Sprint 1 para Godot 4.3.")
    parser.add_argument("--out-dir", default="sfx", help="Pasta de saída para os ficheiros .tres")
    parser.add_argument("--wav-dir", default="", help="Pasta opcional para exportar cópias .wav")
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
    ]

    for name, fn, loop in specs:
        samples = fn()
        tres_path = os.path.join(args.out_dir, f"{name}.tres")
        write_godot_tres(tres_path, samples, loop)
        if args.wav_dir:
            write_wav(os.path.join(args.wav_dir, f"{name}.wav"), samples)
        peak = max(abs(s) for s in samples)
        edge_diff = abs(samples[0] - samples[-1])
        size_kb = os.path.getsize(tres_path) / 1024.0
        print(
            f"{name}: {len(samples)} samples ({len(samples)/SAMPLE_RATE:.2f}s), "
            f"peak={peak:.3f}, loop={loop}, edge_diff={edge_diff:.4f}, tres={size_kb:.1f} KB"
        )


if __name__ == "__main__":
    main()
