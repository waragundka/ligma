\name{pulapki}
\alias{pulapki}
\alias{checklista}
\title{5. Pięć pułapek na kolokwium (checklista)}
\description{
Rzeczy do sprawdzenia przed oddaniem.
}
\section{Checklista}{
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
\seealso{\code{\link{sciaga}}}
