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
\title{Ściągawka na kolokwium: MM2 i MM3}
\description{
6 testów parametrycznych, funkcje w R, interpretacja wyników oraz generowanie zmiennych (Shifted Gamma i Gaussian Copula).
}
\section{1. MM3: 6 testów parametrycznych (wzory i funkcje R)}{
Statystyki testowe, rozkłady i funkcje R dla sześciu testów parametrycznych.

\subsection{1. Średnia (znane sigma)}{
Założenie: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{Z = \frac{\bar{x} - \mu_0}{\sigma}\sqrt{n}}{Z = (xbar - mu0) / sigma * sqrt(n)}

Rozkład: \eqn{N(0,1)}{N(0,1)}.

R: brak wbudowanej funkcji (liczone ręcznie w R).
}

\subsection{2. Średnia (duża próba)}{
Założenie: \eqn{n > 30}{n > 30}, nieznane \eqn{\sigma}{sigma}.

\deqn{Z = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{Z = (xbar - mu0) / S * sqrt(n)}

Rozkład: \eqn{N(0,1)}{N(0,1)}.

R: \code{t.test(x, mu = m0, alternative = ...)}
}

\subsection{3. Średnia (mała próba)}{
Założenie: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}, \eqn{n \le 30}{n <= 30}.

\deqn{t = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{t = (xbar - mu0) / S * sqrt(n)}

Rozkład: t-Studenta, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
t.test(x, mu = m0, alternative = ...)}
}

\subsection{4. Proporcja}{
Założenie: \eqn{n > 100}{n > 100}.

\deqn{Z = \frac{\frac{m}{n} - p_0}{\sqrt{\frac{p_0(1-p_0)}{n}}}}{Z = (m/n - p0) / sqrt(p0 * (1 - p0) / n)}

Rozkład: \eqn{N(0,1)}{N(0,1)}.

R: \code{prop.test(m, n, p = p0, alternative = ...)}
}

\subsection{5. Wariancja / SD}{
Założenie: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{\chi^2 = \frac{(n-1)S^2}{\sigma_0^2}}{chi^2 = (n - 1) * S^2 / sigma0^2}

Rozkład: \eqn{\chi^2}{chi^2}, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
library(TeachingDemos)
sigma.test(x, sigma = s0, alternative = ...)}
}

\subsection{6. Korelacja (X, Y)}{
Założenie: dwuwymiarowa normalność.

\deqn{t = \frac{r}{\sqrt{1 - r^2}}\sqrt{n - 2}}{t = r / sqrt(1 - r^2) * sqrt(n - 2)}

gdzie \code{n <- nrow(data)}.

Rozkład: t-Studenta, \eqn{df = n - 2}{df = n - 2}.

R:
\preformatted{library(mvnormtest)
mshapiro.test(t(data))
cor.test(data[,1], data[,2], alternative = ...)}
}
}

\section{2. Obszary odrzucenia i p-value w R}{
Obszar odrzucenia i wzór na p-value zależnie od hipotezy alternatywnej
\eqn{H_1}{H1}.

\subsection{Tabela}{
\tabular{llll}{
  \bold{Hipoteza H1} \tab \bold{alternative} \tab \bold{Obszar odrzucenia} \tab \bold{p_value} \cr
  Dwustronna (!=) \tab \code{"two.sided"} \tab (-Inf; -q(1-alfa/2)) U (q(1-alfa/2); +Inf) \tab \code{2 * (1 - p(abs(stat)))} \cr
  Prawostronna (>) \tab \code{"greater"} \tab (q(1-alfa); +Inf) \tab \code{1 - p(stat)} \cr
  Lewostronna (<) \tab \code{"less"} \tab (-Inf; q(alfa)) \tab \code{p(stat)} \cr
}
}

\subsection{Funkcje rozkładu w R}{
\itemize{
  \item dla Z: \code{qnorm()} / \code{pnorm()}
  \item dla t: \code{qt(..., df)} / \code{pt(..., df)}
  \item dla chi kwadrat: \code{qchisq(..., n-1)} / \code{pchisq(..., n-1)}
}
}
}

