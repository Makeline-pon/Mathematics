---
id: addition
symbol: "+"
name_zh: 加法
name_en: Addition
order: 10
category: operations
tags: [arithmetic, binary]
---

# `+` 加法 / Addition

> 将两个数映射为其和的二元运算。 / Binary operation mapping two numbers to their sum.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `+`（Unicode: U+002B，LaTeX: `+`） |
| 类型 / Type | 二元运算 / Binary operation |
| 优先级 / Precedence | 低于乘法 / Lower than multiplication |
| 结合性 / Associativity | 左结合 / Left-associative |

## 形式定义 / Formal Definition

在抽象代数中，加法是集合 $S$ 上的二元运算 $+ : S \times S \to S$，将有序对 $(a,b)$ 映射为 $a+b$。对于标准数系，加法满足相应公理：在皮亚诺算术中由 $a+0=a$ 与 $a+S(b)=S(a+b)$ 递归定义；在实数域 $\mathbb{R}$ 中，$(\mathbb{R},+)$ 构成阿贝尔群。

In abstract algebra, addition is a binary operation $+ : S \times S \to S$ on a set $S$, mapping an ordered pair $(a,b)$ to $a+b$. On standard number systems, addition satisfies the corresponding axioms: in Peano arithmetic it is defined recursively by $a+0=a$ and $a+S(b)=S(a+b)$; in the real field $\mathbb{R}$, $(\mathbb{R},+)$ forms an abelian group.

## 读法 / Reading

- 中文：$a+b$ 读作“$a$ 加 $b$”，亦可称为“$a$ 与 $b$ 的和”。
- English: $a+b$ is read as "$a$ plus $b$", or "the sum of $a$ and $b$".

## 示例 / Examples

- 自然数 / Natural numbers：$2+3=5$
- 整数 / Integers：$(-1)+4=3$
- 有理数 / Rationals：$\frac{1}{2}+\frac{1}{3}=\frac{5}{6}$
- 复数 / Complex numbers：$(a+bi)+(c+di)=(a+c)+(b+d)i$

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 封闭性 / Closure | $a+b \in S$ | 在相应数集或代数结构中封闭 / Closed in the given number set or algebraic structure |
| 交换律 / Commutativity | $a+b=b+a$ | $(\mathbb{R},+)$ 为阿贝尔群 / $(\mathbb{R},+)$ is an abelian group |
| 结合律 / Associativity | $(a+b)+c=a+(b+c)$ | 运算顺序不影响结果 / Parentheses do not affect the result |
| 加法单位元 / Identity | $a+0=a$ | $0$ 为加法零元 / $0$ is the additive identity |
| 加法逆元 / Inverse | $a+(-a)=0$ | 每个元素存在相反数 / Every element has an additive inverse |
| 消去律 / Cancellation | $a+c=b+c \Rightarrow a=b$ | 群结构的基本性质 / Basic property of a group |
| 分配律 / Distributivity | $a(b+c)=ab+ac$ | 与乘法相容 / Compatible with multiplication |
| 保序性 / Monotonicity | $a\le b \Rightarrow a+c\le b+c$ | 适用于有序数系（如 $\mathbb{R}$） / Holds in ordered systems such as $\mathbb{R}$ |

## 相关符号 / Related Symbols

- `−` [减法 / Subtraction](./subtraction.md)：加法的逆运算，$a-b := a+(-b)$。 / Inverse operation of addition.
- `×` [乘法 / Multiplication](./multiplication.md)：在 $\mathbb{N}$ 上可视为重复加法，并通过分配律与加法相容。 / Viewed as repeated addition on $\mathbb{N}$, compatible via distributivity.
- `÷` [除法 / Division](./division.md)：乘法的逆运算。 / Inverse operation of multiplication.
- `±` [正负号 / Plus-Minus](./plus-minus.md)：表示正、负两种可能的符号选择。 / Denotes plus-or-minus sign choices.
- `∑` [求和 / Summation](./summation.md)：加法运算的 $n$ 元推广记号。 / $n$-ary generalization of addition.