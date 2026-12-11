#!/bin/bash

echo "running jobscript on $(hostname)"
echo $SLURM_NODELIST

export CMAKE_BUILD_PARALLEL_LEVEL=10
export CUDAARCHS=80  # Leonardo Booster: A100

# The conda env (CUDA 12 from conda-forge, used by jax[cuda12-local]) was created with:
#   conda create --name discodj-refactor python=3.14
#   conda activate discodj-refactor
#   conda install -c conda-forge pip cuda-nvcc cuda-version=12 cudnn nccl libcufft cuda-cupti libcublas libcusparse
eval "$(~/miniforge3/bin/conda 'shell.bash' 'hook')"
conda activate discodj-refactor

ml gsl

which python
python --version

set -eo pipefail

cd ~/DISCO-DJ/refactor/own/

# 1. All pinned third-party dependencies (uv.lock exported without local packages: `make` in pip/).
#    The local packages are built below, as they need config-settings and no build isolation.
pip install -r pip/requirements-leonardo.txt

# 2. Local compiled packages, once each, without build isolation and with uv's config-settings-package.
BUILD_DIR='build-dir=build/{wheel_tag}'
pip install --no-deps --no-build-isolation -vv -C "$BUILD_DIR" -e ./jztree
pip install --no-deps --no-build-isolation -vv -C "$BUILD_DIR" -C cmake.define.JZFMM_ORDERS="5;6;7" -e ./jzfmm-private
pip install --no-deps --no-build-isolation -vv -C "$BUILD_DIR" -e ..

# 3. discodj-analysis
pip install --no-deps --no-build-isolation -vv -e ../analysis
