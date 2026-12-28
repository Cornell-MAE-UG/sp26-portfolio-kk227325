---
layout: project
title: Spherical Gyropendulum
order: 4
description: Dynamics Analysis of a Spherical Gyropendulum System for MAE 2030
technologies: [MATLAB, Simulink, LaTeX, Markdown]
thumbnail: /assets/images/2026-spherical-gyropendulum/gyropendulum_thumbnail.png
mathjax: true
---

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-spherical-gyropendulum/gyropendulum_problem.png" alt="spherical gyropendulum problem" width="300" />
    <figcaption align="center"><b>Figure 1: Spherical Gyropendulum</b></figcaption>
  </p>
</figure>

In this project, I derive the equations of motion of a spherical gyropendulum model both by hand and by the syms toolbox on MATLAB. Then, I numerically integrate the equations of motion to solve for the values of the pendulum coordinates and reaction forces over time. Lastly, I plot the results and simulate the pendulum motion through MATLAB and Simulink animations.

We will model the system and define the reference frames and coordinates as shown in Figure 2. I modeled the rigid body as a pendulum rod of length $l$ with a thin disc of mass $m$ and radius $R$ at the end and ball joint on the other end. The disc has constant mass density. I chose to use a Body 3-2-3 rotation with coordinates 
$$(\theta, \phi, \psi)_{\mathcal{B}}^{\mathcal{I}}$$
and define inertial reference frame 
$$\mathcal{I}\triangleq(O, \hat{e}_1, \hat{e}_2, \hat{e}_3)$$
, cylindrical rotating frame 
$$\mathcal{C}\triangleq(O, \hat{e}_r, \hat{e}_\theta, \hat{e}_3)$$
, spherical rotating frame 
$$\mathcal{S}\triangleq(O, \hat{e}_\phi, \hat{e}_\theta, \hat{e}_\rho)$$
, and body-fixed frame 
$$\mathcal{B}\triangleq(G, \hat{b}_1, \hat{b}_2, \hat{e}_\rho)$$
.


<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-spherical-gyropendulum/gyropendulum_rotation.png" alt="spherical gyropendulum rotation" width="600" />
    <figcaption align="center"><b>Figure 2: Spherical Gyropendulum Rotation Schematic</b></figcaption>
  </p>
</figure>

First, we will derive the following angular velocity vectors and direction cosine matrices in terms of our coordinates and reference frames, as they will come in handy later.

$${}^\mathcal{I}\omega^\mathcal{C} = \dot{\theta}\hat{e}_3$$

$${}^\mathcal{C}\omega^\mathcal{S} = \dot{\phi}\hat{e}_\theta$$

$${}^\mathcal{S}\omega^\mathcal{B} = \dot{\psi}\hat{e}_\rho$$

$${}^\mathcal{I}\omega^\mathcal{S} = {}^\mathcal{I}\omega^\mathcal{C} + {}^\mathcal{C}\omega^\mathcal{S} = \dot{\theta}\hat{e}_3 + \dot{\phi}\hat{e}_\theta$$

$${}^\mathcal{I}\omega^\mathcal{B} = {}^\mathcal{I}\omega^\mathcal{S} + {}^\mathcal{S}\omega^\mathcal{B} = \dot{\theta}\hat{e}_3 + \dot{\phi}\hat{e}_\theta + \dot{\psi}\hat{e}_\rho$$

$$[{}^\mathcal{I}\omega^\mathcal{B}]_\mathcal{S} = \dot{\theta}(\cos(\phi)\hat{e}_\rho-\sin(\phi)\hat{e}_\phi) + \dot{\phi}\hat{e}_\theta + \dot{\psi}\hat{e}_\rho = \begin{bmatrix}
-\dot\theta\sin(\phi) \\
\dot\phi \\
\dot\theta\cos(\phi)+\dot\psi
\end{bmatrix}_\mathcal{S}$$

$${}^IC^C=
\begin{bmatrix}
\cos(\theta) & -\sin(\theta) & 0 \\
\sin(\theta) & \cos(\theta) & 0 \\
0 & 0 & 1
\end{bmatrix}$$

$${}^CC^S=
\begin{bmatrix}
\cos(\phi) & 0 & \sin(\phi) \\
0 & 1 & 0 \\
-\sin(\phi) & 0 & \cos(\phi)
\end{bmatrix}$$

