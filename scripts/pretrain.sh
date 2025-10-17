# !/bin/bash

IMAGENET_DIR=/vast/work/public/ml-datasets/imagenet
JOB_DIR=/scratch/yl6624/Project/mae

conda activate ijepa
cd ..

python submitit_pretrain.py \
    --job_dir ${JOB_DIR} \
    --nodes 8 \
    --use_volta32 \
    --batch_size 64 \
    --model mae_vit_large_patch16 \
    --norm_pix_loss \
    --mask_ratio 0.75 \
    --epochs 800 \
    --warmup_epochs 40 \
    --blr 1.5e-4 --weight_decay 0.05 \
    --data_path ${IMAGENET_DIR}

cd scripts
conda deactivate