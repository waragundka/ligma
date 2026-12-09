\name{sciaga}
\alias{sciaga}
\alias{sciaga-package}
\alias{MM2}
\alias{MM3}
\alias{kolokwium}
\title{Ściągawka na kolokwium: MM2 i MM3 (spis treści)}
\description{
6 testów parametrycznych, funkcje w R, interpretacja wyników oraz generowanie
zmiennych (Shifted Gamma i Gaussian Copula).
}
\usage{
sciaga(temat = "sciaga")
}
\arguments{
  \item{temat}{nazwa tematu, np. \code{"testy"}; to samo co \code{?testy}.}
}
\section{Tematy}{
\tabular{ll}{
  \code{?testy}         \tab 1. MM3: 6 testów parametrycznych (wzory i funkcje R) \cr
  \code{?pvalue}        \tab 2. Obszary odrzucenia i p-value w R \cr
  \code{?interpretacja} \tab 3. Interpretacja wyniku (formułki profesora) \cr
  \code{?normalny2d}    \tab 4A. Dwuwymiarowy rozkład normalny \cr
  \code{?shiftgamma}    \tab 4B. Przesunięty rozkład gamma \cr
  \code{?kopula}        \tab 4C. Kopuła Gaussa + Shifted Gamma (2D) \cr
  \code{?pulapki}       \tab 5. Pięć pułapek na kolokwium (checklista) \cr
}
Pojedyncze testy: \code{?test1} do \code{?test6}.
}
\examples{
library(sciaga)
?testy
?kopula
}
