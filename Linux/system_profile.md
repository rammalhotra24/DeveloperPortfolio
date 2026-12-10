# Workstation System Profile

| Component | Specification |
| :--- | :--- |
| CPU Model Name and Cores | [Paste your CPU Model & Core count from lscpu] |
| Total RAM and Available RAM | [Paste Total & Available RAM from free -h] |
| Primary Storage Size and Type | [Paste Disk Size & SSD/HDD from lsblk] |
| Operating System and Kernel | [Paste OS name & kernel version from uname -a] |

## Binary Number Representation

### Decimal 75 to Binary (Repeated Division by 2)
* 75 ÷ 2 = 37 remainder **1** (LSB)
* 37 ÷ 2 = 18 remainder **1**
* 18 ÷ 2 = 9 remainder **0**
* 9 ÷ 2 = 4 remainder **1**
* 4 ÷ 2 = 2 remainder **0**
* 2 ÷ 2 = 1 remainder **0**
* 1 ÷ 2 = 0 remainder **1** (MSB)

Reading remainders from bottom to top: **$75_{10} = 1001011_2$**

### Binary 110101 to Decimal (Positional Weight Method)
* $(1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0)$
* $= 32 + 16 + 0 + 4 + 0 + 1 = 53_{10}$

### Why Computers Use Binary Internally
Computers use binary internally because digital transistors reliably represent two distinct voltage states—ON (1) and OFF (0)—which minimizes electrical noise and hardware errors.
