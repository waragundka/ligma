\name{normalny2d}
\alias{normalny2d}
\alias{bivariate}
\alias{covmat}
\title{4A. MM2: Dwuwymiarowy rozkład normalny (Bivariate Normal)}
\description{
Na przekątnej macierzy kowariancji wpisujesz \bold{wariancje}
(\eqn{\sigma_1^2, \sigma_2^2}{sigma1^2, sigma2^2}), a poza przekątną
\bold{kowariancję} \eqn{Cov(X,Y) = \rho \sigma_1 \sigma_2}{Cov(X,Y) = rho * sigma1 * sigma2}:

\deqn{\Sigma = \left[\begin{array}{cc} \sigma_1^2 & \rho\sigma_1\sigma_2 \\ \rho\sigma_1\sigma_2 & \sigma_2^2 \end{array}\right]}{Sigma = [ sigma1^2, rho*sigma1*sigma2 ; rho*sigma1*sigma2, sigma2^2 ]}
}
\section{Kod}{
\preformatted{library(MASS)
set.seed(111)
mu <- c(m1, m2)
covmat <- cbind(c(sd1^2, rho*sd1*sd2), c(rho*sd1*sd2, sd2^2))
z <- mvrnorm(500, mu, covmat)}
}
\seealso{\code{\link{shiftgamma}}, \code{\link{kopula}}, \code{\link{sciaga}}}
