# HTML

Manipulating XHTML documents:

* For NLP.
* Semantic mark-up.

I want to apply XML tools, so I operate on XHTML rather than HTML.
There are various "cleanup" utilities that can generate XHTML from HTML. See, for example, [HtmlCleaner](https://htmlcleaner.sourceforge.net/).

### Use Cases

1. Tag sections of HTML. Text must be extracted from HTML and submitted to dictionary lookup or regular expression pattern matching.
The results are _annotations_ of spans of the extracted text. 

1. Adding semantic mark-up to a HTML document, preserving any structure or style that's already there.

1. Sensemaking. This is applying information extraction to HTML documents for the purpose of extracting structured data.
As part of this, there is a need to reflect results (or prior knowledge) in the HTML document in order to get a sense of what is or isn't known.
An example would be in building a dictionary: known entities can be hilighted in the HTML, allowing unknown entities to be cut and pasted into a list of terms. 

### Issues

1. Paragraph tags (and others) in HTML add whitespace to the displayed text that might not be in the underlying HTML. Without this, words in extracted text may run together.

1. Semantic annotations may overlap with each other or with mark-up in the input HTML. It may not be possible to always embed the results of HTML as spans in the original document structure.

1. Variable length encoding (2 byte UTF-8) affects string length in Java.

1. Relating results on extracted text back to the document from which the text was extracted.
