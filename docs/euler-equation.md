# Euler’s Formula

Euler’s formula relates the complex exponential to sine and cosine:

\[
e^{i\theta} = \cos\theta + i\sin\theta
\]

for real \(\theta\). The derivation below uses the Taylor series of \(e^x\), \(\cos\theta\), and \(\sin\theta\).

## Assumptions

- \(\theta\) is a real number (radians).
- The exponential, cosine, and sine series converge absolutely for every real argument, so they may be rearranged and grouped without changing the sum.
- The imaginary unit satisfies \(i^2 = -1\). Higher powers then cycle:

\[
i^0 = 1,\quad
i^1 = i,\quad
i^2 = -1,\quad
i^3 = -i,\quad
i^4 = 1,\quad
i^5 = i,\quad \ldots
\]

## 1. Power series for the exponential

The Taylor series of \(e^x\) about \(0\) is

\[
e^x = \sum_{n=0}^{\infty} \frac{x^n}{n!}
= 1 + x + \frac{x^2}{2!} + \frac{x^3}{3!} + \frac{x^4}{4!} + \frac{x^5}{5!} + \frac{x^6}{6!} + \frac{x^7}{7!} + \cdots
\]

This series converges for every complex \(x\).

## 2. Substitute \(x = i\theta\)

Replace \(x\) by \(i\theta\):

\[
e^{i\theta}
= \sum_{n=0}^{\infty} \frac{(i\theta)^n}{n!}
= 1 + i\theta + \frac{(i\theta)^2}{2!} + \frac{(i\theta)^3}{3!} + \frac{(i\theta)^4}{4!} + \frac{(i\theta)^5}{5!} + \frac{(i\theta)^6}{6!} + \frac{(i\theta)^7}{7!} + \cdots
\]

Reduce each power of \(i\):

\[
\begin{align*}
(i\theta)^2 &= i^2\theta^2 = -\theta^2, \\
(i\theta)^3 &= i^3\theta^3 = -i\theta^3, \\
(i\theta)^4 &= i^4\theta^4 = \theta^4, \\
(i\theta)^5 &= i^5\theta^5 = i\theta^5, \\
(i\theta)^6 &= i^6\theta^6 = -\theta^6, \\
(i\theta)^7 &= i^7\theta^7 = -i\theta^7.
\end{align*}
\]

The series becomes

\[
e^{i\theta}
= 1
+ i\theta
- \frac{\theta^2}{2!}
- i\frac{\theta^3}{3!}
+ \frac{\theta^4}{4!}
+ i\frac{\theta^5}{5!}
- \frac{\theta^6}{6!}
- i\frac{\theta^7}{7!}
+ \cdots
\]

## 3. Split into real and imaginary parts

Group the terms that are real and the terms that contain a factor of \(i\):

\[
\begin{align*}
e^{i\theta}
&= \Biggl(
  1
  - \frac{\theta^2}{2!}
  + \frac{\theta^4}{4!}
  - \frac{\theta^6}{6!}
  + \cdots
\Biggr)
+ i\Biggl(
  \theta
  - \frac{\theta^3}{3!}
  + \frac{\theta^5}{5!}
  - \frac{\theta^7}{7!}
  + \cdots
\Biggr).
\end{align*}
\]

Absolute convergence of the exponential series justifies this rearrangement.

## 4. Identify the cosine and sine series

The Taylor series of cosine and sine about \(0\) are

\[
\cos\theta
= \sum_{k=0}^{\infty} \frac{(-1)^k\theta^{2k}}{(2k)!}
= 1 - \frac{\theta^2}{2!} + \frac{\theta^4}{4!} - \frac{\theta^6}{6!} + \cdots
\]

\[
\sin\theta
= \sum_{k=0}^{\infty} \frac{(-1)^k\theta^{2k+1}}{(2k+1)!}
= \theta - \frac{\theta^3}{3!} + \frac{\theta^5}{5!} - \frac{\theta^7}{7!} + \cdots
\]

The real part of \(e^{i\theta}\) is exactly the cosine series. The coefficient of \(i\) is exactly the sine series. Therefore

\[
e^{i\theta} = \cos\theta + i\sin\theta.
\]

In summation form, the same identification is

\[
e^{i\theta}
= \sum_{n=0}^{\infty} \frac{(i\theta)^n}{n!}
= \sum_{k=0}^{\infty} \frac{(-1)^k\theta^{2k}}{(2k)!}
+ i\sum_{k=0}^{\infty} \frac{(-1)^k\theta^{2k+1}}{(2k+1)!}
= \cos\theta + i\sin\theta.
\]

## 5. Euler’s identity as a special case

Set \(\theta = \pi\). Then \(\cos\pi = -1\) and \(\sin\pi = 0\), so

\[
e^{i\pi} = -1 + i\cdot 0 = -1,
\]

which rearranges to Euler’s identity

\[
e^{i\pi} + 1 = 0.
\]

The same substitution with \(\theta = 0\) recovers \(e^{0} = 1\), and with \(\theta = \pi/2\) recovers \(e^{i\pi/2} = i\).
