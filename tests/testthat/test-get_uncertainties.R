test_that("Sample INDEX_RC leads to expected structure (UC) and attributes.", {

  x <- get_uncertainties("49011")

  # class
  expect_s3_class(x, c("tbl_df", "tbl", "data.frame"))

  # dimensions
  expect_equal(dim(x), c(18, 10))

  # colnames
  expect_named(x, c("D_MIN",
                    "UC_001A", "UC_002A", "UC_003A", "UC_005A", "UC_010A",
                    "UC_020A", "UC_030A", "UC_050A", "UC_100A"))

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

  expect_equal(attr(x, "type"), "UC")

  expect_equal(attr(x, "source"), "KOSTRA-DWD-2010R")

  # checksums
  expect_equal(x[, 2] |> sum(), 180)

  expect_equal(x[, 10] |> sum(), 360)

  expect_equal(x[1, 2:10] |> sum(), 120)

  expect_equal(x[18, 2:10] |> sum(), 120)

  # function output and reference object are equal
  expect_equal(x, uncert_ref)
})
