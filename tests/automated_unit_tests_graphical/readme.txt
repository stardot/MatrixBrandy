To run these graphical unit tests, from linux:
  cd automated_unit_tests_graphical
  ./run_tests.sh
  
Needs linux package imagemagick installing, to compare matrixBrandy screenshots to reference images.

It assumes the brandy executable is available as ../../brandy

Optional install: xvfb. Provides xvfb-run (X Virtual Framebuffer), which lets MatrixBrandy open a virtual SDL graphics window when running in headless environments like SSH sessions, Docker containers, or CI pipelines.

Ubuntu: sudo apt update && sudo apt install brandy imagemagick xvfb
Fedora: sudo dnf install ImageMagick xorg-x11-server-Xvfb
