# docker-dastcom5

This repository has a Dockerized image of NASA JPL's `dastcom5` database. 

## Motivation 
JPL's Horizons system initial states come from DASTCOM5:
> # External DASTCOM Small-Body Database
> The small-body database Horizons uses to obtain initial integrator conditions and basic physical parameters can be retrieved and used separately outside of Horizons:
> 
> https://ssd.jpl.nasa.gov/ftp/xfr/dastcom5.zip
> unzip -ao dastcom5.zip
> The .zip file is updated as warranted, but as often as hourly (between 30-32 minutes after the hour) to capture database changes.
> 
> Unzipping the archive will create a sub-directory with a file called ./dastcom5/doc/README.txt, explaining usage.
> 
> Other directories will contain the latest FORTRAN source code for a reader library and application program called dxlook which accesses the database interactively or with scripts.
> 
> The DASTCOM5 package is intended for programmers comfortable with UNIX/LINUX/MacOSX command-line usage.
(Retrieved 2025-12-10)

The [JPL Small Body Database (SBDB)](https://ssd.jpl.nasa.gov/tools/sbdb_lookup.html#/) is backed by DASTCOM5[^1], and is available online. That is probably what you should be using.
I wanted to verify that the two are indeed identical, as well as investigate the Fortran tools themselves. Doing this on my Debian system led to some issues, and since the README.txt in the zip file mentions that it's tested on Red Hat, I thought running it in a Rocky container would work. It did.


## Usage

Build the image with:
```sh
docker build -t dastcom5 .
```

This will fetch the latest DASTCOM5 zip file (and if you're building locally, it will cache this over successive builds unless the remote has been modified) and compile the code. It also sets up default database and index locations with `./dxlook.inp`.

You can run commands like so:
```sh
docker run --rm -it dastcom5 bash
```

A simple test command:
```sh
docker run --rm dastcom5 sh -c "echo '1979 HP' | ./exe/dxlook"

dxlook>     3463 Kaokuen                 ,20003463,1981 XJ2,1979 HP3,1954 WS,A923 RM,2003463,J81X02J,
    3502 Huangpu                 ,20003502,1964 TR1,1985 JS1,1981 UL15,1981 TJ2,1979 HP2,1957 JE,2003502,J64T01R,
    3666 Holman                  ,20003666,1979 HP,1984 CB1,1982 VH1,1938 WQ,2003666,J79H00P,
    7587 Weckmann                ,20007587,1992 CF3,2308 T-2,1979 HP4,3004484,2007587,J92C03F,
   10185 Gaudi                   ,20010185,1996 HD21,1989 UT6,1980 TQ15,1980 RW1,1979 HP1,1976 UC12,3009021,2010185,J96H21D,
   13614 1994 VF2                ,20013614,1994 VF2,1979 HP6,1970 EE1,3010259,2013614,J94V02F,
   20838 2000 UY53               ,20020838,2000 UY53,1998 HE153,1979 HP5,3060093,2020838,K00U53Y,
```

For more detailed usage instructions, view the README file in the container:
```sh
docker run --rm dastcom5 cat doc/README.txt
```

## License
This work is free. You can redistribute it and/or modify it under the terms of the Do What The Fuck You Want To Public License, Version 2, as published by Sam Hocevar. See the COPYING file for more details.

[^1]: https://ui.adsabs.harvard.edu/abs/2020ascl.soft09023G/abstract
