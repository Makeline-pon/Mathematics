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

对任意 a 与 b ≠ 0，除法定义为 `a ÷ b := a · b⁻¹`，即乘以 b 的乘法逆元。除法不是独立的基本运算，而是乘法与取倒数运算的复合；因此它既不满足交换律也不满足结合律，且除数不能为零。

For any a and b ≠ 0, division is defined by `a ÷ b := a · b⁻¹`, i.e. multiplying by the multiplicative inverse of b. Division is not an independent primitive operation but the composition of multiplication with inversion; hence it is neither commutative nor associative, and the divisor must be nonzero.

## 读法 / Reading

- 中文：a ÷ b 读作“a 除以 b”，亦称“a 与 b 的商”。
- English: a ÷ b is read as "a divided by b", or "the quotient of a and b".

## 示例 / Examples

- 整数 / Integers：12 ÷ 4 = 3
- 有理数 / Rationals：7/2 = 3.5
- 有理数除法 / Rational division：(2/3) ÷ (4/5) = 5/6
- 复数 / Complex numbers：(a + bi)/(c + di) = ((a + bi)(c − di))/(c² + d²)（c + di ≠ 0）

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 非交换性 / Non-commutativity | a ÷ b ≠ b ÷ a（一般情形 / in general） | 仅特殊值相等 / equal only in special cases |
| 非结合性 / Non-associativity | (a ÷ b) ÷ c ≠ a ÷ (b ÷ c)（一般情形） | 需用括号明确顺序 / parentheses required |
| 与逆元的关系 / Inverse relation | a ÷ b = a · b⁻¹ | 除法由乘法定义 / defined via multiplication |
| 除数限制 / Nonzero divisor | b ≠ 0 | 除以零无定义 / division by zero is undefined |
| 单位元 / Identity | a ÷ 1 = a | 1 为右单位元 / right identity |
| 分配律 / Distributivity | (a + b) ÷ c = a ÷ c + b ÷ c | 右分配；左分配一般不成立 / right-distributive only |
| 保序性 / Monotonicity | a ≤ b，c > 0 ⇒ a ÷ c ≤ b ÷ c | 正除数保序 / positive divisor preserves order |

## 相关符号 / Related Symbols

- `×` [乘法 / Multiplication](./multiplication.md)：除法是乘法的逆运算，a ÷ b := a · b⁻¹。 / Division is the inverse operation of multiplication.
- `+` [加法 / Addition](./addition.md)：多个相等项相加可由乘法简写。 / Repeated addition is abbreviated by multiplication.
- `mod` [模运算 / Modulo](./modulo.md)：带余除法给出商与余数。 / Euclidean division yields quotient and remainder.