String prepareHtmlForRendering(String htmlString) {
  final hasEscapedTags = RegExp(
    r'&lt;/?[a-z][\s\S]*?&gt;',
    caseSensitive: false,
  ).hasMatch(htmlString);

  if (!hasEscapedTags) {
    return htmlString;
  }

  return htmlString.replaceAllMapped(
    RegExp(r'&lt;(/?[a-z][\s\S]*?)&gt;', caseSensitive: false),
    (match) => '<${match[1]}>',
  );
}
