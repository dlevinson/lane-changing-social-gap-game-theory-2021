# NASS/CDS 2005 Deduplication Note

The source folder supplied by Ang Ji contains a top-level copy of the 2005 SAS data files and a `PC2005/` copy of the same files.
Hash comparison showed that each top-level `.sas7bdat` file is byte-identical to the corresponding file under `PC2005/`.
Only the `PC2005/` copy is staged here, along with `FR2005/` format files and generated CSV sidecars.

Duplicate pairs checked:

- `acc_desc.sas7bdat`: identical
- `accident.sas7bdat`: identical
- `event.sas7bdat`: identical
- `gv.sas7bdat`: identical
- `oa.sas7bdat`: identical
- `oi.sas7bdat`: identical
- `pers_pro.sas7bdat`: identical
- `typ_acc.sas7bdat`: identical
- `ve.sas7bdat`: identical
- `veh_pro.sas7bdat`: identical
- `vi.sas7bdat`: identical
