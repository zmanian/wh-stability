#set document(title: "Pulse limits in the Wilhelm–Heinrich oscillator")
#let ink=rgb("#122738")
#let teal=rgb("#00655e")
#set page(paper:"a4", margin:(x:24mm,top:24mm,bottom:24mm),
 header:context [#text(size:9pt,fill:teal,weight:"bold")[DYNAMICAL SYSTEMS  /  RESEARCH NOTE] #h(1fr) #text(size:9pt)[11 December 2026]],
 footer:context [#line(length:100%,stroke:0.5pt+teal) #text(size:9pt)[Working draft · independent review pending] #h(1fr) #text(size:9pt)[#counter(page).display("1 / 1",both:true)]])
#set text(font:"Libertinus Serif",size:11.6pt,fill:ink)
#set par(leading:.61em,justify:true)
#show heading: set text(fill:teal)
#let panel(body)=block(width:100%,fill:rgb("#edf5f3"),inset:12pt,radius:3pt,body)
#let avg(z)=math.chevron.l+z+math.chevron.r
#text(size:25pt,weight:"bold")[Pulse limits in the \
Wilhelm–Heinrich oscillator]
#v(6pt)
#text(size:13pt,fill:teal)[A subsequence theorem for arbitrary positive cycles at fixed gain]
#v(10pt)
*Abstract.* A slow filter in a three-species chemical oscillator separates a short pulse from a long recovery. We show that every sequence of cycles at a fixed distance above the Hopf threshold in gain coordinates admits a subsequence converging to a nonzero pulse. Its incoming and outgoing slopes satisfy the return equation proposed in [3, §11.6]. The proof bounds the pulse height from below and controls the mass outside a fixed time window. It gives limits for the scaled period and trough, and rules out a family of weighted stability tests. Uniqueness of the oscillation remains open.

= 1. Equations and statement
Use the coordinates of [3, (1.2)–(1.6)]. For normalized rates $b,c>0$, the system in time $t$ is
$ dot(X)=X(1-Y), quad dot(Y)=b(Z-Y), quad dot(Z)=c(X-Z). $
Write $mu=b/c$, $rho=1/(b+c)$, $lambda=1/c=rho(1+mu)$ and $k=mu lambda$. In time $tau=c t$ set $x=k X$, $y=k Z$, $p=lambda(1-Y)$, $U=log X$. A prime denotes differentiation in $tau$. Thus
$ x'=p x, quad p'=mu(lambda-p)-y, quad y'=x-y, quad U'=p. $ <ode>
The regime $rho>1$ has positive cycles [1,2]. Only nonconstant ones are considered. Let $T$ denote their least period in $tau$ and center each cycle at its $x$ maximum.

#panel[
*Theorem.* Let $mu_j -> 0^+$ and $rho_j -> R in (1,infinity)$. For any choice of cycles, a subsequence converges locally in $C^1$ to an entire solution of
$ x'=p x, quad p'=-y, quad y'=x-y $
with $x,y>0$ and limits $(0,q,0)$ and $(0,-d,0)$ at the two ends of time, where $0<q<R$ and $d>0$. For some $S>0$,
$ mu_j T_j -> S, quad R S=q+d=(R+d)(1-e^(-S)). $
Moreover $mu_j min U_j -> R log(1+d/R)-d$ and $max U_j=log(1/mu_j)+O(1)$.
]
All convergence statements refer to the extracted subsequence. The limiting equations, matching rule and predicted scalings are due to [3]. The proposed contribution is the passage from arbitrary cycles to a matched subsequential limit. We do not assume that the limiting return equation has only one solution.
#pagebreak()
= 2. Why the pulse cannot disappear
Throughout the proof omit sequence indices. All bounds apply for sufficiently small $mu$ along the sequence. Write $Lambda$ for a common upper bound on $lambda$, and $chevron.l f chevron.r$ for the period mean.

*One crest per period.* For the deviations $(X-1,Z-1,Y-1)$ the successive links have signs $+,+,-$, the negative link returning to the first coordinate. Count the entries whose signs disagree with their signed predecessors, away from zeros. At a single zero the entry crosses toward its signed predecessor, so the count cannot increase. At a double zero, starting from the nonzero entry and absorbing the next two link signs, the next two entries have relative signs $(−,+)$ before and $(+,+)$ after. Indeed the first vanishes simply and the second quadratically. The count drops by two. Triple zeros are excluded by uniqueness. Analyticity and coupling make the zeros isolated.

