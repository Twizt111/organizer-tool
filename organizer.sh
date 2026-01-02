#!/bin/bash

img_dir="images"
doc_dir="documents"

#Цвета
GREEN='\e[32m'
YELLOW='\e[33m'
RESET='\e[0m'
RED='\e[31m'

#Создание директории images, если она отсутсвует
if [ ! -d "$img_dir" ]; then
    echo -e "${RED}Directory $img_dir not found.${RESET} Creating..."
    mkdir "$img_dir"
else
    echo -e "${GREEN}Directory was found! Skipping creating"
fi

#Создание директории documents, если она отсутствуют
if [ ! -d "$doc_dir" ]; then
    echo -e "${RED}Directory $doc_dir not found.${RESET} Creating..."
    mkdir "$doc_dir"
else
    echo -e "${GREEN}Directory was found! Skipping creating"
fi

#Ищем файлы в нашей текущей папке
find . -maxdepth 1 \( -name "*.jpg" -o -name "*.png" -o -name "*.pdf" -o -name "*.txt" \) | while read -r file; do

    #Пропуск файла README.txt если он есть
    if [[ "$file" == *"/README.txt"* ]]; then
        echo -e "${YELLOW}Skipping file $file"
        continue
    fi

    #Поиск нужных файлов и перемещение их в соответсвующие директории
    if [[ "$file" == *.jpg ]] || [[ "$file" == *.png ]]; then
        echo -e "${GREEN}Moving .png and .jpg files to directory $img_dir"
        mv "$file" "$img_dir/"
    elif [[ "$file" == *.pdf ]] || [[ "$file" == *.txt ]]; then
        echo -e "${GREEN}Moving .pdf and .txt files to directory $doc_dir"
        mv "$file" "$doc_dir/"
    fi
done

echo -e "${GREEN}All moved successfully!${RESET}"