$${}^IC^S={}^IC^C\,{}^CC^S=
\begin{bmatrix}
\cos(\theta)\cos(\phi) & -\sin(\theta) & \cos(\theta)\sin(\phi) \\
\sin(\theta)\cos(\phi) & \cos(\theta) & \sin(\theta)\sin(\phi) \\
-\sin(\phi) & 0 & \cos(\phi)
\end{bmatrix}$$

***

Next, we will write the kinematics of the system.

$$\mathbf{r}_{G/O}=l\hat{e}_\rho$$

Differentiating and using the transport equation, we can write:

$${}^\mathcal{I}\mathbf{v}_{G/O} = {}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t} \big(l\hat{e}_\rho\big) = {}^\mathcal{B}\frac{\mathrm{d}}{\mathrm{d}t} \big(l\hat{e}_\rho\big) + {}^\mathcal{I}\omega^\mathcal{B}\times l\hat{e}_\rho$$

$$=(\dot{\theta}\hat{e}_3 + \dot{\phi}\hat{e}_\theta + \dot{\psi}\hat{e}_\rho)\times l\hat{e}_\rho = l\dot{\theta}\sin(\phi)\hat{e}_\theta + l\dot{\phi}\hat{e}_\phi$$

Similarly,

$${}^\mathcal{I}\mathbf{a}_{G/O} = {}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t} \big(l\dot{\theta}\sin(\phi)\hat{e}_\theta + l\dot{\phi}\hat{e}_\phi)$$

$$ = {}^\mathcal{S}\frac{\mathrm{d}}{\mathrm{d}t} \big(l\dot{\theta}\sin(\phi)\hat{e}_\theta + l\dot{\phi}\hat{e}_\phi\big) + {}^\mathcal{I}\omega^\mathcal{S}\times (l\dot{\theta}\sin(\phi)\hat{e}_\theta + l\dot{\phi}\hat{e}_\phi)$$

$$ = (l\ddot\theta\sin(\phi) + l\dot\theta\cos(\phi)\dot\phi)\hat{e}_\theta+l\ddot\phi\hat{e}_\phi + (\dot{\theta}\hat{e}_3 + \dot{\phi}\hat{e}_\theta)\times (l\dot{\theta}\sin(\phi)\hat{e}_\theta + l\dot{\phi}\hat{e}_\phi)$$

$$ = (l\ddot\theta\sin(\phi) + 2l\dot\theta\dot\phi\cos(\phi))\hat{e}_\theta+l\ddot\phi\hat{e}_\phi-l\dot{\theta}^2\sin(\phi)\hat{e}_r-l\dot{\phi}^2\hat{e}_\rho$$

***

We will use eventually Euler's 2nd Law to derive the equations of motion to system. To eliminate the unknown reaction forces at the joint from our 2nd Law analysis, we will conduct this analysis about the joint. So, we will need to find ${}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t}\mathbf{h}_{O}$ in terms of our coordinates $\theta$, $\phi$, and $\psi$ and their derivatives.

To do this, we  will first calculate the moment of inertia tensor for the spinning disc.

$$[\mathbb{I}_G]_\mathcal{S} = \int{\bigg(||\mathbf{r}_{dm/G}||^2}
\begin{bmatrix}
1 & 0 & 0 \\
0 & 1 & 0 \\
0 & 0 & 1
\end{bmatrix}
_\mathcal{S}-[\mathbf{r}_{dm/G}]_\mathcal{S}[\mathbf{r}_{dm/G}]^T_\mathcal{S}\bigg)\mathrm{d}m$$