Periodicity excludes drops. All three coordinates have mean one, by integration, so all cross. Three mismatches cannot survive a crossing. Following the single mismatch gives the order $X arrow.t, Z arrow.t, Y arrow.t, X arrow.b, Z arrow.b, Y arrow.b$ at level one. The same double-zero exclusion applies to differences with any time translate by a nonzero phase modulo the period, because the signed links persist. Thus the projection onto $(X,Z)$ is a simple closed curve. It crosses the ray $X=1,Z<1$ only towards increasing $X$, hence just once by the Jordan curve theorem. This is the cyclic feedback argument used in [4,5].

*Uniform bounds.* Since $p<lambda$, we have $x(tau-u)>=x(tau)e^(-lambda u)$ for $u>=0$. Applying the convolution formulas for bounded entire solutions of the two linear filters first to $y$ and then to $lambda-p$ gives
$ y>=x/(1+lambda), quad lambda-p>=x/((1+lambda)(mu+lambda)). $
At the crest $p=0$. Consequently $x,y<=M$ for a fixed $M>=1$. While $p< -1$ after a crossing of $-1$, the integral of $x$ is at most $M$ by exponential decay. The integral of $y$ is at most $2M$, so $p>=-1-2M$. Fix $C>=1$ bounding $abs(p)$.

