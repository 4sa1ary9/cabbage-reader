# Example Prompts

Use these prompts to test whether an agent applies `cabbage-reader` correctly.

## README-Driven Repository Routing

```text
Use cabbage-reader to add this new paper to my vault. Do not assume whether it belongs in Upskilling or Graduate. Read every candidate repository README first, explain the placement decision from those README rules, then create or update the note.
```

## Rewrite an LLM or Agent Paper Note

```text
Use cabbage-reader to rewrite the local Toolformer paper note. Read the selected repository README and index first, preserve useful existing content, explain the API-call data construction pipeline, link reusable agent/tool-use concepts, and verify image paths before finishing.
```

## Create a Crack or Industrial Defect Note

```text
Use cabbage-reader to create a note for this industrial defect detection paper. Use the repository README files to choose the correct target repository, place figures according to the selected repository's asset rules, explain mask supervision, anomaly metrics, topology or frequency details, and update the index.
```

## Important Wiki Concept with Fable

```text
Use cabbage-reader to decide whether "speculative decoding" deserves a wiki page in my vault. If it passes the importance gate, write the wiki page with a fable-style opening before the formal explanation.
```

## Audit a Note

```text
Use cabbage-reader to audit this note for source grounding, broken images, formula explanations, wiki links at first explanation, and whether tables should be Markdown. Do focused fixes only.
```

## Figure Cleanup

```text
Use cabbage-reader to replace low-quality screenshot figures in this paper note with original TeX Source images if available. Keep filenames consistent with the selected repository's asset rules, update Markdown paths, and explain each retained figure.
```