We can write 
$$\mathbf{r}_{dm/G} = 
\begin{bmatrix}
r\cos\theta' \\
r\sin\theta' \\
0
\end{bmatrix} (0 < r < R, 0 < \theta' < 2\pi)$$

and $\rho=\frac{m}{\pi R^2}$, using our model of constant mass density.

Substituting, we have:

$$[\mathbb{I}_G]_\mathcal{S} = \int\bigg({r^2}
\begin{bmatrix}
1 & 0 & 0 \\
0 & 1 & 0 \\
0 & 0 & 1
\end{bmatrix}_\mathcal{S}
-\begin{bmatrix}
r\cos\theta' \\
r\sin\theta' \\
0
\end{bmatrix}_\mathcal{S}
\begin{bmatrix}
r\cos\theta' & r\sin\theta' & 0
\end{bmatrix}_\mathcal{S}
\bigg)\rho\mathrm{d}A$$

$$=\rho\int_0^{2\pi}\int_0^R
\bigg(\begin{bmatrix}
r^2 & 0 & 0 \\
0 & r^2 & 0 \\
0 & 0 & r^2
\end{bmatrix}_\mathcal{S}
-\begin{bmatrix}
r^2\cos^2\theta' & r^2\sin\theta'cos\theta' & 0\\
r^2\sin\theta'\cos\theta' & r^2\sin^2\theta' & 0\\
0 & 0 & 0
\end{bmatrix}_\mathcal{S}
\bigg)r\mathrm{d}r\mathrm{d}\theta'$$

$$=\frac{m}{\pi R^2}\int_0^{2\pi}\int_0^R
r^3\begin{bmatrix}
1-\cos^2\theta' & -\sin\theta'cos\theta' & 0\\
-\sin\theta'cos\theta' & 1-\sin^2\theta' & 0\\
0 & 0 & 1
\end{bmatrix}_\mathcal{S}
\mathrm{d}r\mathrm{d}\theta'$$

$$=\frac{m}{\pi R^2}\int_0^{2\pi}
\frac{1}{4}R^4\begin{bmatrix}
1-\cos^2\theta' & -\sin\theta'cos\theta' & 0\\
-\sin\theta'cos\theta' & 1-\sin^2\theta' & 0\\
0 & 0 & 1
\end{bmatrix}_\mathcal{S}
\mathrm{d}\theta'$$

$$=\frac{mR^2}{4\pi}\int_0^{2\pi}
\begin{bmatrix}
1-\cos^2\theta' & -\sin\theta'\cos\theta' & 0\\
-\sin\theta'\cos\theta' & 1-\sin^2\theta' & 0\\
0 & 0 & 1
\end{bmatrix}_\mathcal{S}
\mathrm{d}\theta'$$

$$=\frac{mR^2}{4\pi}
\begin{bmatrix}
\pi & 0 & 0\\
0 & \pi & 0\\
0 & 0 & 2\pi
\end{bmatrix}_\mathcal{S}

=\frac{mR^2}{4}
\begin{bmatrix}
1 & 0 & 0\\
0 & 1 & 0\\
0 & 0 & 2
\end{bmatrix}_\mathcal{S}$$

We know that ${}^\mathcal{I}\mathbf{h}_{G} = \mathbb{I}_G {}^\mathcal{I}\omega^\mathcal{B}$, so

$$[{}^\mathcal{I}\mathbf{h}_{G}]_\mathcal{S}=\frac{mR^2}{4}
\begin{bmatrix}
1 & 0 & 0\\
0 & 1 & 0\\
0 & 0 & 2
\end{bmatrix}_\mathcal{S}
\begin{bmatrix}
-\dot\theta\sin(\phi) \\
\dot\phi \\
\dot\theta\cos(\phi)+\dot\psi
\end{bmatrix}_\mathcal{S}=\frac{mR^2}{4}(
-\dot\theta\sin(\phi)\hat{e}_\phi +
\dot\phi\hat{e}_\theta +
2(\dot\theta\cos(\phi)+\dot\psi)\hat{e}_\rho
)$$

Next, we we will find 
$${}^\mathcal{I}\mathbf{h}_{G/O}$$ using its definition, 
$${}^\mathcal{I}\mathbf{h}_{G/O} \triangleq m_G\mathbf{r}_{G/O}\times{}^I\mathbf{v}_{G/O}$$.

$${}^\mathcal{I}\mathbf{h}_{G/O} = ml\hat{e}_\rho\times (l\dot{\theta}\sin(\phi)\hat{e}_\theta + l\dot{\phi}\hat{e}_\phi)$$

$$=-ml^2\dot{\theta}\sin(\phi)\hat{e}_\phi+ml^2\dot{\phi}\hat{e}_\theta$$

Putting these results together, we get

$${}^\mathcal{I}\mathbf{h}_{O} = {}^\mathcal{I}\mathbf{h}_{G} + {}^\mathcal{I}\mathbf{h}_{G/O}$$

$$=\frac{mR^2}{4} \big[-\dot\theta\sin(\phi)\hat{e}_\phi + \dot\phi\hat{e}_\theta + 2(\dot\theta\cos(\phi) + \dot\psi)\hat{e}_\rho\big] - ml^2\dot{\theta}\sin(\phi)\hat{e}_\phi + ml^2\dot{\phi}\hat{e}_\theta$$

Differentiating, we find

$${}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t}{}^\mathcal{I}\mathbf{h}_{O} = {}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t} \bigg(\frac{mR^2}{4}\big[-\dot\theta\sin(\phi)\hat{e}_\phi + \dot\phi\hat{e}_\theta + 2(\dot\theta\cos(\phi) + \dot\psi)\hat{e}_\rho\big] - ml^2\dot{\theta}\sin(\phi)\hat{e}_\phi + ml^2\dot{\phi}\hat{e}_\theta\bigg)$$

