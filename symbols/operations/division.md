---
id: division
symbol: "÷"
name_zh: 除法
name_en: Division
order: 40
category: operations
tags: [arithmetic, binary]
---

# `÷` 除法 / Division

> 求两数之商的二元运算。 / Binary operation giving the quotient of two numbers.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `÷`（Unicode: U+00F7，LaTeX: `\div` 或 `/`） |
| 类型 / Type | 二元运算 / Binary operation |
| 优先级 / Precedence | 与乘法同级 / Same level as multiplication |
| 结合性 / Associativity | 左结合 / Left-associative |

## 形式定义 / Formal Definition

对任意 $a$ 与 $b \ne 0$，除法定义为 $a \div b := a \cdot b^{-1}$，即乘以 $b$ 的乘法逆元。除法不是独立的基本运算，而是乘法与取倒数运算的复合；因此它既不满足交换律也不满足结合律，且除数不能为零。

For any $a$ and $b \ne 0$, division is defined by $a \div b := a \cdot b^{-1}$, i.e. multiplying by the multiplicative inverse of $b$. Division is not an independent primitive operation but the composition of multiplication with inversion; hence it is neither commutative nor associative, and the divisor must be nonzero.

## 读法 / Reading

- 中文：$a \div b$ 读作“$a$ 除以 $b$”，亦称“$a$ 与 $b$ 的商”。
- English: $a \div b$ is read as "$a$ divided by $b$", or "the quotient of $a$ and $b$".

## 示例 / Examples

- 整数 / Integers：$12 \div 4 = 3$
- 有理数 / Rationals：$\frac{7}{2} = 3.5$
- 有理数除法 / Rational division：$\frac{2}{3} \div \frac{4}{5} = \frac{5}{6}$
- 复数 / Complex numbers：$\frac{a+bi}{c+di} = \frac{(a+bi)(c-di)}{c^2+d^2}$（$c+di\ne 0$）

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 非交换性 / Non-commutativity | $a \div b \ne b \div a$（一般情形 / in general） | 仅特殊值相等 / equal only in special cases |
| 非结合性 / Non-associativity | $(a \div b) \div c \ne a \div (b \div c)$（一般情形） | 需用括号明确顺序 / parentheses required |
| 与逆元的关系 / Inverse relation | $a \div b = a \cdot b^{-1}$ | 除法由乘法定义 / defined via multiplication |
| 除数限制 / Nonzero divisor | $b \ne 0$ | 除以零无定义 / division by zero is undefined |
| 单位元 / Identity | $a \div 1 = a$ | $1$ 为右单位元 / right identity |
| 分配律 / Distributivity | $(a+b)\div c = a\div c + b\div c$ | 右分配；左分配一般不成立 / right-distributive only |
| 保序性 / Monotonicity | $a\le b,\ c>0 \Rightarrow a\div c\le b\div c$ | 正除数保序 / positive divisor preserves order |

## 相关符号 / Related Symbols

- `×` [乘法 / Multiplication](./multiplication.md)：除法是乘法的逆运算，$a \div b := a \cdot b^{-1}$。 / Division is the inverse operation of multiplication.
- `+` [加法 / Addition](./addition.md)：多个相等项相加可由乘法简写。 / Repeated addition is abbreviated by multiplication.
- `mod` [模运算 / Modulo](./modulo.md)：带余除法给出商与余数。 / Euclidean division yields quotient and remainder.