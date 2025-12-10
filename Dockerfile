FROM rockylinux:9

RUN dnf install -y make gfortran wget unzip

ADD https://ssd.jpl.nasa.gov/ftp/xfr/dastcom5.zip dastcom5.zip

RUN unzip -ao dastcom5.zip && \
    rm dastcom5.zip

WORKDIR /dastcom5

RUN cd src && make all
COPY dxlook.inp /dastcom5

CMD ["./exe/dxlook"]