$$=-\frac{mR^2}{4}\ddot\theta\sin(\phi)\hat{e}_\phi-\frac{mR^2}{4}\dot\theta\cos(\phi)\dot\phi\hat{e}_\phi-\frac{mR^2}{4}\dot\theta\sin(\phi)(\dot\theta\cos(\phi)\hat{e}_\theta-\dot\phi\hat{e}_\rho)$$

$$+\frac{mR^2}{4}\ddot\phi\hat{e}_\theta-\frac{mR^2}{4}\dot\phi\dot\theta\hat{e}_r+\frac{mR^2}{2}(\ddot\theta\cos(\phi)-\dot\theta\sin(\phi)\dot\phi+\ddot{\psi})\hat{e}_\rho+\frac{mR^2}{2}(\dot\theta\cos(\phi)+\dot{\psi})
(\dot\theta\sin(\phi)\hat{e}_\theta+\dot\phi\hat{e}_\phi)$$

$$-ml^2\ddot\theta\sin(\phi)\hat{e}_\phi-ml^2\dot\theta\cos(\phi)\dot\phi\hat{e}_\phi-ml^2\dot\theta\sin(\phi)(\dot\theta\cos(\phi)\hat{e}_\theta-\dot\phi\hat{e}_\rho)+ml^2\ddot\phi\hat{e}_\theta-ml^2\dot\phi\dot\theta\hat{e}_r$$

where we used the transport equation as follows:

$${}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t}\hat{e}_\rho=(\dot{\theta}\hat{e}_3 + \dot{\phi}\hat{e}_\theta)\times\hat{e}_\rho=\dot\theta\sin(\phi)\hat{e}_\theta+\dot\phi\hat{e}_\phi$$, 
$${}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t}\hat{e}_\phi=(\dot{\theta}\hat{e}_3 + \dot{\phi}\hat{e}_\theta)\times\hat{e}_\phi=\dot\theta\cos(\phi)\hat{e}_\theta-\dot\phi\hat{e}_\rho$$, and
$${}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t}\hat{e}_\theta=\dot{\theta}\hat{e}_3\times\hat{e}_\theta=-\dot\theta\hat{e}_r$$.

***

Now we are ready to apply Euler's 2nd Law about point O. Figure 3 shows the free body diagram of the system.

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-spherical-gyropendulum/gyropendulum_FBD.png" alt="spherical gyropendulum FBD" width="400" />
    <figcaption align="center"><b>Figure 3: Spherical Gyropendulum Free Body Diagram</b></figcaption>
  </p>
</figure>

The only force that causes a net moment about O is gravity on the disc, so we have

$$\mathbf{M}_O=\mathbf{r}_{G/O}\times\mathbf{F}_{G}^\mathrm{(ext)}=l\hat{e}_\rho\times(-mg\hat{e}_3) = lmg\sin(\phi)\hat{e}_\theta$$

Applying Euler's 2nd law, we have

$${}^\mathcal{I}\frac{\mathrm{d}}{\mathrm{d}t}{}^\mathcal{I}\mathbf{h}_{O} = \mathbf{M}_O$$

