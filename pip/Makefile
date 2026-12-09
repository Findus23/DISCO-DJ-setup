all: requirements-gpu-cuda13.txt requirements-gpu-cuda12.txt requirements-gpu-cuda13_local.txt requirements-gpu-cuda12_local.txt requirements-local-testing.txt requirements-jztree.txt requirements-jzfmm.txt requirements-analysis.txt requirements-leonardo.txt


requirements-gpu-cuda13.txt: uv.lock
	uv export --frozen --no-hashes --extra gpu_cuda13 -o requirements-gpu-cuda13.txt --no-emit-package discodj
requirements-gpu-cuda12.txt: uv.lock
	uv export --frozen --no-hashes --extra gpu_cuda12 -o requirements-gpu-cuda12.txt --no-emit-package discodj
requirements-gpu-cuda13_local.txt: uv.lock
	uv export --frozen --no-hashes --extra gpu_cuda13_local -o requirements-gpu-cuda13_local.txt --no-emit-package discodj
requirements-gpu-cuda12_local.txt: uv.lock
	uv export --frozen --no-hashes --extra gpu_cuda12_local -o requirements-gpu-cuda12_local.txt --no-emit-package discodj
requirements-local-testing.txt: uv.lock
	uv export --frozen --no-hashes --extra personal -o requirements-local-testing.txt --no-emit-package discodj
requirements-jztree.txt: uv.lock
	uv export --frozen --no-hashes --extra jztree -o requirements-jztree.txt --no-emit-package discodj
requirements-jzfmm.txt: uv.lock
	uv export --frozen --no-hashes --extra jzfmm -o requirements-jzfmm.txt --no-emit-package discodj
requirements-analysis.txt: uv.lock
	uv export --frozen --no-hashes --extra analysis -o requirements-analysis.txt --no-emit-package discodj --no-emit-package discodj-analysis
# Leonardo (conda CUDA 12, see ../leonardo_cuda_compile.sh): only third-party deps
requirements-leonardo.txt: uv.lock
	uv export --frozen --no-hashes --extra gpu_cuda12_local --extra jzfmm --extra analysis --no-emit-local -o requirements-leonardo.txt
