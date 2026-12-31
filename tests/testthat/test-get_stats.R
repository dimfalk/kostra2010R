test_that("Sample INDEX_RC leads to expected structure (HN) and attributes.", {

  x <- get_stats("49011")

  # class
  expect_s3_class(x, c("tbl_df", "tbl", "data.frame"))

  # dimensions
  expect_equal(dim(x), c(18, 10))

  # colnames
  expect_named(x, c("D_MIN",
                    "HN_001A", "HN_002A", "HN_003A", "HN_005A", "HN_010A",
                    "HN_020A", "HN_030A", "HN_050A", "HN_100A"))

  # duration levels
  expect_equal(x[["D_MIN"]], c(5, 10, 15, 20, 30, 45, 60, 90, 120, 180, 240, 360,
                               540, 720, 1080, 1440, 2880, 4320))

  # data types
  expect_type(x[["D_MIN"]], "integer")

  expect_true(all(sapply(x[, 2:10], typeof) == "double"))

  # attributes
  expect_equal(attr(x, "id"), "49011")

  expect_equal(attr(x, "name"), NA)

  expect_equal(attr(x, "period"), structure(c(-599619600, 1293750000),
                                            class = c("POSIXct", "POSIXt"),
                                            tzone = "Etc/GMT-1"))

  expect_identical(attr(x, "returnperiods_a"), c(1, 2, 3, 5, 10, 20, 30, 50, 100) |> as.integer())

  expect_identical(attr(x, "durations_min"), c(5, 10, 15, 20, 30, 45, 60, 90, 120, 180, 240, 360, 540, 720,
                                               1080, 1440, 2880, 4320) |> as.integer())

  expect_equal(attr(x, "type"), "HN")

  expect_equal(attr(x, "source"), "KOSTRA-DWD-2010R")

  # checksums
  expect_equal(x[, 2] |> sum(), 406.1)

  expect_equal(x[, 10] |> sum(), 1034.3)

  expect_equal(x[1, 2:10] |> sum(), 89.8)

  expect_equal(x[18, 2:10] |> sum(), 709.3)

  # function output and reference object are equal
  expect_equal(x, kostra_ref)
})

test_that("Sample INDEX_RC leads to expected structure (RN) and attributes.", {

  x <- get_stats("49011", as_depth = FALSE)

  # class
  expect_s3_class(x, c("tbl_df", "tbl", "data.frame"))

  # dimensions
  expect_equal(dim(x), c(18, 10))

  # colnames
  expect_named(x, c("D_MIN",
                    "RN_001A", "RN_002A", "RN_003A", "RN_005A", "RN_010A",
                    "RN_020A", "RN_030A", "RN_050A", "RN_100A"))

  # duration levels
  expect_equal(x[["D_MIN"]], c(5, 10, 15, 20, 30, 45, 60, 90, 120, 180, 240, 360,
                               540, 720, 1080, 1440, 2880, 4320))

  # data types
  expect_type(x[["D_MIN"]], "integer")

  expect_true(all(sapply(x[, 2:10], typeof) == "double"))

  # attributes
  expect_equal(attr(x, "id"), "49011")

  expect_equal(attr(x, "name"), NA)

  expect_equal(attr(x, "period"), structure(c(-599619600, 1293750000),
                                            class = c("POSIXct", "POSIXt"),
                                            tzone = "Etc/GMT-1"))

  expect_identical(attr(x, "returnperiods_a"), c(1, 2, 3, 5, 10, 20, 30, 50, 100) |> as.integer())

  expect_identical(attr(x, "durations_min"), c(5, 10, 15, 20, 30, 45, 60, 90, 120, 180, 240, 360, 540, 720,
                                               1080, 1440, 2880, 4320) |> as.integer())

  expect_equal(attr(x, "type"), "RN")

  expect_equal(attr(x, "source"), "KOSTRA-DWD-2010R")

  # checksums
  expect_equal(x[, 2] |> sum(), 406.1)

  expect_equal(x[, 10] |> sum(), 2288.9)

  expect_equal(x[1, 2:10] |> sum(), 2589.2)

  expect_equal(x[18, 2:10] |> sum(), 131.6)
})
