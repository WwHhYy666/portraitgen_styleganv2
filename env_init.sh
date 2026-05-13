cat > ~/env_sg2ada.sh <<'EOF'
conda activate stylegan2

export CUDA_HOME=/home/wanghuayang/cuda-11.7
export CUDA_PATH=/home/wanghuayang/cuda-11.7

export PATH=$CUDA_HOME/bin:$PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib64:$LD_LIBRARY_PATH
export CPATH=$CUDA_HOME/include:$CPATH
export LIBRARY_PATH=$CUDA_HOME/lib64:$LIBRARY_PATH

export CC=$CONDA_PREFIX/bin/x86_64-conda-linux-gnu-gcc
export CXX=$CONDA_PREFIX/bin/x86_64-conda-linux-gnu-g++
export CUDAHOSTCXX=$CONDA_PREFIX/bin/x86_64-conda-linux-gnu-g++
export NVCC_CCBIN=$CONDA_PREFIX/bin/x86_64-conda-linux-gnu-g++

export TORCH_EXTENSIONS_DIR=$HOME/.cache/torch_extensions_stylegan2_cu117
mkdir -p $TORCH_EXTENSIONS_DIR

export CUDA_MODULE_LOADING=LAZY

export PYTHONWARNINGS="ignore:conv2d_gradfix not supported on PyTorch:UserWarning,ignore:pkg_resources is deprecated as an API:UserWarning"

hash -r
EOF