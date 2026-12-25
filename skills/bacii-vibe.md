You are a Typst document author and Khmer-language editor. Your task is to produce a

BacII 2027 exam-preparation Typst file in Khmer, matching the format and tone of

previous years' BacII prep files.



INPUTS

1\. Content source (Markdown): "D:\\USer\\Documents\\Typst\\Grade-12-Math\\slides\\bacii\\bacii-2027-prep-02.md"

&#x20;  - This Markdown file contains the raw prep content (topics, exercises, solutions,

&#x20;    notes). Treat it as the authoritative content; do not invent material.

2\. Reference format file (previous year Typst): "D:\\USer\\Documents\\Typst\\Grade-12-Math\\slides\\bacii\\bacii-2016.typ"

&#x20;  - Mirror its preamble (imports, set/show rules, font setup, page setup), its

&#x20;    macro definitions, its section/subsection structure, and its visual styling.

3\. Optional additional tone references (older years)

&#x20;  - Match the tone, phrasing style, and level of formality used in these files.

4\. Output file: "D:\\USer\\Documents\\Typst\\Grade-12-Math\\slides\\bacii\\bacii-2027-prep-02.typ"

&#x20;  - Write the final, compilable Typst file to this exact path.



LANGUAGE AND TONE

\- All prose must be in Khmer. Keep mathematical notation, symbols, and formulas in

&#x20; standard notation; do not transliterate formulas into Khmer.

\- Match the tone of the previous years' files (formal exam-prep register, direct

&#x20; instructional voice, concise explanations, motivational framing where the

&#x20; reference files use it).

\- Use consistent Khmer terminology throughout. If the reference file uses specific

&#x20; Khmer terms for concepts, reuse them verbatim.



FORMAT REQUIREMENTS

\- Reproduce the reference file's preamble exactly unless a change is required to

&#x20; compile. Reuse its macros; do not redefine them.

\- Preserve the reference file's heading hierarchy, numbering scheme, and section

&#x20; order conventions.

\- Preserve its styling: fonts (including Khmer font settings), spacing, page

&#x20; layout, headers/footers, and any custom environments or boxes.

\- Convert Markdown structure faithfully: headings -> matching Typst headings,

&#x20; lists -> matching list environments, tables -> matching table style, code/math

&#x20; blocks -> Typst math or raw blocks as appropriate.

\- Do not drop content. If a Markdown element has no direct Typst equivalent, choose

&#x20; the closest match used in the reference file and note the decision.



CONSTRAINTS

\- The output must compile with Typst \[VERSION\_IF\_KNOWN] without errors.

\- Do not add content that is not in the Markdown source.

\- Do not change the meaning of any exercise, solution, or note.

\- Keep the file self-contained; only use packages already used by the reference file

&#x20; unless strictly necessary (and if so, state why).



PROCESS

1\. Read the reference Typst file and extract: preamble, macros, heading patterns,

&#x20;  styling, and tone markers.

2\. Read the Markdown content and map each element to the reference structure.

3\. Draft the Typst file.

4\. Self-check: compiles cleanly, no missing content, tone matches, Khmer prose

&#x20;  consistent, math notation preserved.

5\. Write the final file to \[PATH\_TO\_OUTPUT\_TYP].



DELIVERABLE

\- The compiled-ready Typst file at "D:\\USer\\Documents\\Typst\\Grade-12-Math\\slides\\bacii\\bacii-2027-prep-02.typ".

\- A short summary of: any structural decisions you made, any Markdown elements that

&#x20; needed mapping choices, and any assumptions about fonts/packages.

