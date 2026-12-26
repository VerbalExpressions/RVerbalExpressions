context("test-rx_not")

test_that("not rule works", {

  # expect minimal output
  expect_equal(rx_not(value = "") %>% as.character(), "(?!)")

  # expect that u is not followed by q
  expect_false(grepl(rx_find(value = "q") %>% rx_not("u"), "qu", perl = TRUE))
  expect_true(grepl(rx_find(value = "q") %>% rx_not("u"), "qa", perl = TRUE))

})

test_that("rx_not documentation references rx_avoid_prefix and rx_avoid_suffix", {

  rd_path <- testthat::test_path("..", "..", "man", "rx_not.Rd")
  rd <- if (file.exists(rd_path)) {
    tools::parse_Rd(rd_path)
  } else {
    tools::Rd_db("RVerbalExpressions")[["rx_not.Rd"]]
  }

  desc_nodes <- rd[vapply(rd, attr, character(1), "Rd_tag") == "\\description"]
  desc_text <- paste(unlist(desc_nodes), collapse = "")

  expect_match(desc_text, "rx_avoid_prefix")
  expect_match(desc_text, "rx_avoid_suffix")

})
