- An option chain is a set of call quotes $C(K,t)$ over strikes $K$ and maturities $t=0,\dots,T$. Assume zero rates so prices are undiscounted.

- $M_{t}$ is the underlying price at maturity $t$, and $\mu_{t}$ is its law. The quote of a call at strike $K$ is $\mathbb{E}_{\mu_{t}}[(M_{t}-K)^{+}]$, the average call payoff if the price is drawn from $\mu_{t}$.

- $\mu_{t}$ is the risk-neutral distribution at maturity $t$. It is a pricing measure implied by the quotes, not a forecast of the real-world price.

%% The reason that calls determine $\mu_{t}$ is that the slope of the call curve is $-\mathbb{P}(M_t>K)$, so the second derivative in $K$, is the density. For a discrete $\mu_t$, the second difference of the call curve gives mass at each individual strike. %%

%% I wanted $f$ to connect to the notation from beforehand. Because our quote is $C(K,t)$, I decided to redefine the call curve of a distribution $\mu$ as $C_\mu(K)=\mathbb{E}_\mu[(X-K)^+]$. Then the chain is only $C(K,t)=C_{\mu_t}(K)$. This function ends up working for any distrubution, which no longer limits it to markets. %%

- The call quotes at every strike $K$ for a fixed $M_{t}$ determine $\mu_{t}$. The slope in $K$ is $-\mathbb{P}(M_{t}>K)$, so the second derivative in $K$ is the density of $\mu_{t}$. For a discrete $\mu_{t}$, the second difference gives the mass at each strike. Requires $\mathbb{E}|M_{t}|<\infty$.
- The call curve of a distribution $\mu$ is $C_{\mu}(K)=\mathbb{E}_{\mu}[(X-K)^{+}]$, so the chain is $C(K,t)=C_{\mu_{t}}(K)$.
	- non-increasing, with slope in $[-1,0]$
	- convex
	- $C_{\mu}(K)\to 0$ as $K\to\infty$, and $C_{\mu}(K)=\text{mean}-K$ for $K$ below the support
	- For distributions with the same mass and mean, comparing them is the same as comparing their call curves (this is convex order, below)
