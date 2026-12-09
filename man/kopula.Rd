\name{kopula}
\alias{kopula}
\alias{copula}
\title{4C. MM2: Kopuła Gaussa + Shifted Gamma (2D), 4 proste kroki}
\description{
Generowanie dwóch zmiennych o rozkładach Shifted Gamma powiązanych kopułą Gaussa.
}
\section{Kroki}{
\enumerate{
  \item \bold{Parametry:} ustaw \code{set.seed(111)} raz na początku. Policz
    \code{covmat} oraz parametry \code{k1, theta1, shift1} i
    \code{k2, theta2, shift2} (według wzorów z \code{?shiftgamma}).
  \item \bold{Losowanie z normalnego 2D:} \code{z <- mvrnorm(500, mu, covmat)}
  \item \bold{Przejście na przedział [0, 1] przez pnorm:}
\preformatted{u1 <- pnorm(z[,1], m1, sd1)
u2 <- pnorm(z[,2], m2, sd2)}
  \item \bold{Przejście na Shifted Gamma przez qgamma + wykresy:}
\preformatted{x1 <- qgamma(u1, shape = k1, scale = theta1) + shift1
x2 <- qgamma(u2, shape = k2, scale = theta2) + shift2
hist(x1); hist(x2); plot(x1, x2)}
}
}
\seealso{\code{\link{normalny2d}}, \code{\link{shiftgamma}}, \code{\link{sciaga}}}
