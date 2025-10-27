import numpy as np
import matplotlib.pyplot as plt

# 参数设置
omega_c = 10       # 载波角频率(rad/s)
T = 2              # 三角波周期
duration = 4       # 绘图时长（秒）
fs = 1000          # 采样率

# 时间轴
t = np.arange(-duration/2, duration/2, 1/fs)

# 自定义R(t)：周期为T的三角波
def R(t, T=2):
    t_mod = np.mod(t + T/2, T) - T/2  # 映射到 [-T/2, T/2)
    r = np.zeros_like(t_mod)
    mask1 = (t_mod >= -T/2) & (t_mod < 0)
    mask2 = (t_mod >= 0) & (t_mod < T/2)
    r[mask1] = 1 + (t_mod[mask1] / (T/2))
    r[mask2] = 1 - (t_mod[mask2] / (T/2))
    return r

# 计算R(t)和输出信号
R_t = R(t, T)
y = 0.5 * R_t * np.cos(omega_c * t)

# 绘图
plt.figure(figsize=(10,4))
plt.plot(t, y, label=r'$\frac{1}{2}R(t)\cos(\omega_c t)$')
plt.plot(t, R_t, '--', alpha=0.5, label='$R(t)$')
plt.xlabel('Time (s)')
plt.ylabel('Amplitude')
plt.title(r'$\frac{1}{2}R(t)\cos(\omega_c t)$, where $R(t)$ is a triangle wave')
plt.legend()
plt.grid(True)
plt.tight_layout()
plt.show()

