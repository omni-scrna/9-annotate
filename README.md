# 9 Annotate

Implements scRNA-seq annotation methods in R 

**Generated with [OmniBenchmark](https://omnibenchmark.org) v0.5.1**

## Quick Start

### Prerequisites



### Installation

Clone this repository:
```bash
git clone https://github.com/CHANGE_ME/9-annotate.git
cd 9-annotate
```



### Usage

Arguments are parsed with [obkit](https://github.com/omnibenchmark/obkit)
(`r-obkit`), omnibenchmark api 0.8.0. Run from the module root; inputs come from
the ANNO stage schema (`src/common/schema/ANNO.json`), the output path from
`--output annotations_tsv=PATH`, and `--reference` is required
(`HumanPrimaryCellAtlasData` or `BlueprintEncodeData`).

```bash
Rscript run.R \
  --normalized_selected_h5 path/to/fe_scrapper_normalized_selected.h5 \
  --reference HumanPrimaryCellAtlasData \
  --output annotations_tsv=out/an_singler_annotations.tsv
```

### Output

`annotations_tsv` contains the following columns:

- `cell_id`: cell identifier.
- `predicted_labels`: predicted cell label for each cell.

## Citation

If you use this module in your research, please cite it using the information in `CITATION.cff`.

## License

This project is licensed under the MIT License - see the `CITATION.cff` file for details.

---

**Note**: Remember to update the GitHub URL (`CHANGE_ME`) to point to your actual repository!
