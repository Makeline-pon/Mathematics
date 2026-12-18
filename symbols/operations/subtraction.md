---
id: subtraction
symbol: "−"
name_zh: 减法
name_en: Subtraction
order: 20
category: operations
tags: [arithmetic, binary]
---

# `−` 减法 / Subtraction

> 求两数之差的二元运算。 / Binary operation giving the difference of two numbers.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `−`（Unicode: U+2212，LaTeX: `-` 或 `\minus`） |
| 类型 / Type | 二元运算 / Binary operation |
| 优先级 / Precedence | 与加法同级 / Same level as addition |
| 结合性 / Associativity | 左结合 / Left-associative |

## 形式定义 / Formal Definition

对任意数 a, b，减法定义为 `a − b := a + (−b)`，即加上 b 的加法逆元。在抽象代数中，减法并非独立的基本运算，而是由加法与取负运算复合而成；因此它不满足交换律与结合律。

For any numbers a, b, subtraction is defined by `a − b := a + (−b)`, i.e. adding the additive inverse of b. In abstract algebra, subtraction is not an independent primitive operation but the composition of addition with negation; hence it is neither commutative nor associative.

## 读法 / Reading

- 中文：a − b 读作“a 减 b”，亦称“a 与 b 的差”。
- English: a − b is read as "a minus b", or "the difference of a and b".

## 示例 / Examples

- 自然数 / Natural numbers：5 − 2 = 3；2 − 5 在 ℕ 中无定义 / undefined in ℕ
- 整数 / Integers：3 − 5 = −2
- 有理数 / Rationals：3/4 − 1/2 = 1/4
- 复数 / Complex numbers：(a + bi) − (c + di) = (a − c) + (b − d)i

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 非交换性 / Non-commutativity | a − b ≠ b − a（一般情形 / in general） | 仅在 a = b 时相等 / equal only when a = b |
| 非结合性 / Non-associativity | (a − b) − c ≠ a − (b − c)（一般情形） | 需用括号明确顺序 / parentheses required |
| 与逆元的关系 / Inverse relation | a − b = a + (−b) | 减法由加法定义 / defined via addition |
| 零的性质 / Zero | a − 0 = a，a − a = 0 | 0 为右单位元 / right identity |
| 分配律 / Distributivity | a(b − c) = ab − ac | 与乘法相容 / compatible with multiplication |
| 保序性 / Monotonicity | a ≤ b ⇒ a − c ≤ b − c | 适用于有序数系 / holds in ordered systems |

## 相关符号 / Related Symbols

- `+` [加法 / Addition](./addition.md)：减法是加法的逆运算，a − b := a + (−b)。 / Subtraction is the inverse operation of addition.
- `×` [乘法 / Multiplication](./multiplication.md)：通过分配律与减法相容。 / Compatible with subtraction via distributivity.
- `±` [正负号 / Plus-Minus](./plus-minus.md)：表示正、负两种可能的符号选择。 / Denotes plus-or-minus sign choices.