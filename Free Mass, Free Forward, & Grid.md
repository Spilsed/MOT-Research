- Common total, but the value of that total is free
	- Two rules for this:
		- Mandatory: every repaired column must end with the same total probability ($m$)
		- Free: the repair can choose $m$, it can be smaller than one (mass destroyed), or larger 
(mass created). The totals must agree because the convexity is only ever a comparison between 
equally weighted bar charts, and a fair model conserves probability along a path 
(one unit of belief at one $M_{t}$ cannot become $0.6$ at the next).
		- $m$ is left free because that guarantees an answer always exists.
			- $m=0$, is deleting every quote. Which is allowed, and always a solution.
   - Throwing away everything is a valid upper bound on the cost: $L\leq\sum_{t}\mu_{t}(\mathbb{R})$,
   - which is $T+1$ when every column has mass $1$.
- The forward is free
	- All columns need the same average, but the common value can change.
	- In the LP this is imposed as all columns sharing the same raw first moment $\int x\,d\nu_{t}$,
  - with that common value free (equal masses make this the same as equal means, and it stays linear).
	- Equivalent to letting the repair choose a different forward level for the whole chain
	- You can add this as an extra condition (fix the forward) and nothing else really changes
- The grid is part of the input
	- You can never put mass at a $K$ that was never quoted (at any maturity, i.e. the combined grid)
	- This keeps the LP finite (one variable per quoted point). It also makes call curves piecewise linear
 - with kinks only at grid points, so checking finitely many $K$ is enough.