*An excursion.* Elimination gives $p''+(1+mu)p'+mu p+x-k=0$. Multiplication by $p,p',p^2$ and integration by parts yield the identities of [3, Lemma 11.1] in these units:
$ chevron.l (p')^2 chevron.r=mu chevron.l p^2 chevron.r, quad chevron.l x p^2 chevron.r=mu(1+mu)chevron.l p^2 chevron.r, $
$ (lambda-1-mu)chevron.l p^2 chevron.r=chevron.l p^3 chevron.r - 2/mu chevron.l p(p')^2 chevron.r. $
The second formula uses $x'=p x$ and the third follows by replacing $chevron.l x p^2 chevron.r$ in the last integration. Hence $3 max abs(p)>=lambda-1-mu$. Choose $a>0$ so that $max abs(p)>=a$ uniformly. As $p'<=mu(Lambda+C)$, a positive excursion persists backwards or a negative one forwards with $abs(p)>=a/2$ for time $a/(2mu(Lambda+C))$. Thus $T>=A/mu$ and $max U-min U>=B/mu$ for constants $A,B>0$. The excursion cannot span a period because $p$ has zero mean.
#pagebreak()
= 3. A lower crest bound and tight tails
*From the trough to the crest.* Since $max U<=log(M/k)$, the log distance from the minimum up to $x=k/2$ is at least $B/(2mu)$ eventually. Starting at the minimum, $p=0$ and $y<=k$ because $p'>=0$. On this rising segment $y<=k(1+e^(-tau))/2$. After time 2 we have $y<=3k/4$, hence $p'>=mu(lambda/4-p)$. The segment lasts at least $B/(2C mu)$, so comparison gives $p>=delta$ at its end for some fixed $delta>0$.

Until $p$ falls to $delta/2$, we have $x'>=delta x/2$. If this fall occurred before $x$ reached a fixed $m>0$, then
$ delta/2 <= integral y dif tau <= k+integral x dif tau <= k+2m/delta. $
Here the integrals start at the rising crossing of $k/2$. Choose $m<delta^2/8$ and take $k<delta/4$. The contradiction gives $x(0)>=m$ at every crest.

*Local compactness.* The bounded solutions and their derivatives admit a locally convergent subsequence by compactness and diagonal extraction. The equations give convergence in $C^1$ on compact intervals. Denote the limit by $(x_ast,p_ast,y_ast)$. It solves the pulse equations on the entire line. The crest bound implies $x_ast>0$ everywhere and the past convolution gives $y_ast>0$. Thus $p_ast$ strictly decreases through zero, with limits $q>0$ and $-d<0$. This gives exponential decay of $x_ast$ on both tails and $y_ast -> 0$ at both ends. Integration gives
$ integral_RR x_ast dif tau = integral_RR y_ast dif tau = q+d. $

*Uniform control away from the crest.* Choose $eta>0$ so that eventually $p(-1)>2 eta$ and $p(1)< -2 eta$. Since $p'<=mu(Lambda+C)$, choose $0<ell<A/4$ small enough to have $p>=eta$ on $[-ell/mu,-1]$ and $p<=-eta$ on $[1,ell/mu]$. Thus on these intervals
$ x(tau)<=M exp(-eta(abs(tau)-1)). $
Between $ell/mu$ and $T-ell/mu$ the only possible interior extremum is a minimum. The bound there is $E=M exp(-eta(ell/mu-1))$. The mean of $x$ is $k$, so
$ k T=integral_0^T x dif tau <= 2M(1+1/eta)+T E. $
Since $E=o(mu)$, this first proves $T=O(1/mu)$ and then $T E -> 0$. The integral over $[-T/2,T/2]$ therefore converges to $q+d$. This order of estimates avoids assuming the period scaling.
#pagebreak()
= 4. Matching the two time scales
Since $k=mu lambda$, we have $mu T -> S=(q+d)/R>0$. Also $integral_0^T y dif tau=k T$. Local convergence, positivity and equality of the limiting and total masses imply
$ lim_(L -> infinity) limsup_(j -> infinity) integral_L^(T_j-L) y_j dif tau = 0. $
Indeed the two removed end intervals have total mass tending to the pulse integral over $[-L,L]$ by periodicity.

*Slow recovery.* For $L<=tau<=T-L$, variation of constants gives
$ p(tau)=lambda+(p(L)-lambda)e^(-mu(tau-L))
  - integral_L^tau e^(-mu(tau-z)) y(z) dif z. $
At $tau=T-L$ the left side tends to $p_ast(-L)$. First let the sequence index tend to infinity, bounding the integral by the tail mass. Then send $L$ to infinity. This gives
$ q=R-(R+d)e^(-S). $
In particular $q<R$. The same estimate shows that $p(s/mu)$ tends to $R-(R+d)e^(-s)$ locally uniformly on $0<s<S$. Combining the two expressions for $S$ proves the matching rule.

*The trough.* On the fixed interval $0<=z<=1$, integrate the bounded functions $p(T z)$. Dominated convergence gives convergence in $L^1$, hence uniform convergence of their primitives. Since $mu U(0) -> 0$ by the two crest bounds,
$ mu U(T z) -> R S z-(R+d)(1-e^(-S z)) $
uniformly. The derivative of the limit changes sign once because its endpoint slopes are $-S d$ and $S q$. Its minimum occurs at $S z=log(1+d/R)$, giving the stated trough limit. Finally $x(0)$ stays between $m$ and $M$, which gives the crest asymptotic. #h(1fr) $square$

*Interpretation as a fixed point.* For a given incoming $q$, the limiting pulse is unique up to translation if it exists. To see this, write its coordinates as $x,p,y$. Backward exponential decay of $x$ and the past filter imply the same decay for $y$ and $q-p$. Hence $x(tau)e^(-q tau)$ has a finite positive limit $A$ as $tau -> -infinity$. Match $A$ by translating two candidate pulses. Both obey
$ x(tau)=A exp(q tau - integral_(-infinity)^tau (tau-z)y(z) dif z). $
On $tau<=t_0$ let $D=sup e^(-q tau) abs(Delta x(tau))$. The linear filter bounds $abs(Delta y(tau))<=D e^(q tau)/(1+q)$. The exponential formula gives $D<=A e^(q t_0)D/((1+q)q^2)$. Take $t_0$ sufficiently negative, then use ODE uniqueness. Thus the outgoing magnitude $d=G(q)$ is unambiguous on the attained domain. Since $R S=(R+d)(1-e^(-S))$ has only one positive root by strict concavity of its right side, $q=R S-d$ is precisely the fixed point condition of [3, (11.51)].
#pagebreak()
= 5. A consequence for stability tests
Use $u=log X$ and the original time $t$ in this section. Write $s=b+c$, $P=b c$, $a=s^2+P$ and let $g>0$ be a twice continuously differentiable periodic weight. Consider the following proposed lower bound, where the minimum is taken separately at each time:
$ H=2s-3 dot(g)/(2g), quad L=a+(dot.double(g)-2s dot(g)-a)/g, $
$ J(g)=chevron.l g [P(s-X)+ min_(z>=-b)(z^3+H z^2+L z)] chevron.r. $

*Why its sign matters.* In $(u,Y,Z)$ the sign-adjusted linear adjoint has equations
$ dot(A)=c X V, quad dot(B)=A+b B, quad dot(V)=b B+c V. $
The monodromy is strictly positive by the positive cyclic links. For its Perron solution $r=dot(V)/V>c$ is periodic. With $T_0$ the period in $t$, the original variational multipliers are $1$, $exp(-chevron.l r chevron.r T_0)$ and $exp((chevron.l r chevron.r-s)T_0)$ by inverse transposition and constant divergence. This uses the adjoint framework of [3, §2].

Elimination gives $dot.double(r)+(3r-s) dot(r)+r(r-b)(r-c)=P X$. Substitute $z=r-s$, multiply by $g$ and integrate by parts. The result is $a(s-chevron.l r chevron.r)=chevron.l g[P(s-X)+z^3+H z^2+L z] chevron.r$. Thus $J(g)>0$ implies transverse attraction. Testing the endpoint $z=-b$ instead gives the necessary condition
$ J(g)<=a b-P chevron.l g X chevron.r. $

*Concentration.* Along any subsequence in the theorem, normalized mass $X d tau/T$ equals $x d tau/(k T)$. Every fixed interval around the crest captures a positive limiting fraction. On that interval $u=log(1/mu)+O(1)$ uniformly. Hence if $g$ tends uniformly to infinity there, $chevron.l g X chevron.r -> infinity$. Since $a/c$ stays bounded, $J(g)<0$ eventually. This applies to the quadratic weight
$ g=K(1-alpha u+(alpha u)^2/2) $
whenever $K$ and $alpha$ have positive lower bounds. For example, fix $c=1/2$ and let $b$ tend to zero. The choice $K=1$, $alpha=1$ fails, as does any rate-dependent choice with these positive lower bounds. The conclusion holds along the full sequence by contradiction and subsequence extraction.

#panel[*Scope.* This rules out a global positivity proof with that quadratic weight. It neither gives an unstable orbit nor rules out a different weight. The concentration proof needs no exponentially small numerical cutoff.]
#pagebreak()
= 6. A check against an exact pulse
The pulse of [3, (11.49)] has $q=1$, $d=2$. With $z=exp(tau)$ it is
$ x=6z/(1+z)^3, quad p=-2+3/(1+z), quad y=3z/(1+z)^2. $
The crest occurs at $z=1/2$. Matching requires $log((R+2)/(R-1))=3/R$. There is exactly one finite root above one. The difference of the two sides decreases on $(1,2)$ and increases on $(2,infinity)$ to zero, by differentiation. This yields $R approx 1.3959164234$.

We held $rho=R$ and solved the two-coordinate shooting problem from one downward crossing of $p=0$ to the next. Each solve started near the known pulse crest. The two solvers were explicit DOP853 and implicit Radau. The table reports DOP853 values rounded to six places.

#table(columns:(1fr,1fr,1fr,1fr,1.35fr),align:right,stroke:none,inset:6pt,fill:(_,j)=>if j==0 or j==5 {rgb("#e5f1ee")},
  [$mu$],[$x(0)$],[$y(0)$],[$mu T$],[$mu min U$],
  [0.003],[0.908102],[0.679560],[2.175886],[−0.757345],
  [0.001],[0.895280],[0.670960],[2.158070],[−0.757358],
  [0.0003],[0.890805],[0.667954],[2.151812],[−0.758146],
  [0.0001],[0.889527],[0.667096],[2.150021],[−0.758605],
  [Predicted],[0.888889],[0.666667],[2.149126],[−0.758999])
The predictions are conditional on selecting this fixed point. The two integrations agreed to within $10^(-8)$ on each displayed observable. The shooting residuals were below $10^(-8)$. These are floating-point diagnostics. Neither solver certifies the existence of the computed orbits.

*Open questions.* Can the limiting return equation have multiple positive roots? Does its derivative control the weak multiplier of the full cycles? Our compactness argument does not answer either question. It also loses uniformity as $R$ tends to one.

#text(size:14pt,weight:"bold",fill:teal)[References and provenance]

#set text(size:10pt)
[1] H. L. Smith (2012). #link("https://arxiv.org/abs/1109.5204")[Global dynamics of the smallest chemical reaction system with Hopf bifurcation]. Journal of Mathematical Chemistry 50, 989–995.

[2] B. Boros and J. Hofbauer (2023). #link("https://arxiv.org/abs/2202.11034")[Some minimal bimolecular mass-action systems with limit cycles]. Theorem 13.

[3] Anonymous (2026). #link("https://doi.org/10.5281/zenodo.23126164")[Convex attractor geometry, exact stability formulas and large-gain uniqueness for the Wilhelm–Heinrich oscillator]. Unrefereed candidate v3.1, §§2, 4, 11.1, 11.6, 14.3.

[4] J. Mallet-Paret and H. L. Smith (1990). #link("https://doi.org/10.1007/BF01054041")[The Poincaré–Bendixson theorem for monotone cyclic feedback systems].

[5] Left to Solve Biology, #link("https://github.com/lefttosolve-bio/left-to-solve-biology/pull/126")[PR 126], leandromusser, section 2 of the submitted README.

#text(fill:teal)[AI-assisted draft prepared with OpenAI Codex. No independent referee report or formal verification.]
