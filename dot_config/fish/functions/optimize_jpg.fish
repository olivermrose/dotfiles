function optimize_jpg --description 'Strip and recompress JPEGs in place'
    magick mogrify -strip -interlace Plane -quality 92 -sampling-factor 4:2:0 $argv
end
