# Cloud Computing group 16: Mytilus edulis de novo transcriptome

RNA-seq, 24 paired-end samples ERR4859139–ERR4859162 (ENA PRJEB41447).

## Layout

| Path | What |
|---|---|
| `cloud_computing_g16.rmd` | Notebook: FastQC, fastqcr summary, first Trinity runs |
| `scripts/step1_*.sh`, `step2_*.sh`, `step3.sh` | SLURM jobs on KCL CREATE HPC (Trinity on ERR4859139, BUSCO, bowtie2 index) |
| `scripts/local_pc3/step4_trinity_all24_local.sh` | Trinity 2.15.2 on all 24 samples, run locally (WSL2, 24 CPU, 70 GB) |
| `qc_reports/`, `multi-qc-report.html`, `one-sample-report.html` | FastQC per sample and aggregated reports |
| `raw_data/ena_raw_table.csv` | ENA run table |
| `trinity_all24_assembly/` | README, checksums and salmon filter info for the 24-sample assembly |
| `busco_ours/`, `busco_all24/`, `busco_ref/` | BUSCO 5.8.2, mollusca_odb10, transcriptome mode |
| `trinity_grp16_*.out` | HPC Trinity logs |

Not in git (too big for GitHub): raw FASTQ, `*.Trinity.fasta`, `HBDQ01.fasta`, BUSCO lineage and intermediates.
Checksums of the assembly are in `trinity_all24_assembly/SHA256SUMS.txt`.

## BUSCO

```bash
grep "C:" busco_ours/short_summary*.txt busco_all24/short_summary*.txt busco_ref/short_summary*.txt
```

| Assembly | Result |
|---|---|
| Ours, 1 sample (HPC) | C:59.3%[S:29.9%,D:29.3%],F:5.8%,M:35.0%,n:5295 |
| Ours, all 24 samples | C:95.3%[S:8.5%,D:86.8%],F:1.4%,M:3.3%,n:5295 |
| Reference HBDQ01 | C:89.6%[S:38.4%,D:51.2%],F:3.8%,M:6.6%,n:5295 |