$$-\frac{mR^2}{4}\ddot\theta\sin(\phi)\hat{e}_\phi-\frac{mR^2}{4}\dot\theta\cos(\phi)\dot\phi\hat{e}_\phi-\frac{mR^2}{4}\dot\theta\sin(\phi)(\dot\theta\cos(\phi)\hat{e}_\theta-\dot\phi\hat{e}_\rho)+\frac{mR^2}{4}\ddot\phi\hat{e}_\theta$$

$$-\frac{mR^2}{4}\dot\phi\dot\theta\hat{e}_r+\frac{mR^2}{2}(\ddot\theta\cos(\phi)-\dot\theta\sin(\phi)\dot\phi+\ddot{\psi})\hat{e}_\rho+\frac{mR^2}{2}(\dot\theta\cos(\phi)+\dot{\psi})
(\dot\theta\sin(\phi)\hat{e}_\theta+\dot\phi\hat{e}_\phi)-ml^2\ddot\theta\sin(\phi)\hat{e}_\phi$$

$$-ml^2\dot\theta\cos(\phi)\dot\phi\hat{e}_\phi-ml^2\dot\theta\sin(\phi)(\dot\theta\cos(\phi)\hat{e}_\theta-\dot\phi\hat{e}_\rho)+ml^2\ddot\phi\hat{e}_\theta-ml^2\dot\phi\dot\theta\hat{e}_r = lmg\sin(\phi)\hat{e}_\theta\,\,\,\,\,(\star1)$$

If we dot this equation $(\star1)$ with $\hat{e}_\phi$, we find

$$-\frac{mR^2}{4}\ddot\theta\sin(\phi)-\frac{mR^2}{4}\dot\theta\cos(\phi)\dot\phi-\frac{mR^2}{4}\dot\phi\dot\theta\cos(\phi)+\frac{mR^2}{2}(\dot\theta\cos(\phi)+\dot{\psi})\dot\phi-ml^2\ddot\theta\sin(\phi)-ml^2\dot\phi\dot\theta\cos(\phi)-ml^2\dot\phi\dot\theta\cos(\phi)=0$$

$$\Rightarrow\boxed{\ddot\theta=\frac{2R^2\dot\phi\dot\psi-8l^2\dot\theta\dot\phi\cos(\phi)}{R^2\sin(\phi)+4l^2\sin(\phi)}}$$

Dotting $(\star1)$ with $\hat{e}_\theta$ gives

$$-\frac{mR^2}{4}\dot\theta^2\sin(\phi)\cos(\phi)+\frac{mR^2}{4}\ddot\phi+\frac{mR^2}{2}(\dot\theta\cos(\phi)+\dot{\psi})\dot\theta\sin(\phi)-ml^2\dot\theta^2\sin(\phi)\cos(\phi)+ml^2\ddot\phi=lmg\sin(\phi)$$

$$\Rightarrow\ddot\phi=\frac{R^2\dot\theta^2\sin(\phi)\cos(\phi)-2R^2(\dot\theta\cos(\phi)+\dot{\psi})\dot\theta\sin(\phi)+4l^2\dot\theta^2\sin(\phi)\cos(\phi)+4gl\sin(\phi)}{R^2+4l^2}$$

$$\Rightarrow\boxed{\ddot\phi=\frac{4l^2\dot\theta^2\sin(\phi)\cos(\phi)-R^2\dot\theta^2\sin(\phi)\cos(\phi)+4gl\sin(\phi)-2R^2\sin(\phi)\dot{\psi}\dot\theta}{R^2+4l^2}}$$

Lastly, taking the dot product of  $(\star1)$ with $\hat{e}_\rho$, we get

$$\frac{mR^2}{4}\dot\theta\dot\phi\sin(\phi)-\frac{mR^2}{4}\dot\theta\dot\phi\sin(\phi)+\frac{mR^2}{2}(\ddot\theta\cos(\phi)-\dot\theta\dot\phi\sin(\phi)+\ddot{\psi})+ml^2\dot\theta\dot\phi\sin(\phi)-ml^2\dot\theta\dot\phi\sin(\phi)=0$$

$$\Rightarrow\boxed{\ddot\psi=\dot\theta\dot\phi\sin(\phi)-\frac{2R^2\dot\phi\dot\psi-8l^2\dot\theta\dot\phi\cos(\phi)}{R^2\sin(\phi)+4l^2\sin(\phi)}\cos(\phi)}$$

***

