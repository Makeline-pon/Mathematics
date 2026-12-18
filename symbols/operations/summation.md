---
id: summation
symbol: "∑"
name_zh: 求和
name_en: Summation
order: 50
category: operations
tags: [analysis, n-ary]
---

# `∑` 求和 / Summation

> 将一族项按指标累加的记号。 / Notation for summing a family of terms over an index.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `∑`（Unicode: U+2211，LaTeX: `\sum`） |
| 类型 / Type | n 元运算 / n-ary operation |
| 优先级 / Precedence | 作为作用域记号，低于算术运算 / Scope-like notation, lower than arithmetic |
| 结合性 / Associativity | 指标范围决定顺序 / Order determined by index set |

## 形式定义 / Formal Definition

对有限指标集 I 与项 aᵢ，记 ∑ᵢ∈I aᵢ 为所有 aᵢ 的和；常用形式为

∑ᵢ₌₁ⁿ aᵢ = a₁ + a₂ + ⋯ + aₙ

当指标集无穷且部分和序列收敛时，级数 ∑ᵢ₌₁^∞ aᵢ 定义为部分和 Sₙ = ∑ᵢ₌₁ⁿ aᵢ 的极限。

For a finite index set I and terms aᵢ, ∑ᵢ∈I aᵢ denotes the sum of all aᵢ; the common form is

∑ᵢ₌₁ⁿ aᵢ = a₁ + a₂ + ⋯ + aₙ

For an infinite index set, if the sequence of partial sums converges, the series ∑ᵢ₌₁^∞ aᵢ is defined as the limit of Sₙ = ∑ᵢ₌₁ⁿ aᵢ.

## 读法 / Reading

- 中文：∑ᵢ₌₁ⁿ aᵢ 读作“从 i = 1 到 n 对 aᵢ 求和”。
- English: ∑ᵢ₌₁ⁿ aᵢ is read as "the sum of aᵢ from i = 1 to n".

## 示例 / Examples

- 常数列 / Constant terms：∑ᵢ₌₁ⁿ 1 = n
- 整数和 / Sum of integers：∑ᵢ₌₁ⁿ i = n(n + 1)/2
- 平方和 / Sum of squares：∑ᵢ₌₁ⁿ i² = n(n + 1)(2n + 1)/6
- 几何级数 / Geometric series：∑ᵢ₌₀ⁿ rⁱ = (1 − rⁿ⁺¹)/(1 − r)（r ≠ 1）

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 线性性 / Linearity | ∑(c·aᵢ + d·bᵢ) = c·∑aᵢ + d·∑bᵢ | 可逐项相加并提取常数 / Termwise addition and constant factoring |
| 指标平移 / Index shift | ∑ᵢ₌₁ⁿ aᵢ = ∑ⱼ₌₀ⁿ⁻¹ aⱼ₊₁ | 变量重命名不改变和 / Renaming the index preserves the sum |
| 可加性 / Additivity | ∑ᵢ₌₁ᵐ⁺ⁿ aᵢ = ∑ᵢ₌₁ᵐ aᵢ + ∑ᵢ₌ₘ₊₁ᵐ⁺ⁿ aᵢ | 指标区间可拆分 / Splitting the index range |
| 空和 / Empty sum | ∑ᵢ∈∅ aᵢ = 0 | 加法单位元约定 / By convention, the additive identity |
| 双重求和 / Double sum | ∑ᵢ ∑ⱼ aᵢⱼ | 有限情形可交换求和次序 / Order may be exchanged for finite sums |
| 收敛条件 / Convergence | lim(n→∞) Sₙ 存在 | 无穷级数需部分和收敛 / Infinite series requires partial-sum convergence |

## 相关符号 / Related Symbols

- `+` [加法 / Addition](./addition.md)：求和是加法的 n 元推广。 / Summation is the n-ary generalization of addition.
- `∏` [求积 / Product](./product.md)：与求和记号对偶的连乘记号。 / Dual notation for repeated multiplication.
- `!` 阶乘 / Factorial：可写为 ∏ 的特例 n! = ∏ᵢ₌₁ⁿ i。 / A special case of product notation.