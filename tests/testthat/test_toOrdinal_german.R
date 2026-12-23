context("German tests")

test_that("toOrdinal correctly processes integers 0-20 in German", {
  first_20 <- c("0.", "1.", "2.", "3.", "4.", "5.", "6.", "7.", "8.",
                "9.", "10.", "11.", "12.", "13.", "14.", "15.", "16.",
                "17.", "18.", "19.", "20.")
  using_toOrdinal <- sapply(0:20, "toOrdinal", "GERMAN")

  expect_equal(
    first_20, using_toOrdinal
  )
})

test_that("toOrdinal correctly processes larger integers and GERMAN_ALT in German", {
  expect_equal(toOrdinal(c(1, 21, 100), language = "German"), c("1.", "21.", "100."))
  expect_equal(toOrdinal(1, language = "GERMAN_ALT"), "1.")
})

test_that("toOrdinal correctly errors when given a negative integer.",{

  expect_error(
    toOrdinal(-1, "GERMAN"), "Number supplied to 'toOrdinal' must be a non-negative integer."
  )
})
