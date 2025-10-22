# !/bin/bash

IMAGENET_DIR=/work/hdd/bdeu/ywang74/Data/imagenet
JOB_DIR=/work/hdd/beez/ywang74/Project/mae/slurm_logs

conda activate mae
cd ..

# multinode training example (uncomment to use)
python submitit_pretrain.py \
    --job_dir ${JOB_DIR} \
    --nodes 4 \
    --ngpus 4 \
    --batch_size 256 \
    --model mae_vit_small_patch16 \
    --norm_pix_loss \
    --mask_ratio 0.75 \
    --epochs 800 \
    --warmup_epochs 40 \
    --blr 1.5e-4 --weight_decay 0.05 \
    --accum_iter 1 \
    --data_path ${IMAGENET_DIR} \
    --timeout 2880 

# single node training example (uncomment to use)
# python main_pretrain.py \
#     --batch_size 256 \
#     --model mae_vit_small_patch16 \
#     --norm_pix_loss \
#     --mask_ratio 0.75 \
#     --epochs 800 \
#     --warmup_epochs 40 \
#     --blr 1.5e-4 --weight_decay 0.05 \
#     --accum_iter 1 \
#     --data_path ${IMAGENET_DIR} 

cd scripts
conda deactivate