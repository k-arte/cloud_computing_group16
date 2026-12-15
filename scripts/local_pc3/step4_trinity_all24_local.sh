#!/bin/bash
# Stage 1: compress per-sample normalized reads, then run final Trinity on them.
set -e
source ~/miniforge3/etc/profile.d/conda.sh
conda activate trinity24
export PATH=$HOME/salmon1bin:$PATH   # Trinity 2.15 needs salmon 1.x, the env has 2.x
LOG=~/trinity_final.log
echo "=== $(date) start prep" | tee -a $LOG

# remove the partial combined normalization from the crashed run
rm -rf ~/trinity_all24/insilico_read_normalization_altogether

command -v pigz >/dev/null || mamba install -y -n trinity24 -c conda-forge pigz | tee -a $LOG

for f in ~/trinity_all24/norm_for_read_set_*/*.normalized_*.fq; do
  [ -e "$f" ] || continue
  echo "$(date +%H:%M) compressing $f" | tee -a $LOG
  pigz -p 24 "$f"            # writes f.gz, removes f only on success
done
echo "=== $(date) compression done" | tee -a $LOG
du -sh ~/trinity_all24 | tee -a $LOG

LEFT=$(ls ~/trinity_all24/norm_for_read_set_*/*_1.fastq.gz.normalized_*.fq.gz | paste -sd,)
RIGHT=$(ls ~/trinity_all24/norm_for_read_set_*/*_2.fastq.gz.normalized_*.fq.gz | paste -sd,)
echo "left files: $(echo $LEFT | tr ',' '\n' | wc -l)  right files: $(echo $RIGHT | tr ',' '\n' | wc -l)" | tee -a $LOG

cd ~
Trinity --seqType fq --left "$LEFT" --right "$RIGHT" \
  --CPU 24 --max_memory 70G --no_parallel_norm_stats \
  --output ~/trinity_final \
  --min_kmer_cov 2 --min_glue 2 2>&1 | tee -a $LOG
echo "=== $(date) Trinity finished, exit ${PIPESTATUS[0]}" | tee -a $LOG
