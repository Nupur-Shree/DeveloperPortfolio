# Linux System Profile

## Operating System
- OS: Ubuntu 26.04.1 LTS (Resolute Raccoon)
- Kernel: Linux 6.18.58.1-microsoft-standard-WSL2
- Architecture: x86_64 (64-bit)
- Environment: Ubuntu on Windows Subsystem for Linux 2 (WSL2)

## Hardware Specifications

| Component | Specification |
|---|---|
| Processor | 11th Gen Intel Core i5-1135G7 @ 2.40 GHz |
| CPU Cores | 4 physical cores |
| Logical Processors | 8 threads |
| Installed RAM | 7.74 GiB (approximately 8 GB) |
| WSL-visible Memory | 3.7 GiB |
| WSL Swap | 1.0 GiB |
| Primary Storage | KIOXIA NVMe 512 GB SSD |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel | Linux 6.18.58.1-microsoft-standard-WSL2 |
| Architecture | x86_64 (64-bit) |
| Virtualization | Intel VT-x, Microsoft Hypervisor, WSL2 |

## Binary Number Representation

Computers use binary internally because electronic circuits can reliably represent two states, represented as 0 and 1.

### 1. Decimal 75 to Binary

Repeatedly divide 75 by 2 and record each remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top:

**(75)₁₀ = (1001011)₂**

### 2. Binary 110101 to Decimal

Multiply each binary digit by its corresponding power of 2.

(110101)₂

= (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)

= 32 + 16 + 0 + 4 + 0 + 1

**= (53)₁₀**

## Virtualization
- Virtualization support: Intel VT-x
- Hypervisor: Microsoft
- Platform: WSL2
