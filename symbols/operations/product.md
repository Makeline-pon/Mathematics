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
| 符号 / Symbol | `∏`（Unicode: U+220F，LaTeX: `∏`） |
| 类型 / Type | n 元运算 / n-ary operation |
| 优先级 / Precedence | 作为作用域记号，低于算术运算 / Scope-like notation, lower than arithmetic |
| 结合性 / Associativity | 指标范围决定顺序 / Order determined by index set |

## 形式定义 / Formal Definition

对有限指标集 I 与项 a_i，记 ∏_{i∈ I} a_i 为所有 a_i 的积；常用形式为
∏_{i=1}ⁿ a_i = a_1 · a_2 ·s a_n.
空积约定为乘法单位元 1。对无穷指标集，若部分积序列收敛且极限非零，则无穷乘积 ∏_{i=1}^{∈fty} a_i 定义为此极限。

For a finite index set I and terms a_i, ∏_{i∈ I} a_i denotes the product of all a_i; the common form is
∏_{i=1}ⁿ a_i = a_1 · a_2 ·s a_n.
The empty product is defined as the multiplicative identity 1. For an infinite index set, if the sequence of partial products converges to a nonzero limit, the infinite product ∏_{i=1}^{∈fty} a_i is defined as that limit.

## 读法 / Reading

- 中文：∏_{i=1}ⁿ a_i 读作“从 i=1 到 n 对 a_i 求积”。
- English: ∏_{i=1}ⁿ a_i is read as "the product of a_i from i=1 to n".

## 示例 / Examples

- 阶乘 / Factorial：∏_{i=1}ⁿ i = n!
- 常数列 / Constant terms：∏_{i=1}ⁿ c = c^n
- 平方积 / Product of squares：∏_{i=1}ⁿ i^2 = (n!)^2
- 二项式系数 / Binomial coefficient：\binom{n}{k} = \frac{∏_{i=1}^{k} (n-i+1)}{k!}

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 乘法性 / Multiplicativity | ∏ (a_i b_i)=≤ft(∏ a_i\right)≤ft(∏ b_i\right) | 逐项相乘可拆分 / Termwise product splits |
| 常数提取 / Constant factoring | ∏_{i=1}ⁿ c a_i = c^n ∏_{i=1}ⁿ a_i | 常数按项数取幂 / Constant is raised to the number of terms |
| 指标平移 / Index shift | ∏_{i=1}ⁿ a_i = ∏_{j=0}^{n-1} a_{j+1} | 变量重命名不改变积 / Renaming the index preserves the product |
| 可乘性 / Splitting | ∏_{i=1}^{m+n} a_i = ≤ft(∏_{i=1}^{m} a_i\right)≤ft(∏_{i=m+1}^{m+n} a_i\right) | 指标区间可拆分 / Splitting the index range |
| 空积 / Empty product | ∏_{i∈\varnothing} a_i = 1 | 乘法单位元约定 / By convention, the multiplicative identity |
| 收敛条件 / Convergence | \lim_{n→∈fty} P_n ≠ 0 存在 | 无穷乘积需部分积收敛 / Infinite product requires partial-product convergence |

## 相关符号 / Related Symbols

- `×` [乘法 / Multiplication](./multiplication.md)：求积是乘法的 n 元推广。 / Product notation is the n-ary generalization of multiplication.
- `∑` [求和 / Summation](./summation.md)：与求积记号对偶的连加记号。 / Dual notation for repeated addition.
- `!` 阶乘 / Factorial：∏ 的重要特例 n!=∏_{i=1}ⁿ i。 / An important special case of product notation.