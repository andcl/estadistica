FROM jupyter/base-notebook:python-3.11

# Cambiamos a root para instalar dependencias
USER root

# Instalamos git (necesario para clonar el repo)
RUN apt-get update && apt-get install -y git && apt-get clean

# Volvemos al usuario jovyan (usuario estándar de Jupyter)
USER jovyan

# Instalamos librerías Python
RUN pip install --no-cache-dir \
    numpy \
    pandas \
    scipy \
    seaborn \
    matplotlib \
    pillow \
    empiricaldist
