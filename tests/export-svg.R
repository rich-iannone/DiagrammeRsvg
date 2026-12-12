library(DiagrammeRsvg)

if (requireNamespace("DiagrammeR", quietly = TRUE)) {
  diagram <- "digraph { a -> b }"
  original <- DiagrammeR::grViz(diagram)
  sized <- DiagrammeR::grViz(diagram, width = 246, height = "120px")
  width_only <- DiagrammeR::grViz(diagram, width = "50%")

  original <- xml2::read_xml(export_svg(original), options = "NONET")
  sized <- xml2::read_xml(export_svg(sized), options = "NONET")
  width_only <- xml2::read_xml(export_svg(width_only), options = "NONET")

  stopifnot(
    identical(xml2::xml_attr(sized, "width"), "246"),
    identical(xml2::xml_attr(sized, "height"), "120px"),
    identical(xml2::xml_attr(width_only, "width"), "50%"),
    identical(xml2::xml_attr(width_only, "height"), xml2::xml_attr(original, "height")),
    identical(xml2::xml_attr(sized, "viewBox"), xml2::xml_attr(original, "viewBox"))
  )
}
