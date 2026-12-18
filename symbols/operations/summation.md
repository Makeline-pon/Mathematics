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
| 符号 / Symbol | `∑`（Unicode: U+2211，LaTeX: `∑`） |
| 类型 / Type | n 元运算 / n-ary operation |
| 优先级 / Precedence | 作为作用域记号，低于算术运算 / Scope-like notation, lower than arithmetic |
| 结合性 / Associativity | 指标范围决定顺序 / Order determined by index set |

## 形式定义 / Formal Definition

对有限指标集 I 与项 a_i，记 ∑_{i∈ I} a_i 为所有 a_i 的和；常用形式为
∑_{i=1}ⁿ a_i = a_1 + a_2 + ·s + a_n.
当指标集无穷且部分和序列收敛时，级数 ∑_{i=1}^{∈fty} a_i 定义为部分和 S_n=∑_{i=1}ⁿ a_i 的极限。

For a finite index set I and terms a_i, ∑_{i∈ I} a_i denotes the sum of all a_i; the common form is
∑_{i=1}ⁿ a_i = a_1 + a_2 + ·s + a_n.
For an infinite index set, if the sequence of partial sums converges, the series ∑_{i=1}^{∈fty} a_i is defined as the limit of S_n=∑_{i=1}ⁿ a_i.

## 读法 / Reading

- 中文：∑_{i=1}ⁿ a_i 读作“从 i=1 到 n 对 a_i 求和”。
- English: ∑_{i=1}ⁿ a_i is read as "the sum of a_i from i=1 to n".

## 示例 / Examples

- 常数列 / Constant terms：∑_{i=1}ⁿ 1 = n
- 整数和 / Sum of integers：∑_{i=1}ⁿ i = n(n+1)/2
- 平方和 / Sum of squares：∑_{i=1}ⁿ i^2 = \frac{n(n+1)(2n+1)}{6}
- 几何级数 / Geometric series：∑_{i=0}ⁿ r^i = \frac{1-r^{n+1}}{1-r}（r≠ 1）

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 线性性 / Linearity | ∑ (c a_i + d b_i)=c∑ a_i+d∑ b_i | 可逐项相加并提取常数 / Termwise addition and constant factoring |
| 指标平移 / Index shift | ∑_{i=1}ⁿ a_i = ∑_{j=0}^{n-1} a_{j+1} | 变量重命名不改变和 / Renaming the index preserves the sum |
| 可加性 / Additivity | ∑_{i=1}^{m+n} a_i = ∑_{i=1}^{m} a_i + ∑_{i=m+1}^{m+n} a_i | 指标区间可拆分 / Splitting the index range |
| 空和 / Empty sum | ∑_{i∈\varnothing} a_i = 0 | 加法单位元约定 / By convention, the additive identity |
| 双重求和 / Double sum | ∑_i ∑_j a_{ij} | 有限情形可交换求和次序 / Order may be exchanged for finite sums |
| 收敛条件 / Convergence | \lim_{n→∈fty} S_n 存在 | 无穷级数需部分和收敛 / Infinite series requires partial-sum convergence |

## 相关符号 / Related Symbols

- `+` [加法 / Addition](./addition.md)：求和是加法的 n 元推广。 / Summation is the n-ary generalization of addition.
- `∏` [求积 / Product](./product.md)：与求和记号对偶的连乘记号。 / Dual notation for repeated multiplication.
- `!` 阶乘 / Factorial：可写为 ∏ 的特例 n!=∏_{i=1}ⁿ i。 / A special case of product notation.