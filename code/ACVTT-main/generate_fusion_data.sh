#!/bin/bash
# 生成融合数据脚本
# 生成 train, val, test 三个数据集的融合数据

cd /root/autodl-tmp/ACVTT_run/code/ACVTT-main

echo "开始生成融合数据..."

# 生成训练集融合数据
echo "生成训练集（train）融合数据..."
python scripts/generate_fusion.py \
  --dataset MSD \
  --model ACVTT \
  --num_ref_slices 3 \
  --scale 5 \
  --run_name msd_spleen_stage1 \
  --load_model True \
  --pretrained False \
  --model_name model_200.pt \
  --test_only True \
  --test_all_data True \
  --test_split train \
  --save_fusion_data True \
  --eval_metric False \
  --do_fusion False

# 生成验证集融合数据
echo "生成验证集（val）融合数据..."
python scripts/generate_fusion.py \
  --dataset MSD \
  --model ACVTT \
  --num_ref_slices 3 \
  --scale 5 \
  --run_name msd_spleen_stage1 \
  --load_model True \
  --pretrained False \
  --model_name model_200.pt \
  --test_only True \
  --test_all_data True \
  --test_split val \
  --save_fusion_data True \
  --eval_metric False \
  --do_fusion False

# 生成测试集融合数据
echo "生成测试集（test）融合数据..."
python scripts/generate_fusion.py \
  --dataset MSD \
  --model ACVTT \
  --num_ref_slices 3 \
  --scale 5 \
  --run_name msd_spleen_stage1 \
  --load_model True \
  --pretrained False \
  --model_name model_200.pt \
  --test_only True \
  --test_all_data True \
  --test_split test \
  --save_fusion_data True \
  --eval_metric False \
  --do_fusion False

echo "所有融合数据生成完成！"
