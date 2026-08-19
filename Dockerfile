# gmm-demux image
# Install: conda create -n gmm-demux -c conda-forge -c bioconda gmm-demux
# Docs: https://github.com/StatBiomed/gmm-demux
FROM condaforge/miniforge3:latest

LABEL org.opencontainers.image.description="gmm-demux demultiplexing for multiplexed CRISPR / base-editing libraries"
LABEL org.opencontainers.image.source="https://github.com/StatBiomed/gmm-demux"

ENV PATH="/opt/conda/bin:$PATH"

# Install gmm-demux into the base environment, then clean conda cache
RUN conda install -y -c conda-forge -c bioconda gmm-demux \
    && conda clean -afy \
    && rm -rf /tmp/* /var/tmp/*

# Sensible defaults so the image is directly usable:
#   docker run ghcr.io/lucassilvaferreira/gmm_demux_docker_crisprpipeline gmm-demux --help
ENTRYPOINT ["gmm-demux"]
CMD ["--help"]