\section{3. Interpretacja wyniku (formułki profesora)}{
Gotowe zdania do wniosku z testu.

\subsection{Gdy p-value < alfa (statystyka wpada w obszar odrzucenia)}{
\emph{"We reject the null hypothesis and claim with probability (1 - alpha)
that the alternative hypothesis is true."}
}

\subsection{Gdy p-value >= alfa (statystyka NIE wpada w obszar odrzucenia)}{
\emph{"We may presume that the null hypothesis is true."}

\bold{Bez podawania prawdopodobieństwa!}
}
}

\section{4A. MM2: Dwuwymiarowy rozkład normalny (Bivariate Normal)}{
Na przekątnej macierzy kowariancji wpisujesz \bold{wariancje}
(\eqn{\sigma_1^2, \sigma_2^2}{sigma1^2, sigma2^2}), a poza przekątną
\bold{kowariancję} \eqn{Cov(X,Y) = \rho \sigma_1 \sigma_2}{Cov(X,Y) = rho * sigma1 * sigma2}:

\deqn{\Sigma = \left[\begin{array}{cc} \sigma_1^2 & \rho\sigma_1\sigma_2 \\ \rho\sigma_1\sigma_2 & \sigma_2^2 \end{array}\right]}{Sigma = [ sigma1^2, rho*sigma1*sigma2 ; rho*sigma1*sigma2, sigma2^2 ]}

\subsection{Kod}{
\preformatted{library(MASS)
set.seed(111)
mu <- c(m1, m2)
covmat <- cbind(c(sd1^2, rho*sd1*sd2), c(rho*sd1*sd2, sd2^2))
z <- mvrnorm(500, mu, covmat)}
}
}

\section{4B. MM2: Przesunięty rozkład gamma (Univariate Shifted Gamma)}{
Dane: średnia \eqn{\mu}{mu}, odchylenie standardowe \eqn{\sigma}{sigma},
trzeci moment standaryzowany (skośność) TSM.

\deqn{k = \frac{4}{TSM^2}, \quad \theta = \frac{\sigma}{\sqrt{k}}, \quad shift = \mu - k \theta}{k = 4 / TSM^2,   theta = sigma / sqrt(k),   shift = mu - k * theta}

\subsection{Kod}{
\preformatted{set.seed(111)
k <- 4 / (TSM^2)          # parametr kształtu (shape)
theta <- sd / sqrt(k)     # parametr skali (scale)
shift <- m - k * theta    # przesunięcie
x <- rgamma(500, shape = k, scale = theta) + shift}
}
}

\section{4C. MM2: Kopuła Gaussa + Shifted Gamma (2D), 4 proste kroki}{
Generowanie dwóch zmiennych o rozkładach Shifted Gamma powiązanych kopułą Gaussa.

\subsection{Kroki}{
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
}

\section{5. Pięć pułapek na kolokwium (checklista)}{
Rzeczy do sprawdzenia przed oddaniem.

\subsection{Checklista}{
\itemize{
  \item \bold{Nie nadpisuj funkcji w R:} nie nazywaj zmiennych \code{var} ani
    \code{mean} (użyj np. \code{s2}, \code{m_p}, \code{mu}).
  \item \bold{Prawy ogon:} nigdy nie łącz \code{1 -} z \code{lower.tail = FALSE}
    (używaj po prostu \code{1 - p...(...)}).
  \item \bold{Korelacja (E8):} zawsze \code{n <- nrow(data)} (nie \code{length}),
    pamiętaj o \eqn{\sqrt{1 - r^2}}{sqrt(1 - r^2)} i transpozycji \code{t(data)}
    w \code{mshapiro.test(t(data))}.
  \item \bold{Rozkład Gamma:} w \code{rgamma()} i \code{qgamma()} zawsze wpisuj
    jawnie \code{scale = theta}.
  \item \bold{Poziom istotności alfa:} przed wpisaniem obszaru odrzucenia sprawdź
    w konsoli aktualne \code{alfa} (zwłaszcza przy 0.01 i 0.1).
}
}
}
