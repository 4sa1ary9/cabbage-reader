# Example Prompts

Use these prompts to test whether an agent applies `cabbage-reader` correctly.

## Rewrite an LLM Paper Note

```text
Use cabbage-reader to rewrite Upskilling/notes/toolformer.md from the local PDF. Read the domain README and index first, preserve useful existing content, explain Toolformer's API-call data construction pipeline, link reusable agent/tool-use concepts, and verify image paths before finishing.
```

## Create a CV Paper Note

```text
Use cabbage-reader to create a Graduate note from Graduate/raw/facs-style-paper.pdf. Choose the right notes category from Graduate/notes/INDEX.md, place figures under assets/reading/facs-style-paper/README, explain mask supervision, topology metrics, and qualitative failure modes, then update the index.
```

## Audit a Note

```text
Use cabbage-reader to audit Graduate/notes/general/u-net.md. Check source grounding, broken images, formula explanations, wiki links at first explanation, and whether tables should be Markdown. Do focused fixes only.
```

## Cross-Domain Bridge

```text
Use cabbage-reader to analyze whether this vision-language segmentation paper belongs under Graduate or Upskilling. Do not create weak links; propose cross-domain links only if they help later research on multimodal reasoning or foundation models for segmentation.
```

## Figure Cleanup

```text
Use cabbage-reader to replace low-quality screenshot figures in Upskilling/notes/adam_law.md with original TeX Source images if available. Keep filenames consistent, update Markdown paths, and explain each retained figure.
```
