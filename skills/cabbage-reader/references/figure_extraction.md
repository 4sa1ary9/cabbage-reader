# Figure Extraction Reference

Use this file only when a paper-note task requires extracting or improving figures. Prefer existing high-quality source files before using PDF crops.

## Asset Location

Store note images under the selected repository root. Read the selected repository README and nearby notes before choosing the exact asset path.

```text
assets/<repository-specific-note-path>/<paper>/
```

Examples:

```text
<selected-repository>/assets/notes/papers/<paper>/fig1_method_loop.png
<selected-repository>/assets/reading/<paper>/README/fig2_arch_overall.png
```

Link from the note with a relative path:

```markdown
![架构图](../assets/notes/papers/<paper>/fig1_method_loop.png)
![架构图](../../assets/reading/<paper>/README/fig2_arch_overall.png)
```

## Source Priority

1. Original files from `TeX Source`, `TeX_Source`, project page, or official repository.
2. PDF crops at 200-300 DPI.
3. Screenshots only when no cleaner source exists.

Do not retain a low-quality screenshot if a source image is available.

## PyMuPDF Setup

Do not install dependencies inside the vault. Use a local cache or existing Python environment outside the repository, such as:

```powershell
C:\Users\Administrator\AppData\Local\Codex\tools\obsidian\
```

Install `pymupdf` there only if it is missing.

## Extract Embedded Images

Use this for figures stored as embedded PNG or JPEG objects:

```python
from pathlib import Path
import fitz

def extract_embedded_images(pdf_path, output_dir):
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    doc = fitz.open(pdf_path)
    saved = []

    for page_index, page in enumerate(doc):
        for image_index, image in enumerate(page.get_images(full=True)):
            xref = image[0]
            data = doc.extract_image(xref)
            if data["width"] < 100 or data["height"] < 100:
                continue
            path = output_dir / f"p{page_index + 1}_img{image_index + 1}.{data['ext']}"
            path.write_bytes(data["image"])
            saved.append(path)

    doc.close()
    return saved
```

## Crop Vector Figures

Use this for architecture diagrams, plots, or vector drawings that are not embedded images:

```python
from pathlib import Path
import fitz

def extract_vector_regions(pdf_path, output_dir, dpi=250):
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    doc = fitz.open(pdf_path)
    saved = []

    for page_index, page in enumerate(doc):
        try:
            rects = page.cluster_drawings(x_tolerance=3, y_tolerance=3)
        except Exception:
            continue

        for region_index, rect in enumerate(rects):
            if rect.width < 100 or rect.height < 100:
                continue
            rect = (rect + (-10, -10, 10, 10)) & page.rect
            pix = page.get_pixmap(matrix=fitz.Matrix(dpi / 72, dpi / 72), clip=rect)
            path = output_dir / f"p{page_index + 1}_vec{region_index + 1}.png"
            pix.save(path)
            saved.append(path)

    doc.close()
    return saved
```

## Manual Crop

Use manual crops when automatic detection merges several figures or splits one figure into fragments:

```python
from pathlib import Path
import fitz

def crop_figure(pdf_path, page_number, rect_tuple, output_path, dpi=300):
    doc = fitz.open(pdf_path)
    page = doc[page_number - 1]
    rect = fitz.Rect(rect_tuple)
    pix = page.get_pixmap(matrix=fitz.Matrix(dpi / 72, dpi / 72), clip=rect)
    Path(output_path).parent.mkdir(parents=True, exist_ok=True)
    pix.save(output_path)
    doc.close()
```

`rect_tuple` is `(x0, y0, x1, y1)` in PDF points. First crop broadly, inspect the result, then tighten.

## Naming

Prefer descriptive names that match the note's explanation:

```text
fig1_arch_overview.png
fig2_method_training_pipeline.png
fig3_result_scaling_curve.png
fig4_ablation_loss_terms.png
fig5_result_failure_cases.png
```

Continue any existing naming scheme in the note's asset folder instead of mixing styles.

## Figure Caption Standard

Every retained figure should have nearby text like:

```markdown
![整体架构](../assets/reading/paper/README/fig1_arch_overview.png)

**图示内容**：说明图中模块、输入、输出和数据流。

**作者想证明什么**：说明这张图支撑了哪个设计判断或实验结论。
```

For qualitative result figures, point out concrete phenomena rather than saying only that one method is better.
