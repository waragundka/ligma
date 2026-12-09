\name{shiftgamma}
\alias{shiftgamma}
\alias{shifted}
\alias{TSM}
\title{4B. MM2: Przesunięty rozkład gamma (Univariate Shifted Gamma)}
\description{
Dane: średnia \eqn{\mu}{mu}, odchylenie standardowe \eqn{\sigma}{sigma},
trzeci moment standaryzowany (skośność) TSM.

\deqn{k = \frac{4}{TSM^2}, \quad \theta = \frac{\sigma}{\sqrt{k}}, \quad shift = \mu - k \theta}{k = 4 / TSM^2,   theta = sigma / sqrt(k),   shift = mu - k * theta}
}
\section{Kod}{
\preformatted{set.seed(111)
k <- 4 / (TSM^2)          # parametr kształtu (shape)
theta <- sd / sqrt(k)     # parametr skali (scale)
shift <- m - k * theta    # przesunięcie
x <- rgamma(500, shape = k, scale = theta) + shift}
}
\seealso{\code{\link{normalny2d}}, \code{\link{kopula}}, \code{\link{sciaga}}}
