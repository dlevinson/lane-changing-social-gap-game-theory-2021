# Ang Ji Social Gap Lane-Changing Code/Data

Status: `local_shared_package_staged_nass_cds_gap_closed`

This shared source was staged from Ang Ji's dissertation-folder export and the later NASS/CDS 2005 source folder he identified as the formerly missing CIREN-labelled calibration data. It is stored once here because the source bundle supports `paper-2021-12`.

## Used By

- `paper-2021-12` - Estimating The Social Gap With A Game Theory Model Of Lane Changing

## Sources

- Original code source folder: `/Users/dlev2617/Documents/Students/Ang Ji/Codes and Scripts-Ang Ji/IEEE TITS-Social Gap`
- Original NASS/CDS 2005 source folder: `/Users/dlev2617/Documents/Students/Ang Ji/Datasets - Ang Ji/NASSCDS dataset 2005`
- NHTSA NASS overview: https://www.nhtsa.gov/crash-data-systems/national-automotive-sampling-system
- NHTSA 2005 file-download listing: https://www.nhtsa.gov/file-downloads?p=nhtsa%2Fdownloads%2FNASS%2FEDR_Reports%2F
- Data.gov NASS-CDS metadata: https://catalog.data.gov/dataset/national-automotive-sampling-system-crashworthiness-data-system-nass-cds-nass-cds-multiyea

## Contents

- File count: 60
- Total bytes: 43963689
- Code/results folder: `files/social_gap_lane_changing_2021/`
- NASS/CDS 2005 source folder: `files/nass_cds_2005_public_source/`
- NASS/CDS CSV sidecars: `files/nass_cds_2005_public_source/csv_exports/`
- File manifest: `SOURCE_MANIFEST.csv`
- NASS/CDS data dictionary: `metadata/NASS_CDS_2005_DATA_DICTIONARY.csv`
- Deduplication note: `metadata/NASS_CDS_2005_DEDUPLICATION_NOTE.md`

File roles:

- `calibration_or_model_data`: 1
- `code`: 32
- `data_or_results_table`: 1
- `figure_or_result_output`: 2
- `modern_csv_sidecar`: 11
- `public_source_data`: 11
- `public_source_format_catalog`: 1
- `public_source_format_script`: 1

## Release Boundary

`public_code_and_data_candidate_nass_cds_2005_gap_closed`

The previous CIREN blocker is closed by Ang Ji's follow-up. The dataset he identified is staged as 2005 NASS/CDS public crash data, with one canonical SAS copy plus generated CSV sidecars. NHTSA and data.gov identify NASS/CDS as public source data; data.gov records the dataset as public access with U.S. public-domain licensing.

The staged MATLAB/R/workbook files remain the author-supplied game-theory simulation, calibration, and case-study code/results. The raw NGSIM US-101 trajectory files referenced by some scripts are public external source data and are documented as an external input rather than duplicated here.

## GitHub Upload Note

Review `GIT_LFS_RECOMMENDATIONS.gitattributes` before upload. Binary SAS, catalog, workbook, and image files are recommended for Git LFS even though the staged NASS/CDS files are modest in size.
