# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Forward differences of the multiplicity of part ten in elementary symmetric partition images

## Original statement

    For every integer $n\geq 0$ and every integer $k\geq 2$, prove or disprove the identity
    
    $$
    \Delta^{k-1}m_{10}\bigl(\operatorname{ImP}_k[n,n+1]\bigr)
    = m_5\bigl(\mathcal{P}(n)\bigr)+m_{10}\bigl(\mathcal{P}[n,n+1]\bigr).
    $$

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca and Bruce E. Sagan, Elementary symmetric partitions, arXiv version three dated October 25, 2024. Section Five, Conjecture Eighteen, fifth displayed identity.

## Definitions and assumptions

    A partition of $t$ is a weakly decreasing list of positive integers whose sum is $t$. Write $\mathcal{P}(t)$ for the set of such partitions and $\mathcal{P}_k(t)$ for those with at least $k$ parts. The empty partition is the unique partition of $0$.
    
    For $\lambda\in\mathcal{P}_k(t)$, form the elementary symmetric partition $\operatorname{pre}_k(\lambda)$ by taking one product of parts for each choice of $k$ distinct positions in $\lambda$ and sorting the products in weakly decreasing order. Equal products from different choices are retained as repeated parts. The image $\operatorname{ImP}_k(t)=\operatorname{pre}_k(\mathcal{P}_k(t))$ is a set, so coincident image partitions of a given input weight are counted once.
    
    For a positive integer $i$, let $m_i(\lambda)$ count parts equal to $i$ in $\lambda$. For a finite collection $S$, put $m_i(S)=\sum_{\lambda\in S}m_i(\lambda)$. Define the interval collections by disjoint union.
    $$
    \mathcal{P}[n,n+1]=\biguplus_{t=n}^{n+1}\mathcal{P}(t),
    \qquad
    \operatorname{ImP}_k[n,n+1]=\biguplus_{t=n}^{n+1}\operatorname{ImP}_k(t).
    $$
    An image partition occurring at both input weights contributes once from each weight.
    
    For a sequence $a$ indexed by nonnegative integers, the forward difference is $(\Delta a)(n)=a(n+1)-a(n)$. The power $\Delta^{k-1}$ means $k-1$ successive applications, with $k$ fixed and $a(n)=m_{10}(\operatorname{ImP}_k[n,n+1])$.
