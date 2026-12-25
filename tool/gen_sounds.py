"""Sinh 3 hiệu ứng âm thanh kiểu sáo diều (sáo trúc) bằng thư viện chuẩn.

Thang ngũ cung, hài âm mềm + hơi thở nhẹ + rung (vibrato) => âm hoài niệm.
Chạy: python3 tool/gen_sounds.py
"""
import math
import random
import struct
import wave

RATE = 44100
random.seed(7)

# Nốt theo thang Đô ngũ cung
NOTES = {
    'G4': 392.00, 'A4': 440.00, 'C5': 523.25, 'D5': 587.33,
    'E5': 659.25, 'G5': 783.99, 'A5': 880.00, 'C6': 1046.50,
    'E4': 329.63, 'F4': 349.23,
}


def _flute(freq, dur, amp=0.6, vibrato=5.0, vib_depth=0.004):
    n = int(RATE * dur)
    out = []
    phase = 0.0
    attack = int(RATE * 0.03)
    release = int(RATE * 0.08)
    # hơi thở: nhiễu trắng lọc thô (trung bình trượt) biên độ rất nhỏ
    noise_prev = 0.0
    for i in range(n):
        t = i / RATE
        f = freq * (1.0 + vib_depth * math.sin(2 * math.pi * vibrato * t))
        phase += 2 * math.pi * f / RATE
        tone = (
            math.sin(phase)
            + 0.30 * math.sin(2 * phase)
            + 0.10 * math.sin(3 * phase)
        )
        raw = random.uniform(-1, 1)
        noise_prev = 0.85 * noise_prev + 0.15 * raw
        breath = noise_prev * 0.03
        # đường bao mềm
        if i < attack:
            env = i / attack
        elif i > n - release:
            env = (n - i) / release
        else:
            env = 1.0
        env *= 0.85 + 0.15 * math.exp(-3 * t)  # suy giảm nhẹ tự nhiên
        out.append(amp * env * (tone * 0.5 + breath))
    return out


def _seq(notes, amp=0.6):
    """notes: list of (name_or_freq, dur, gap)"""
    samples = []
    for name, dur, gap in notes:
        freq = name if isinstance(name, (int, float)) else NOTES[name]
        samples.extend(_flute(freq, dur, amp=amp))
        if gap:
            samples.extend([0.0] * int(RATE * gap))
    return samples


def _write(path, samples, peak_target=0.9):
    peak = max(1e-9, max(abs(s) for s in samples))
    scale = peak_target / peak
    data = b''.join(
        struct.pack('<h', int(max(-1, min(1, s * scale)) * 32767))
        for s in samples
    )
    with wave.open(path, 'w') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(data)


def main():
    # Đúng: chuỗi đi lên vui tai E-G-A-C
    correct = _seq([
        ('E5', 0.16, 0.01), ('G5', 0.16, 0.01),
        ('A5', 0.18, 0.01), ('C6', 0.38, 0.0),
    ], amp=0.6)

    # Sai: hai nốt trầm đi xuống, mềm
    wrong = _seq([
        ('G4', 0.24, 0.02), ('E4', 0.42, 0.0),
    ], amp=0.55)

    # Mở tiệm: rải hợp âm G-C-E-G rồi ngân C6
    open_ = _seq([
        ('G4', 0.12, 0.005), ('C5', 0.12, 0.005),
        ('E5', 0.12, 0.005), ('G5', 0.14, 0.01),
        ('C6', 0.45, 0.0),
    ], amp=0.6)

    _write('assets/sounds/correct.wav', correct)
    _write('assets/sounds/wrong.wav', wrong)
    _write('assets/sounds/open.wav', open_)

    # Nhạc nền sáo diều: giai điệu ngũ cung êm, lặp vòng (bắt đầu/kết ở C)
    bg = _seq([
        ('G5', 0.6, 0.03), ('E5', 0.4, 0.03), ('D5', 0.4, 0.03),
        ('E5', 0.8, 0.05),
        ('G5', 0.6, 0.03), ('A5', 0.5, 0.03), ('G5', 0.4, 0.03),
        ('E5', 0.9, 0.05),
        ('D5', 0.5, 0.03), ('E5', 0.4, 0.03), ('G5', 0.5, 0.03),
        ('A5', 0.8, 0.05),
        ('G5', 0.7, 0.03), ('E5', 0.5, 0.03), ('D5', 0.4, 0.03),
        ('C5', 1.4, 0.06),
        ('E5', 0.6, 0.03), ('G5', 0.4, 0.03), ('A5', 0.5, 0.03),
        ('C6', 0.9, 0.05),
        ('A5', 0.6, 0.03), ('G5', 0.5, 0.03), ('E5', 0.9, 0.05),
        ('D5', 0.5, 0.03), ('E5', 0.5, 0.03), ('G5', 0.6, 0.03),
        ('E5', 0.5, 0.03),
        ('D5', 0.6, 0.03), ('C5', 1.6, 0.0),
    ], amp=0.5)
    _write('assets/sounds/bg_flute.wav', bg, peak_target=0.6)
    print('done')


if __name__ == '__main__':
    main()
