All images in this folder are the output of MatrixBrandy.
Images were saved from matrix brandy using "*SCREENSAVE out.bmp", and then converted to png format using  (needs  ImageMagick installing):

  convert out.bmp -strip reference.png

And, to convert all .bmp files in a loop, use:

for f in *.bmp; do
    [ -e "$f" ] || continue
    convert "$f" -strip "${f%.bmp}.png"
done
