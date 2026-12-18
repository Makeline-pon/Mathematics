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
| 类型 / Type | $n$ 元运算 / $n$-ary operation |
| 优先级 / Precedence | 作为作用域记号，低于算术运算 / Scope-like notation, lower than arithmetic |
| 结合性 / Associativity | 指标范围决定顺序 / Order determined by index set |

## 形式定义 / Formal Definition

对有限指标集 $I$ 与项 $a_i$，记 $\prod_{i\in I} a_i$ 为所有 $a_i$ 的积；常用形式为
$$\prod_{i=1}^{n} a_i = a_1 \cdot a_2 \cdots a_n.$$
空积约定为乘法单位元 $1$。对无穷指标集，若部分积序列收敛且极限非零，则无穷乘积 $\prod_{i=1}^{\infty} a_i$ 定义为此极限。

For a finite index set $I$ and terms $a_i$, $\prod_{i\in I} a_i$ denotes the product of all $a_i$; the common form is
$$\prod_{i=1}^{n} a_i = a_1 \cdot a_2 \cdots a_n.$$
The empty product is defined as the multiplicative identity $1$. For an infinite index set, if the sequence of partial products converges to a nonzero limit, the infinite product $\prod_{i=1}^{\infty} a_i$ is defined as that limit.

## 读法 / Reading

- 中文：$\prod_{i=1}^{n} a_i$ 读作“从 $i=1$ 到 $n$ 对 $a_i$ 求积”。
- English: $\prod_{i=1}^{n} a_i$ is read as "the product of $a_i$ from $i=1$ to $n$".

## 示例 / Examples

- 阶乘 / Factorial：$\prod_{i=1}^{n} i = n!$
- 常数列 / Constant terms：$\prod_{i=1}^{n} c = c^n$
- 平方积 / Product of squares：$\prod_{i=1}^{n} i^2 = (n!)^2$
- 二项式系数 / Binomial coefficient：$\binom{n}{k} = \frac{\prod_{i=1}^{k} (n-i+1)}{k!}$

## 代数性质 / Algebraic Properties

| 性质 / Property | 表达式 / Statement | 说明 / Note |
| :--- | :--- | :--- |
| 乘法性 / Multiplicativity | $\prod (a_i b_i)=\left(\prod a_i\right)\left(\prod b_i\right)$ | 逐项相乘可拆分 / Termwise product splits |
| 常数提取 / Constant factoring | $\prod_{i=1}^{n} c a_i = c^n \prod_{i=1}^{n} a_i$ | 常数按项数取幂 / Constant is raised to the number of terms |
| 指标平移 / Index shift | $\prod_{i=1}^{n} a_i = \prod_{j=0}^{n-1} a_{j+1}$ | 变量重命名不改变积 / Renaming the index preserves the product |
| 可乘性 / Splitting | $\prod_{i=1}^{m+n} a_i = \left(\prod_{i=1}^{m} a_i\right)\left(\prod_{i=m+1}^{m+n} a_i\right)$ | 指标区间可拆分 / Splitting the index range |
| 空积 / Empty product | $\prod_{i\in\varnothing} a_i = 1$ | 乘法单位元约定 / By convention, the multiplicative identity |
| 收敛条件 / Convergence | $\lim_{n\to\infty} P_n \ne 0$ 存在 | 无穷乘积需部分积收敛 / Infinite product requires partial-product convergence |

## 相关符号 / Related Symbols

- `×` [乘法 / Multiplication](./multiplication.md)：求积是乘法的 $n$ 元推广。 / Product notation is the $n$-ary generalization of multiplication.
- `∑` [求和 / Summation](./summation.md)：与求积记号对偶的连加记号。 / Dual notation for repeated addition.
- `!` 阶乘 / Factorial：$\prod$ 的重要特例 $n!=\prod_{i=1}^{n} i$。 / An important special case of product notation.