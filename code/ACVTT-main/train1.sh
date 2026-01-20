#!/bin/bash
# 第一阶段训练脚本

python scripts/train.py \
  --dataset MSD \
  --model ACVTT \
  --num_ref_slices 3 \
  --scale 5 \
  --run_name msd_spleen_stage1 \
  --lr 1e-4 \
  --last_epoch 200 \
  --batch_size 4
