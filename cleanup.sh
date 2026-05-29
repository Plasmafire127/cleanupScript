#!/bin/zsh

#script to organize the current directory. Moves everything into a single folder with organized subfolders

#ensure the directories exist:
mkdir -p "$HOME/Desktop/folders/pdfs"
mkdir -p "$HOME/Desktop/folders/texts"
mkdir -p "$HOME/Desktop/folders/videos"
mkdir -p "$HOME/Desktop/folders/images"
mkdir -p "$HOME/Desktop/folders/presentations"
mkdir -p "$HOME/Desktop/folders/unsorted"

for filename in *; do
	dest="$HOME/Desktop/folders"

	#skip folders
	if [[ -d "$filename" ]]; then
		continue
	fi
		
	if [[ "$filename" =~ \.pdf$ ]]; then
		dest="${dest}/pdfs"
	elif [[ "$filename" =~ \.txt$ ]]; then
		dest="${dest}/texts"
	elif [[ "$filename" =~ \.mov$ || "$filename" =~ \.mp4$ ]]; then
		dest="${dest}/videos"
	elif [[ "$filename" =~ \.png$ || "$filename" =~ \.jpeg$ || "$filename" =~ \.jpg$ ]]; then
		dest="${dest}/images"
	elif [[ "$filename" =~ \.pptx$ ]]; then
		dest="${dest}/presentations"
	else
		dest="${dest}/unsorted"
	fi

	echo "moving $filename to $dest"
	mv "$filename" "$dest/"
	
done 
