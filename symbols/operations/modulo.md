---
id: modulo
symbol: "mod"
name_zh: 模运算
name_en: Modulo
order: 80
category: operations
tags: [arithmetic, binary, number-theory]
---

# `mod` 模运算 / Modulo

> 带余除法中的取余运算，或表示同余关系。 / Remainder operation in Euclidean division, or congruence relation.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `mod`（LaTeX: `\bmod` 或 `\pmod{n}`）；常用 `a mod b` 或 $a \bmod b$ |
| 类型 / Type | 二元运算（取余）/ Binary operation (remainder)；也作同余关系记号 / also congruence notation |
| 优先级 / Precedence | 低于加减乘除 / Lower than +, −, ×, ÷ |
| 结合性 / Associativity | 左结合 / Left-associative |

## 形式定义 / Formal Definition

对整数 $a$ 与正整数 $b$，欧几里得除法给出唯一整数 $q,r$ 满足 $a = qb + r$ 且 $0 \le r < b$；此时记 $a \bmod b := r$。若 $b \mid (a-c)$，则称 $a$ 与 $c$ 模 $b$ 同余，记作 $a \equiv c \pmod{b}$。

For integers $a$ and positive $b$, Euclidean division gives unique integers $q,r$ with $a = qb + r$ and $0 \le r < b$; then $a \bmod b := r$. If $b \mid (a-c)$, we say $a$ and $c$ are congruent modulo $b$, written $a \equiv c \pmod{b}$.

## 读法 / Reading

- 中文：$a \bmod b$ 读作“$a$ 模 $b$”；$a \equiv c \pmod{b}$ 读作“$a$ 与 $c$ 模 $b$ 同余”。
- English: $a \bmod b$ is read as "$a$ modulo $b$"; $a \equiv c \pmod{b}$ is read as "$a$ is congruent to $c$ modulo $b$".

## 示例 / Examples

- 取余 / Remainder：$7 \bmod 3 = 1$，$10 \bmod 5 = 0$
- 负数 / Negative dividend：$-1 \bmod 5 = 4$（取 $0\le r<b$ 约定 / with $0\le r<b$ convention）
- 同余 / Congruence：$17 \equiv 2 \pmod{5}$
- 密码学 / Cryptography：$a \bmod n$ 用于有限域与模幂运算 / used in finite fields and modular exponentiation

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 余数范围 / Remainder range | $0 \le a \bmod b < b$（$b>0$） | 欧几里得约定 / Euclidean convention |
| 与整除关系 / Divisibility | $a \bmod b = 0 \iff b \mid a$ | 整除的等价刻画 / Equivalent to divisibility |
| 同余可加 / Congruence additivity | $a\equiv c,\ b\equiv d \pmod{n} \Rightarrow a+b\equiv c+d \pmod{n}$ | 同余类上运算良定义 / Well-defined on residue classes |
| 同余可乘 / Congruence multiplicativity | $ab \equiv cd \pmod{n}$ | 乘法在同余下相容 / Compatible under congruence |
| 分配与嵌套 / Composition | $(a \bmod m) \bmod n \ne a \bmod n$ 一般不成立 | 不可随意嵌套 / Cannot be nested in general |
| 非交换 / Non-commutativity | $a \bmod b \ne b \bmod a$（一般情形） | 非对称运算 / Asymmetric operation |

## 相关符号 / Related Symbols

- `÷` [除法 / Division](./division.md)：带余除法给出商 $q$ 与余数 $r$。 / Euclidean division yields quotient $q$ and remainder $r$.
- `−` [减法 / Subtraction](./subtraction.md)：同余类中可用减法取差判断整除。 / Differences of congruent numbers are multiples of the modulus.
- `≡` 同余 / Congruence（符号页待建 / page pending）：$a\equiv c \pmod n$ 是 `mod` 的关系形式。 / The relational form of `mod`.