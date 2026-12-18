---
id: multiplication
symbol: "×"
name_zh: 乘法
name_en: Multiplication
order: 30
category: operations
tags: [arithmetic, binary]
---

# `×` 乘法 / Multiplication

> 将两个数映射为其积的二元运算。 / Binary operation mapping two numbers to their product.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `×`（Unicode: U+00D7，LaTeX: `\times`） |
| 类型 / Type | 二元运算 / Binary operation |
| 优先级 / Precedence | 高于加法 / Higher than addition |
| 结合性 / Associativity | 左结合 / Left-associative |

## 形式定义 / Formal Definition

在自然数上，乘法由递归定义：$a \cdot 0 = 0$，$a \cdot S(b) = a \cdot b + a$。在一般代数结构中，乘法是集合 $S$ 上的二元运算 $\cdot : S \times S \to S$，满足结合律与单位元时，$(S,\cdot)$ 构成幺半群；若每个非零元素还有逆元，则构成群；若同时对加法满足分配律，则构成环或域。

On natural numbers, multiplication is defined recursively by $a \cdot 0 = 0$ and $a \cdot S(b) = a \cdot b + a$. In general algebraic structures, multiplication is a binary operation $\cdot : S \times S \to S$; with associativity and identity, $(S,\cdot)$ is a monoid, and with inverses for nonzero elements it is a group. Together with addition and distributivity, it forms a ring or field.

## 读法 / Reading

- 中文：$a \times b$ 读作“$a$ 乘 $b$”，亦称“$a$ 与 $b$ 的积”。
- English: $a \times b$ is read as "$a$ times $b$", or "the product of $a$ and $b$".

## 示例 / Examples

- 自然数 / Natural numbers：$3 \times 4 = 12$
- 整数 / Integers：$(-2) \times 3 = -6$
- 有理数 / Rationals：$\frac{2}{3} \times \frac{3}{4} = \frac{1}{2}$
- 复数 / Complex numbers：$(a+bi)(c+di)=(ac-bd)+(ad+bc)i$

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 封闭性 / Closure | $a \cdot b \in S$ | 在相应数集或代数结构中封闭 / Closed in the given structure |
| 交换律 / Commutativity | $a \cdot b = b \cdot a$ | 在 $\mathbb{R}$、$\mathbb{C}$ 中成立；矩阵乘法不成立 / Holds in $\mathbb{R}, \mathbb{C}$; fails for matrices |
| 结合律 / Associativity | $(a \cdot b)\cdot c = a\cdot(b\cdot c)$ | 运算顺序不影响结果 / Parentheses do not affect the result |
| 乘法单位元 / Identity | $a \cdot 1 = a$ | $1$ 为乘法幺元 / $1$ is the multiplicative identity |
| 乘法逆元 / Inverse | $a \cdot a^{-1}=1$（$a\ne 0$） | 非零元素存在倒数 / Nonzero elements have reciprocals |
| 零因子 / Zero absorption | $a \cdot 0 = 0$ | 零吸收一切 / Zero absorbs all elements |
| 分配律 / Distributivity | $a(b+c)=ab+ac$ | 与加法相容 / Compatible with addition |
| 保序性 / Monotonicity | $a\le b,\ c>0 \Rightarrow ac\le bc$ | 正数乘法保序 / Positive multiplication preserves order |

## 相关符号 / Related Symbols

- `+` [加法 / Addition](./addition.md)：在 $\mathbb{N}$ 上乘法可视为重复加法。 / Viewed as repeated addition on $\mathbb{N}$.
- `−` [减法 / Subtraction](./subtraction.md)：乘法与减法通过分配律相容。 / Compatible with subtraction via distributivity.
- `÷` [除法 / Division](./division.md)：乘法的逆运算，$a \div b := a \cdot b^{-1}$（$b\ne 0$）。 / Inverse operation of multiplication.
- `∏` [求积 / Product](./product.md)：乘法运算的 $n$ 元推广记号。 / $n$-ary generalization of multiplication.