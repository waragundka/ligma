\name{testy}
\alias{testy}
\alias{test1}
\alias{test2}
\alias{test3}
\alias{test4}
\alias{test5}
\alias{test6}
\alias{srednia}
\alias{proporcja}
\alias{wariancja}
\alias{korelacja}
\title{1. MM3: 6 testów parametrycznych (wzory i funkcje R)}
\description{
Statystyki testowe, rozkłady i funkcje R dla sześciu testów parametrycznych.
}
\section{1. Średnia (znane sigma)}{
Założenie: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{Z = \frac{\bar{x} - \mu_0}{\sigma}\sqrt{n}}{Z = (xbar - mu0) / sigma * sqrt(n)}

Rozkład: \eqn{N(0,1)}{N(0,1)}.

R: brak wbudowanej funkcji (liczone ręcznie w R).
}
\section{2. Średnia (duża próba)}{
Założenie: \eqn{n > 30}{n > 30}, nieznane \eqn{\sigma}{sigma}.

\deqn{Z = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{Z = (xbar - mu0) / S * sqrt(n)}

Rozkład: \eqn{N(0,1)}{N(0,1)}.

R: \code{t.test(x, mu = m0, alternative = ...)}
}
\section{3. Średnia (mała próba)}{
Założenie: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}, \eqn{n \le 30}{n <= 30}.

\deqn{t = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{t = (xbar - mu0) / S * sqrt(n)}

Rozkład: t-Studenta, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
t.test(x, mu = m0, alternative = ...)}
}
\section{4. Proporcja}{
Założenie: \eqn{n > 100}{n > 100}.

\deqn{Z = \frac{\frac{m}{n} - p_0}{\sqrt{\frac{p_0(1-p_0)}{n}}}}{Z = (m/n - p0) / sqrt(p0 * (1 - p0) / n)}

Rozkład: \eqn{N(0,1)}{N(0,1)}.

R: \code{prop.test(m, n, p = p0, alternative = ...)}
}
\section{5. Wariancja / SD}{
Założenie: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{\chi^2 = \frac{(n-1)S^2}{\sigma_0^2}}{chi^2 = (n - 1) * S^2 / sigma0^2}

Rozkład: \eqn{\chi^2}{chi^2}, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
library(TeachingDemos)
sigma.test(x, sigma = s0, alternative = ...)}
}
\section{6. Korelacja (X, Y)}{
Założenie: dwuwymiarowa normalność.

\deqn{t = \frac{r}{\sqrt{1 - r^2}}\sqrt{n - 2}}{t = r / sqrt(1 - r^2) * sqrt(n - 2)}

gdzie \code{n <- nrow(data)}.

Rozkład: t-Studenta, \eqn{df = n - 2}{df = n - 2}.

R:
\preformatted{library(mvnormtest)
mshapiro.test(t(data))
cor.test(data[,1], data[,2], alternative = ...)}
}
\seealso{\code{\link{pvalue}}, \code{\link{interpretacja}}, \code{\link{sciaga}}}
