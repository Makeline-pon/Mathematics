---
id: product
symbol: "∏"
name_zh: 求积
name_en: Product
order: 60
category: operations
tags: [analysis, n-ary]
---

# `∏` 求积 / Product

> 将一族项按指标累乘的记号。 / Notation for multiplying a family of terms over an index.

| 项目 / Item | 内容 / Value |
| :--- | :--- |
| 符号 / Symbol | `∏`（Unicode: U+220F，LaTeX: `\prod`） |
| 类型 / Type | n 元运算 / n-ary operation |
| 优先级 / Precedence | 作为作用域记号，低于算术运算 / Scope-like notation, lower than arithmetic |
| 结合性 / Associativity | 指标范围决定顺序 / Order determined by index set |

## 形式定义 / Formal Definition

对有限指标集 I 与项 aᵢ，记 ∏ᵢ∈I aᵢ 为所有 aᵢ 的积；常用形式为

∏ᵢ₌₁ⁿ aᵢ = a₁ · a₂ ⋯ aₙ

空积约定为乘法单位元 1。对无穷指标集，若部分积序列收敛且极限非零，则无穷乘积 ∏ᵢ₌₁^∞ aᵢ 定义为此极限。

For a finite index set I and terms aᵢ, ∏ᵢ∈I aᵢ denotes the product of all aᵢ; the common form is

∏ᵢ₌₁ⁿ aᵢ = a₁ · a₂ ⋯ aₙ

The empty product is defined as the multiplicative identity 1. For an infinite index set, if the sequence of partial products converges to a nonzero limit, the infinite product ∏ᵢ₌₁^∞ aᵢ is defined as that limit.

## 读法 / Reading

- 中文：∏ᵢ₌₁ⁿ aᵢ 读作“从 i = 1 到 n 对 aᵢ 求积”。
- English: ∏ᵢ₌₁ⁿ aᵢ is read as "the product of aᵢ from i = 1 to n".

## 示例 / Examples

- 阶乘 / Factorial：∏ᵢ₌₁ⁿ i = n!
- 常数列 / Constant terms：∏ᵢ₌₁ⁿ c = cⁿ
- 平方积 / Product of squares：∏ᵢ₌₁ⁿ i² = (n!)²
- 二项式系数 / Binomial coefficient：C(n, k) = (∏ᵢ₌₁ᵏ (n − i + 1)) / k!

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 乘法性 / Multiplicativity | ∏(aᵢ bᵢ) = (∏aᵢ)(∏bᵢ) | 逐项相乘可拆分 / Termwise product splits |
| 常数提取 / Constant factoring | ∏ᵢ₌₁ⁿ c·aᵢ = cⁿ · ∏ᵢ₌₁ⁿ aᵢ | 常数按项数取幂 / Constant is raised to the number of terms |
| 指标平移 / Index shift | ∏ᵢ₌₁ⁿ aᵢ = ∏ⱼ₌₀ⁿ⁻¹ aⱼ₊₁ | 变量重命名不改变积 / Renaming the index preserves the product |
| 可乘性 / Splitting | ∏ᵢ₌₁ᵐ⁺ⁿ aᵢ = (∏ᵢ₌₁ᵐ aᵢ)(∏ᵢ₌ₘ₊₁ᵐ⁺ⁿ aᵢ) | 指标区间可拆分 / Splitting the index range |
| 空积 / Empty product | ∏ᵢ∈∅ aᵢ = 1 | 乘法单位元约定 / By convention, the multiplicative identity |
| 收敛条件 / Convergence | lim(n→∞) Pₙ ≠ 0 存在 | 无穷乘积需部分积收敛 / Infinite product requires partial-product convergence |

## 相关符号 / Related Symbols

- `×` [乘法 / Multiplication](./multiplication.md)：求积是乘法的 n 元推广。 / Product notation is the n-ary generalization of multiplication.
- `∑` [求和 / Summation](./summation.md)：与求积记号对偶的连加记号。 / Dual notation for repeated addition.
- `!` 阶乘 / Factorial：∏ 的重要特例 n! = ∏ᵢ₌₁ⁿ i。 / An important special case of product notation.