To check our work, we can solve for these equations of motion using the syms symbolic toolbox in MATLAB. Note that since MATLAB does not know to use the transport equation when differentiating vectors across reference frame, all of the vector differentiation steps were done in the I-frame, which required multiplying vectors by their appropriate direction cosine rotation matrices to switch back and forth between frames (which would be quite messy to perform by hand, but MATLAB takes care of this for us!).

MATLAB gives us the output:
```text
thddv_sol =
 
(2*(diff(psi(t), t)*R^2 - 4*cos(phi(t))*diff(th(t), t)*l^2)*diff(phi(t), t))/(sin(phi(t))*(R^2 + 4*l^2))

phiddv_sol =
 
(2*l^2*sin(2*phi(t))*diff(th(t), t)^2 + 4*g*l*sin(phi(t)) - (R^2*sin(2*phi(t))*diff(th(t), t)^2)/2 - 2*R^2*sin(phi(t))*diff(psi(t), t)*diff(th(t), t))/(R^2 + 4*l^2)

psiddv_sol =
 
(diff(phi(t), t)*(R^2*diff(th(t), t) + 4*l^2*diff(th(t), t) - 2*R^2*cos(phi(t))*diff(psi(t), t) - R^2*cos(phi(t))^2*diff(th(t), t) + 4*l^2*cos(phi(t))^2*diff(th(t), t)))/(sin(phi(t))*(R^2 + 4*l^2))
```
We can see that these results are consistent.

***

Now that we have the equations of motion, we are ready to numerically integrate to find the values of $\theta$, $\phi$, and $\psi$ over time. Table 1 summarizes the constants and initial conditions we will use.

**Table 1: Constants and Initial Conditions**

| Quantity | Value |
| :---: | :---: |
| m (kg) | 2.5 |
| R (m) | 0.20 |
| l (m) | 0.60 |
| g (m/s^2) | 9.81 |
| $\theta_0$ (rad) | 0 |
| $\dot\theta_0$ (rad/s) | 1.5 |
| $\phi_0$ (rad) | 0.6 |
| $\dot\phi_0$ (rad/s) | -1 |
| $\psi_0$ (rad) | 0 |
| $\dot\psi_0$ (rad/s) | 50 |
{: style="width: 70%; margin: 20px auto;"}

Integrating and plotting the three coordinates as a function of time gives Figure 4.

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-spherical-gyropendulum/gyropendulum_graph_1c.png" alt="coordinate graph 1" width="600" />
    <figcaption align="center"><b>Figure 4: Coordinates over time</b></figcaption>
  </p>
</figure>

***

We can also solve for the reaction forces at the joint using Euler's 1st Law.

From our free body diagram (Figure 3), we can write our net force as 

$$\mathbf{F} = -mg\hat{e}_3+F_x\hat{e}_1+F_y\hat{e}_2+F_z\hat{e}_3 = m{}^I\mathbf{a}_{G/O}$$

$$-mg\hat{e}_3+F_x\hat{e}_1+F_y\hat{e}_2+F_z\hat{e}_3 = m\big[(l\ddot\theta\sin(\phi) + 2l\dot\theta\dot\phi\cos(\phi))\hat{e}_\theta+l\ddot\phi\hat{e}_\phi-l\dot{\theta}^2\sin(\phi)\hat{e}_r-l\dot{\phi}^2\hat{e}_\rho\big]\,\,\,\,\,(\star2)$$

If we dot $(\star2)$ with $\hat{e}_1$, we get

$$\boxed{F_x=m[(l\ddot\theta\sin(\phi) + 2l\dot\theta\dot\phi\cos(\phi))(-\sin(\theta))+l\ddot\phi\cos(\theta)\cos(\phi)-l\dot\theta^2\sin(\phi)\cos(\theta)-l\dot\phi^2\cos(\theta)\sin(\phi)]}$$

Dotting $(\star2)$ with $\hat{e}_2$, we get

$$\boxed{F_y=m[(l\ddot\theta\sin(\phi) + 2l\dot\theta\dot\phi\cos(\phi))\cos(\theta)+l\ddot\phi\sin(\theta)\cos(\phi)-l\dot\theta^2\sin(\phi)\sin(\theta)-l\dot\phi^2\sin(\theta)\sin(\phi)]}$$

