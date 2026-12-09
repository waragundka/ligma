\name{pvalue}
\alias{pvalue}
\alias{obszary}
\alias{obszar}
\alias{alternative}
\title{2. Obszary odrzucenia i p-value w R}
\description{
Obszar odrzucenia i wzór na p-value zależnie od hipotezy alternatywnej
\eqn{H_1}{H1}.
}
\section{Tabela}{
\tabular{llll}{
  \bold{Hipoteza H1} \tab \bold{alternative} \tab \bold{Obszar odrzucenia} \tab \bold{p_value} \cr
  Dwustronna (!=) \tab \code{"two.sided"} \tab (-Inf; -q(1-alfa/2)) U (q(1-alfa/2); +Inf) \tab \code{2 * (1 - p(abs(stat)))} \cr
  Prawostronna (>) \tab \code{"greater"} \tab (q(1-alfa); +Inf) \tab \code{1 - p(stat)} \cr
  Lewostronna (<) \tab \code{"less"} \tab (-Inf; q(alfa)) \tab \code{p(stat)} \cr
}
}
\section{Funkcje rozkładu w R}{
\itemize{
  \item dla Z: \code{qnorm()} / \code{pnorm()}
  \item dla t: \code{qt(..., df)} / \code{pt(..., df)}
  \item dla chi kwadrat: \code{qchisq(..., n-1)} / \code{pchisq(..., n-1)}
}
}
\seealso{\code{\link{testy}}, \code{\link{interpretacja}}, \code{\link{sciaga}}}
