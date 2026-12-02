# Extracted from test-basic.R:96

# setup ------------------------------------------------------------------------
library(testthat)
test_env <- simulate_test_env(package = "clustGLMM", path = "..")
attach(test_env, warn.conflicts = FALSE)

# test -------------------------------------------------------------------------
expect_no_warning(
    expect_length({
      set.seed(123456789)
      mcmc <- suppressMessages(clustGLMM(
        formula = list(y = list(fixed = ~ 1, group = ~ x, random = ~ 0)), 
        id = "id", family = c(y = "num"), 
        data = data.frame(id = rep(1:5, each = 2),
                          y = 1:10,
                          x = rep(c(0, 1), each = 5)),
        G = 1, nchains = 1, iter = 10, standardize = TRUE))
      intersect(names(mcmc$param_names[[1]]),
                c("Sigma", "InvSigma", "sdSigma", "corSigma", "detInvSigma"))
    }, 0)
  )
