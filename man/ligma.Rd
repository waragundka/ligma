\name{ligma}
\alias{ligma}
\alias{ligma-package}
\alias{MM2}
\alias{MM3}
\alias{kolokwium}
\alias{sciaga}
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
\alias{pvalue}
\alias{obszary}
\alias{obszar}
\alias{alternative}
\alias{interpretacja}
\alias{wniosek}
\alias{normalny2d}
\alias{bivariate}
\alias{covmat}
\alias{shiftgamma}
\alias{shifted}
\alias{TSM}
\alias{kopula}
\alias{copula}
\alias{pulapki}
\alias{checklista}
\alias{tests}
\alias{pitfalls}
\alias{setup}
\alias{rejection}
\alias{interpretation}
\title{Ligma}
\description{
\preformatted{install.packages(c("TeachingDemos", "mvnormtest", "scatterplot3d"))

library(MASS)
library(TeachingDemos)
library(mvnormtest)}
}
\section{1. MM3: 7 parametric tests (formulas and R functions)}{

\subsection{1. Mean (known sigma)}{
Assumption: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{Z = \frac{\bar{x} - \mu_0}{\sigma}\sqrt{n}}{Z = (xbar - mu0) / sigma * sqrt(n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: no built-in function (compute by hand in R).
}

\subsection{2. Mean (large sample)}{
Assumption: \eqn{n > 30}{n > 30}, unknown \eqn{\sigma}{sigma}.

\deqn{Z = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{Z = (xbar - mu0) / S * sqrt(n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: \code{t.test(x, mu = m0, alternative = ...)}
}

\subsection{3. Mean (small sample)}{
Assumption: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}, \eqn{n \le 30}{n <= 30}.

\deqn{t = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{t = (xbar - mu0) / S * sqrt(n)}

Distribution: Student's t, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
t.test(x, mu = m0, alternative = ...)}
}

\subsection{4. Proportion}{
Assumption: \eqn{n > 100}{n > 100}.

\deqn{Z = \frac{\frac{m}{n} - p_0}{\sqrt{\frac{p_0(1-p_0)}{n}}}}{Z = (m/n - p0) / sqrt(p0 * (1 - p0) / n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: \code{prop.test(m, n, p = p0, alternative = ...)}
}

\subsection{5. Variance / SD}{
Assumption: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{\chi^2 = \frac{(n-1)S^2}{\sigma_0^2}}{chi^2 = (n - 1) * S^2 / sigma0^2}

Distribution: \eqn{\chi^2}{chi^2}, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
library(TeachingDemos)
sigma.test(x, sigma = s0, alternative = ...)}
}

\subsection{6. Correlation (X, Y)}{
Assumption: bivariate normality.

\deqn{t = \frac{r}{\sqrt{1 - r^2}}\sqrt{n - 2}}{t = r / sqrt(1 - r^2) * sqrt(n - 2)}

where \code{n <- nrow(data)}.

Distribution: Student's t, \eqn{df = n - 2}{df = n - 2}.

R:
\preformatted{library(mvnormtest)
mshapiro.test(t(data))
cor.test(data[,1], data[,2], alternative = ...)}
}
\subsection{7. Two means (known sigma1, sigma2)}{
\eqn{H_0: m_1 = m_2}{H0: m1 = m2}.

Assumption: \eqn{X_1 \sim N(m_1, \sigma_1)}{X1 ~ N(m1, sigma1)}; \eqn{X_2 \sim N(m_2, \sigma_2)}{X2 ~ N(m2, sigma2)}, known \eqn{\sigma_1, \sigma_2}{sigma1, sigma2}.

\deqn{Z = \frac{\bar{X}_1 - \bar{X}_2}{\sqrt{\frac{\sigma_1^2}{n_1} + \frac{\sigma_2^2}{n_2}}}}{Z = (X1bar - X2bar) / sqrt(sigma1^2 / n1 + sigma2^2 / n2)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: no built-in function (compute by hand in R).
}
}

\section{2. Rejection regions and p-value in R}{
Rejection region and p-value formula depending on the alternative hypothesis
\eqn{H_1}{H1}.

\subsection{Table}{
\tabular{llll}{
  \bold{Hypothesis H1} \tab \bold{alternative} \tab \bold{Rejection region} \tab \bold{p_value} \cr
  Two-sided (!=) \tab \code{"two.sided"} \tab (-Inf; -q(1-alpha/2)) U (q(1-alpha/2); +Inf) \tab \code{2 * (1 - p(abs(stat)))} \cr
  Right-sided (>) \tab \code{"greater"} \tab (q(1-alpha); +Inf) \tab \code{1 - p(stat)} \cr
  Left-sided (<) \tab \code{"less"} \tab (-Inf; q(alpha)) \tab \code{p(stat)} \cr
}
}

\subsection{Distribution functions in R}{
\itemize{
  \item for Z: \code{qnorm()} / \code{pnorm()}
  \item for t: \code{qt(..., df)} / \code{pt(..., df)}
  \item for chi-squared: \code{qchisq(..., n-1)} / \code{pchisq(..., n-1)}
}
}
}

\section{3. Interpreting the result (professor's wording)}{

\subsection{If p-value < alpha (statistic falls in the rejection region)}{
\emph{"We reject the null hypothesis and claim with probability (1 - alpha)
that the alternative hypothesis is true."}
}

\subsection{If p-value >= alpha (statistic does NOT fall in the rejection region)}{
\emph{"We may presume that the null hypothesis is true."}

\bold{Do not state any probability!}
}
}

\section{4A. MM2: Bivariate Normal}{
On the diagonal of the covariance matrix put the \bold{variances}
(\eqn{\sigma_1^2, \sigma_2^2}{sigma1^2, sigma2^2}); off the diagonal put the
\bold{covariance} \eqn{Cov(X,Y) = \rho \sigma_1 \sigma_2}{Cov(X,Y) = rho * sigma1 * sigma2}:

\deqn{\Sigma = \left[\begin{array}{cc} \sigma_1^2 & \rho\sigma_1\sigma_2 \\ \rho\sigma_1\sigma_2 & \sigma_2^2 \end{array}\right]}{Sigma = [ sigma1^2, rho*sigma1*sigma2 ; rho*sigma1*sigma2, sigma2^2 ]}

\subsection{Code}{
\preformatted{library(MASS)
set.seed(111)
mu <- c(m1, m2)
covmat <- cbind(c(sd1^2, rho*sd1*sd2), c(rho*sd1*sd2, sd2^2))
z <- mvrnorm(500, mu, covmat)}
}
}

\section{4B. MM2: Univariate Shifted Gamma}{
Given: mean \eqn{\mu}{mu}, standard deviation \eqn{\sigma}{sigma},
third standardized moment (skewness) TSM.

\deqn{k = \frac{4}{TSM^2}, \quad \theta = \frac{\sigma}{\sqrt{k}}, \quad shift = \mu - k \theta}{k = 4 / TSM^2,   theta = sigma / sqrt(k),   shift = mu - k * theta}

\subsection{Code}{
\preformatted{set.seed(111)
k <- 4 / (TSM^2)          # shape parameter
theta <- sd / sqrt(k)     # scale parameter
shift <- m - k * theta    # shift
x <- rgamma(500, shape = k, scale = theta) + shift}
}
}

\section{4C. MM2: Gaussian Copula + Shifted Gamma (2D), 4 simple steps}{

\subsection{Steps}{
\enumerate{
  \item \bold{Parameters:} call \code{set.seed(111)} once at the start. Compute
    \code{covmat} and the parameters \code{k1, theta1, shift1} and
    \code{k2, theta2, shift2} (formulas from 4B).
  \item \bold{Draw from the 2D normal:} \code{z <- mvrnorm(500, mu, covmat)}
  \item \bold{Map to [0, 1] with pnorm:}
\preformatted{u1 <- pnorm(z[,1], m1, sd1)
u2 <- pnorm(z[,2], m2, sd2)}
  \item \bold{Map to Shifted Gamma with qgamma + plots:}
\preformatted{x1 <- qgamma(u1, shape = k1, scale = theta1) + shift1
x2 <- qgamma(u2, shape = k2, scale = theta2) + shift2
hist(x1); hist(x2); plot(x1, x2)}
}
}
}

\section{5. Five exam pitfalls (checklist)}{
\itemize{
  \item \bold{Do not overwrite R functions:} do not name variables \code{var} or
    \code{mean} (use e.g. \code{s2}, \code{m_p}, \code{mu}).
  \item \bold{Right tail:} never combine \code{1 -} with \code{lower.tail = FALSE}
    (just use \code{1 - p...(...)}).
  \item \bold{Correlation (E8):} always \code{n <- nrow(data)} (not \code{length}),
    remember \eqn{\sqrt{1 - r^2}}{sqrt(1 - r^2)} and the transpose \code{t(data)}
    in \code{mshapiro.test(t(data))}.
  \item \bold{Gamma distribution:} in \code{rgamma()} and \code{qgamma()} always
    write \code{scale = theta} explicitly.
  \item \bold{Significance level alpha:} before writing the rejection region, check
    the current \code{alfa} in the console (especially for 0.01 and 0.1).
}
}

\section{6. Worked examples by task type}{

\subsection{Packages (start of the script)}{
\preformatted{library(MASS)
library(TeachingDemos)
library(mvnormtest)}
}

\subsection{1. One mean, known SD / large sample (Z-test, e.g. E1)}{
\preformatted{# Assumptions: X:N(m, std) [or n > 30]
# H0: mean = 12
# H1: mean =/= 12
# Rejection region: (-inf; -2.576) u (2.576; inf)
alfa <- 0.01
m_t <- 12
m_p <- 11
n <- 100
stdev <- 0.5

qnorm(1 - alfa/2)
Z <- ((m_p - m_t) / stdev) * sqrt(n)
Z
p_value <- 2 * (1 - pnorm(abs(Z)))
p_value}
}

\subsection{2. One mean, small sample, unknown SD (t-test, e.g. E17)}{
\preformatted{# Assumptions: X:N(m, std)
# H0: mean = 490
# H1: mean > 490
# Rejection region: (qt(1 - alfa, n - 1); inf)
data <- dataE17
n <- length(data)
alfa <- 0.05
m_t <- 490
m_p <- mean(data)
s <- sd(data)

qt(1 - alfa, n - 1)
t_stat <- ((m_p - m_t) / s) * sqrt(n)
t_stat
p_value <- 1 - pt(t_stat, n - 1)
p_value

# c)
shapiro.test(data)
t.test(data, alternative = "greater", mu = 490)}
}

\subsection{3. One proportion / fraction (Z-test, e.g. E7)}{
\preformatted{# Assumptions: n > 100
# H0: p = 0.1
# H1: p =/= 0.1
# Rejection region: (-inf; -1.96) u (1.96; inf)
alfa <- 0.05
n <- 1000
m <- 110
p0 <- 0.1
q0 <- 1 - p0

qnorm(1 - alfa/2)
Z <- ((m / n) - p0) / sqrt((p0 * q0) / n)
Z
p_value <- 2 * (1 - pnorm(abs(Z)))
p_value

# c)
prop.test(110, 1000, p = 0.1, alternative = "two.sided", conf.level = 0.95)}
}

\subsection{4. Variance / standard deviation (chi-squared, e.g. E5)}{
\preformatted{# Assumptions: X:N(m, std)
# H0: var = var0
# H1: var > var0
# Rejection region: (23.685; inf)
data <- dataE5
n <- length(data)
alfa <- 0.05
var0 <- 0.06^2
s2 <- var(data)

qchisq(1 - alfa, n - 1)
X2 <- ((n - 1) * s2) / var0
X2
p_value <- 1 - pchisq(X2, n - 1)
p_value

# c)
shapiro.test(data)
sigma.test(data, sigma = 0.06, alternative = "greater")}
}

\subsection{5. Significance of correlation (t-test, e.g. E8)}{
\preformatted{# Assumptions: bivariate normality of X and Y
# H0: r = 0
# H1: r =/= 0
# Rejection region: (-inf; -2.878) u (2.878; inf)
data <- dataE8
n <- nrow(data)
alfa <- 0.01

qt(1 - alfa/2, n - 2)
r <- cor(data[,1], data[,2])
t_stat <- (r / sqrt(1 - r^2)) * sqrt(n - 2)
t_stat
p_value <- 2 * (1 - pt(abs(t_stat), n - 2))
p_value

# c)
mshapiro.test(t(data))
cor.test(data[,1], data[,2], alternative = "two.sided")}
}

\subsection{6. Two means (Z-test / t-test)}{
\preformatted{# Assumptions: normality of X1, X2 + equal/unequal variances (or n1 > 30, n2 > 30)
# H0: mean1 = mean2
# H1: mean1 =/= mean2
alfa <- 0.05
n1 <- length(x1)
n2 <- length(x2)
m1 <- mean(x1)
m2 <- mean(x2)

# Variant A: large samples (n1 > 30, n2 > 30)
S2_1 <- var(x1) * (n1 - 1) / n1
S2_2 <- var(x2) * (n2 - 1) / n2
qnorm(1 - alfa/2)
Z <- (m1 - m2) / sqrt(S2_1/n1 + S2_2/n2)
p_value <- 2 * (1 - pnorm(abs(Z)))

# Variant B: small samples + equal variances
qt(1 - alfa/2, n1 + n2 - 2)
s2_p <- ((n1 - 1) * var(x1) + (n2 - 1) * var(x2)) / (n1 + n2 - 2)
t_stat <- (m1 - m2) / sqrt(s2_p * (1/n1 + 1/n2))
p_value <- 2 * (1 - pt(abs(t_stat), n1 + n2 - 2))

# c)
shapiro.test(x1)
shapiro.test(x2)
var.test(x1, x2, alternative = "two.sided")
t.test(x1, x2, alternative = "two.sided", var.equal = TRUE)  # or FALSE}
}

\subsection{7. MM2: Bivariate normal (EX2)}{
\preformatted{set.seed(111)
mu <- c(100, 50)
covmat <- cbind(c(1, 1.5), c(1.5, 9))
data <- mvrnorm(500, mu, covmat)

hist(data[,1], main = "Marginal distribution of X", xlab = "X")
hist(data[,2], main = "Marginal distribution of Y", xlab = "Y")
plot(data, main = "Scatterplot", xlab = "X", ylab = "Y")}
}

\subsection{8. MM2: Shifted gamma (EX3)}{
\preformatted{set.seed(111)
TSM <- 0.5
sdev <- 1
m <- 100

alfa <- 4 / TSM^2
beta <- sdev / sqrt(alfa)
shift <- m - alfa * beta
x <- rgamma(500, shape = alfa, scale = beta) + shift}
}

\subsection{9. MM2: Gaussian copula + shifted gamma (EX4)}{
\preformatted{set.seed(111)
mu <- c(100, 50)
mean1 <- 100
mean2 <- 50
sd1 <- 1
sd2 <- 3
covmat <- cbind(c(1, 1.5), c(1.5, 9))

alfa1 <- 4 / 0.5^2
beta1 <- sd1 / sqrt(alfa1)
shift1 <- mean1 - alfa1 * beta1

alfa2 <- 4 / 1^2
beta2 <- sd2 / sqrt(alfa2)
shift2 <- mean2 - alfa2 * beta2

z <- mvrnorm(500, mu, covmat)
u1 <- pnorm(z[,1], mean1, sd1)
u2 <- pnorm(z[,2], mean2, sd2)

x1 <- qgamma(u1, shape = alfa1, scale = beta1) + shift1
x2 <- qgamma(u2, shape = alfa2, scale = beta2) + shift2

hist(x1)
hist(x2)
plot(x1, x2)}
}
}
