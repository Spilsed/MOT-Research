- Mass of a distribution: $m=\mu(\mathbb{R})$, the total probability (usually $1$).
- Mean of a distribution: $\frac{1}{m}\int x\,d\mu(x)$. For $\mu_{t}$ this is the forward price at 
maturity $t$ (it depends on $t$, not on $K$). When two distributions have the same mass, comparing means is 
the same as comparing first moments.
- Real markets only quote finitely many strikes $K$ (every $n$ dollars), so the call curve is known
only at those points and you cannot recover the true $\mu_{t}$. Many measures reproduce the same quotes, 
and nothing is known about mass beyond the outermost strikes.
- Martingale: $\mathbb{E}[M_{t+1}\mid M_{0},\dots,M_{t}]=M_{t}$. With zero rates, the underlying is a martingale under the 
risk-neutral measure (otherwise the forward or discounted price is).
