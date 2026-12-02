library(testthat)
local_edition(3)

test_that("part one", {
  expect_equal(dusty_shed("input/01_input"), 186276)
})

test_that("part two", {
  expect_equal(dusty_shed("input/01_input", tramo = "last"), 193050)
})