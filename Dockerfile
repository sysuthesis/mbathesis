FROM debian:13
RUN apt-get update && apt-get install -y --no-install-recommends texlive-xetex texlive-lang-chinese texlive-bibtex-extra texlive-fonts-recommended biber latexmk && rm -rf /var/lib/apt/lists/*
RUN apt-get update && apt-get install -y --no-install-recommends fonts-texgyre && rm -rf /var/lib/apt/lists/*
