#!/bin/bash
# Fast script to create an HTML gallery of all .svg files in a specified directory.

# Check for argument
if [ -z "$1" ]; then
    echo "Usage: $0 <directory_path>"
    exit 1
fi

target_dir="$1"

# Verify that the directory exists
if [ ! -d "$target_dir" ]; then
    echo "Error: '$target_dir' is not a valid directory."
    exit 1
fi

output_file="$target_dir/_svg-index.html"

# Delete existing gallery file if it exists
if [ -f "$output_file" ]; then
    rm "$output_file"
    echo "Removed existing $output_file"
fi

# Start the HTML template (stored in a variable)
html_content=$(cat <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SVG Index</title>
    <style>
        body {
            font-family: monospace;
            background: #f5f5f5;
            color: #333;
            text-align: center;
        }
        .gallery {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin: 20px;
        }
        .gallery-item {
            background: white;
            border: 1px solid #ccc;
        }
		.gallery-item > div {
			padding: 10px;
			margin-bottom: 10px;
			border-bottom: 1px solid #ccc;
		}
		img {
			max-width: 75px;
			max-height: 75px;
			height: auto;
			width: 100%;
			display: inline-block;
			margin-bottom: 10px;
		}
    </style>
</head>
<body>
    <h1>SVG Index</h1>
    <div class="gallery">
EOF
)

# Collect all <img> elements in a single variable
shopt -s nullglob
img_html=""
for svg in "$target_dir"/*.svg; do
    if [[ -f "$svg" ]]; then
        filename=$(basename "$svg")
        img_html+="        <div class=\"gallery-item\"><div>$filename</div><img src=\"$filename\" alt=\"$filename\"></div>\n"
    fi
done
shopt -u nullglob

# Append the images and close HTML
html_content+=$'\n'"$img_html"
html_content+=$'\n'"    </div>
</body>
</html>"

# Write everything at once
echo -e "$html_content" > "$output_file"

echo "Gallery created: $output_file"