Lastly, taking the dot product of $(\star2)$ with $\hat{e}_3$, we get

$$\boxed{F_z=mg-ml\ddot\phi\sin(\phi)-ml\dot\phi^2\cos(\phi)}$$

Note that we use the direction cosine matrix we derived at the very beginning for ${}^IC^S$ to evaluate the dot product of inertial frame vectors and $\hat{e}_\rho$.

Substituting the solutions for $\ddot\theta$, $\ddot\phi$, and $\ddot\psi$ into these three expressions, we can evaluate the force magnitudes over time.

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-spherical-gyropendulum/gyropendulum_graph_1f.png" alt="force graph 1" width="600" />
    <figcaption align="center"><b>Figure 5: Reaction forces over time</b></figcaption>
  </p>
</figure>

***

Finally, we are at the fun part! I created an animation of the spherical gyropendulum motion using plot3.

<div style="display: flex; justify-content: center; margin: 20px 0;">
  <video width="70%" controls>
    <source src="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_m_anim_1.mp4' | relative_url }}" type="video/mp4">
    Your browser does not support the video tag. Please download the video: 
      <a href="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_m_anim_1.mp4' | relative_url }}">Download Video</a>
  </video>
</div>

Additionally, using the calculated reaction force magnitudes, I created a Simulink animation that displays the magnitudes of the x, y, and z components (red, green, and blue arrows, respectively) of the reaction force throughout the pendulum motion.

<div style="display: flex; justify-content: center; margin: 20px 0;">
  <video width="70%" controls>
    <source src="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_s_anim_1.mp4' | relative_url }}" type="video/mp4">
    Your browser does not support the video tag. Please download the video: 
      <a href="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_s_anim_1.mp4' | relative_url }}">Download Video</a>
  </video>
</div>

***

The above videos showed quite a bit of oscillation in the pendulum. Table 2 shows a new set of initial conditions that brings the system closer to equilibrium, exhibiting little nutation.

**Table 2: New Initial Conditions**

| Quantity | Value |
| :---: | :---: |
| $\theta_0$ (rad) | 0 |
| $\dot\theta_0$ (rad/s) | 1.5 |
| $\phi_0$ (rad) | 0.2 |
| $\dot\phi_0$ (rad/s) | 0 |
| $\psi_0$ (rad) | 0 |
| $\dot\psi_0$ (rad/s) | 200 |
{: style="width: 70%; margin: 20px auto;"}

Figures 6 and 7 below show the new graphs for the coordinates and reaction force component magnitudes over time, and the two videos below that show the plot3 and Simulink animations of the pendulum.

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-spherical-gyropendulum/gyropendulum_graph_2c.png" alt="coordinate graph 2" width="600" />
    <figcaption align="center"><b>Figure 6: Coordinates over time (precess)</b></figcaption>
  </p>
</figure>

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-spherical-gyropendulum/gyropendulum_graph_2f.png" alt="force graph 2" width="600" />
    <figcaption align="center"><b>Figure 7: Reaction forces over time (precess)</b></figcaption>
  </p>
</figure>

<div style="display: flex; justify-content: center; margin: 20px 0;">
  <video width="70%" controls>
    <source src="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_m_anim_2.mp4' | relative_url }}" type="video/mp4">
    Your browser does not support the video tag. Please download the video: 
      <a href="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_m_anim_2.mp4' | relative_url }}">Download Video</a>
  </video>
</div>

<div style="display: flex; justify-content: center; margin: 20px 0;">
  <video width="70%" controls>
    <source src="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_s_anim_2.mp4' | relative_url }}" type="video/mp4">
    Your browser does not support the video tag. Please download the video: 
      <a href="{{ '/assets/images/2026-spherical-gyropendulum/gyropendulum_s_anim_2.mp4' | relative_url }}">Download Video</a>
  </video>
</div>

As expected, since the disc is rotating much faster, the spherical gyropendulum primarily precesses and exhibits essentially no nutation.

The MATLAB script and Simulink file can be downloaded here:

[Download MATLAB script]({{ "_projects/2026-spherical-gyropendulum/MAE_2030_Portfolio.m" | relative_url }})

[Download Simulink file]({{ "_projects/2026-spherical-gyropendulum/MAE_2030_Portfolio_sim.slx" | relative_url }})