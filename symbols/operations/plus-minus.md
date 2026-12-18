---
id: plus-minus
symbol: "±"
name_zh: 正负号
name_en: Plus-Minus
order: 70
category: operations
tags: [sign, unary, ambiguity]
---

# `±` 正负号 / Plus-Minus

> 同时表示正、负两种可能的符号选择。 / Indicates either a positive or negative choice.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `±`（Unicode: U+00B1，LaTeX: `±`）；对偶符号为 `∓`（U+2213，`∓`） |
| 类型 / Type | 符号约定 / 一元符号操作 / Sign convention, unary notation |
| 优先级 / Precedence | 不参与算术优先级，仅表示二选一 / Not an arithmetic operator; denotes a two-way choice |
| 结合性 / Associativity | 不适用 / Not applicable |

## 形式定义 / Formal Definition

`±` 用于紧凑地表达两个关联的取值或表达式。当写作 a ± b 时，它表示集合 \{a+b,\ a-b\}，或在公式中表示“上号取上、下号取下”的同序选择。若同一公式中同时出现 `±` 与 `∓`，则约定二者取相反分支：± 取正时 ∓ 取负。

The symbol `±` compactly expresses two correlated choices. When written a ± b, it denotes the set \{a+b,\ a-b\}, or in an equation it indicates a correlated choice: the upper sign goes with the upper sign, and the lower with the lower. When both `±` and `∓` appear in one formula, they are taken with opposite signs: when `±` is plus, `∓` is minus.

## 读法 / Reading

- 中文：a ± b 读作“a 正负 b”，或“a 加减 b”。
- English: a ± b is read as "a plus or minus b".

## 示例 / Examples

- 集合表示 / Set notation：x = 3 ± 1 \iff x ∈ \{2, 4\}
- 二次方程求根 / Quadratic formula：x = \frac{-b ± \sqrt{b^2-4ac}}{2a}
- 对偶出现 / Paired signs：\cos(\alpha ± \beta) = \cos\alpha\cos\beta ∓ \sin\alpha\sin\beta
- 误差表示 / Error margin：m ± \varepsilon 表示测量值及不确定度 / measured value with uncertainty

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 双值性 / Two-valued nature | a ± b = \{a+b,\ a-b\} | 表示两个可能值 / Two possible values |
| 与减法关系 / Relation to subtraction | a ± b = a + (± b) | 即加或减 b / Plus or minus b |
| 对偶符号 / Dual symbol | ± 与 ∓ 同现时取相反分支 / Opposite branches when paired with ∓ | 同序对应约定 / Correlated-sign convention |
| 乘法展开 / Product expansion | (a ± b)^2 = a^2 ± 2ab + b^2 | 交叉项符号保持一致 / Sign of cross term matches |
| 非交换 / Not commutative | 不构成运算 / Not an operation | 只是符号约定 / Notation only |
| 结合性 / Associativity | 不适用 / Not applicable | 不作为二元运算使用 / Not used as a binary operation |

## 相关符号 / Related Symbols

- `+` [加法 / Addition](./addition.md)：a ± b 的上分支对应加法。 / Upper branch corresponds to addition.
- `−` [减法 / Subtraction](./subtraction.md)：下分支对应减法。 / Lower branch corresponds to subtraction.
- `√` 根号 / Radical：求根公式中常与 `±` 成对出现。 / Often paired with `±` in root formulas.