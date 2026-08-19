# gmm-demux image
# Install: conda create -n gmm-demux -c conda-forge -c bioconda gmm-demux
# Docs: https://github.com/StatBiomed/gmm-demux
FROM condaforge/miniforge3:latest

LABEL org.opencontainers.image.description="gmm-demux demultiplexing for multiplexed CRISPR / base-editing libraries"
LABEL org.opencontainers.image.source="https://github.com/StatBiomed/gmm-demux"

ENV PATH="/opt/conda/bin:$PATH"

# Install gmm-demux into the base environment, then clean conda cache
RUN conda install -y -c conda-forge -c bioconda \
    python=3.10 \
    "numpy>=1.24,<2.0.0" \
    "pandas>=2.0,<3.0" \
    scipy \
    anndata \
    gmm-demux \
    && conda clean -a -y

# Sensible defaults so the image is directly usable:
#   docker run ghcr.io/lucassilvaferreira/gmm_demux_docker_crisprpipeline gmm-demux --help
ENTRYPOINT ["gmm-demux"]
CMD ["--help"]
