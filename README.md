# __Part A: Setting up__
## 1. Start a VS Code session at OSC in the folder /fs/ess/PAS2880/users/$USER. Create a new dir for this assignment, /fs/ess/PAS2880/users/$USER/GA3, and switch to that folder in VS Code using the "Open Folder" option. This should be your working dir for the entire assignment.

I used the following command:
   ```bash
   mkdir GA3
   ls
   ```
The output was:
   ```bash
fs  GA2  GA3  garrigos-data  git.notes.md  week02  week03  week04  week05  week06
```
## 2.Inside dir GA3, create a README.md file and open it in the VS Code editor. Use this file throughout the assigment to add your answers.
I used the following command:
   ```bash
   cd GA3
   touch README.md
   ls
   ```
The output was:
   ```bash
   README.md
   ```
   ## 3.Inside dir GA3, also create dirs data, scripts and results. This time, we’ll make your dir self-contained, like a typical situation for a research project, by copying some data into it:
I used the following command:
  ```bash
   mkdir data scripts results
   cp -v ../garrigos-data/fastq/ERR10802863* data/
   cp -v ../garrigos-data/meta/metadata.tsv data/
   tree
   ```
The output was:
   ```bash
.
 data
  ERR10802863_R1.fastq.gz
  ERR10802863_R2.fastq.gz
   metadata.tsv
 README.md
 results
 scripts

3 directories, 4 files
```
## 4.Initialize a Git repository. Commit to the repo throughout the assignment as you see fit, but at least once for each "Part" of this assignment. Use and commit a .gitignore file as you see fit.
I used the following command:
  ```bash
   git init

   echo "data/" > .gitignore
   "*~" >> .gitignore
   cat .gitignore

   git add .gitignore
   git commit -m "Add a gitignore file"
```
The output was:
```bash
Initialized empty Git repository in /fs/ess/PAS2880/users/dengyaxin1156/GA3/.git/

data/
*~

[main (root-commit) 77f5788] Add a gitignore file
 1 file changed, 2 insertions(+)
 create mode 100644 .gitignore
 ```
# __Part B: Running two scripts__
## 5.Save the script below as scripts/echo.sh. Look at the below three commands to run the script, and describe what you expect to be the output and why. Then, test the commands and if any output was not as expected, reconcile the differences.
I used the following command:
  ```bash
touch scripts/echo.sh
bash scripts/echo.sh Oct07 Oct08
```
The output was:
```bash
Oct07
Oct08
scripts/echo.sh: line 6: $3: unbound variable
```
The reason is that $3 has not been given any value.

Then I used the following command:
```bash
  bash scripts/echo.sh Oct07 Oct08 Oct09 Oct10
```
The output was:
```bash
Oct07
Oct08
Oct09
Finished
```
In Bash, I can pass more arguments than the script uses. Unused arguments are still assigned to positional variables.

I used the following command:
```bash
bash scripts/echo.sh Oct07 Oct08 "Oct09 Oct10"
```
The output was:
```bash
Oct07
Oct08
Oct09 Oct10
Finished
```
## 6.Save the script below as scripts/concat.sh. Run it to concatenate the two FASTQ files you copied to data/ earlier. (Input files can remain compressed and therefore, so will the output file be.)
I used the following command:
```bash
bash scripts/concat.sh data/ERR10802863_R1.fastq.gz data/ERR10802863_R2.fastq.gz results/ERR10802863_R1_R2.fastq.gz
```
The output was:
```bash
-rw-rw----+ 1 dengyaxin1156 PAS2880 21M Oct  3 12:31 data/ERR10802863_R1.fastq.gz
-rw-rw----+ 1 dengyaxin1156 PAS2880 22M Oct  3 12:31 data/ERR10802863_R2.fastq.gz
-rw-rw----+ 1 dengyaxin1156 PAS2880 42M Oct  3 15:34 results/ERR10802863_R1_R2.fastq.gz
```
# __Part C: A shell script that prints a specific line__

## 7.Write a shell script scripts/printline.sh that accepts two arguments, a file path and a line number, in order to print (not store in a file) the requested line from the specified file. Don’t make the script print anything other than the requested line from the file, and make sure to include the discussed best-practice header lines.
I used the following command:
```bash
touch scripts/printline.sh
```
The commands in scripts/printline.sh are as follows:
```
#!/bin/bash
set -euo pipefail

file_pathway="$1"
line_number="$2"

head -n "$line_number" "$file_pathway" | tail -n 1
```

## 8.Test your script twice by making it print two different lines from garrigos-data/meta/metadata.tsv. In one of these tests, redirect the script’s output to an appropriately named file in results.
I used the following command:
```bash
bash scripts/printline.sh ../garrigos-data/meta/metadata.tsv 14
```
The output was:
```bash
ERR10802864     24hpi   cathemerium
```
Then I used the following command:
```bash
bash scripts/printline.sh data/metadata.tsv 18 > results/metadata_line18.txt
```
When I click on this file "results/metadata_line18.txt", it shows as follows:
```bash
ERR10802869	24hpi	control
```
## 9.Run a final test but now:

First, store the file name (just metadata.tsv) in one variable and the line number you chose in another.
Then, use these two variables as the arguments that you give to the script.
Finally, redirect the script’s output to a file in results whose name includes both the file name and the line number. But instead of simply typing the literal output file name, use the two variables you created again, now to "build" the output file name programmatically. The output file name should not include any spaces.

 I used the following command:
```bash
filename="metadata.tsv"
linenumber=14
head -n "$linenumber" "data/$filename" | tail -n 1 > results/"${filename}_line${linenumber}.txt"
```
The output was:
```
The output file is named: metadata.tsv_line14.txt.
The content in the file is: ERR10802864 24hpi cathemerium
, which is exactly the same as line 14 in the previous question.
```
# __Part D: Containers__
## 10.Go to https://seqera.io/containers and find a container image for the program (default, i.e. latest, version). Back in VS Code, test-run the container with the command trim_galore -v.
I used the following command:
```bash
apptainer exec oras://community.wave.seqera.io/library/trim-galore:0.6.10--bc38c9238980c80e trim_galore -v
```
The output was:
```
INFO:    Downloading oras image
465.8MiB / 465.8MiB  100 % 87.8 MiB/s 0s
INFO:    gocryptfs not found, will not be able to use gocryptfs

Quality-/Adapter-/RRBS-/Speciality-Trimming
[powered by Cutadapt]
version 0.6.10
Last update: 02 02 2023
```
## 11.It turns out that your collaborator has been using an older version of Trim-Galore to trim other FASTQ files in the same project, so you decide that it will be best if you use that same version as well. Find a container for Trim-Galore version 0.5.0 and test-run it with the same command as above. Are the versions printed in both cases as expected?

I used the following command:
```bash
apptainer exec oras://community.wave.seqera.io/library/trim-galore:0.5.0--hash trim_galore -v
```
The output was:
```
INFO:    Downloading oras image
465.8MiB / 465.8MiB [=====================================================] 100 % 87.8 MiB/s 0s
INFO:    gocryptfs not found, will not be able to use gocryptfs

 Quality-/Adapter-/RRBS-/Speciality-Trimming
[powered by Cutadapt]
version 0.6.10

Last update: 02 02 2023

[dengyaxin1156@p0220 GA3]$ apptainer exec oras://community.wave.seqera.io/library/trim-galore:0.5.0--hash trim_galore -v
FATAL:   Unable to handle oras://community.wave.seqera.io/library/trim-galore:0.5.0--hash uri: failed to get checksum for oras://community.wave.seqera.io/library/trim-galore:0.5.0--hash: GET https://community.wave.seqera.io/v2/library/trim-galore/manifests/0.5.0--hash: MANIFEST_UNKNOWN: manifest unknown; map[Tag:0.5.0--hash]
[dengyaxin1156@p0220 GA3]$ 
```
Trim-Galore version 0.6.10 is present, but this version was not available on Seqera Containers, so the command failed with a MANIFEST_UNKNOWN error.
# __Part E: Modules and Pandoc__
## 12.See if Pandoc is available at OSC prior to loading anything, and if so, which version, by running pandoc -v. Then, search the internet to check if that Pandoc version is the most recent one.
I used the following command:
```bash
pandoc -v
```
The output was:
```
pandoc 2.14.0.3
```
The system default Pandoc version is pandoc/2.14.0.3, which is not the latest 
Then I searched for available Pandoc modules. 

Then I used the following command:
```bash
module spider pandoc
```
The output was:
```
pandoc/2.19.2
pandoc/3.6.4
```
The latest version is pandoc/3.6.4
## 13.Check what other versions of Pandoc are available in OSC Lmod modules, and load the module with the most recent available Pandoc version.
I used the following command:
```bash
module load pandoc/3.6.4
pandoc -v
```
The output was:
```
pandoc 3.6.4
Features: +server +lua
Scripting engine: Lua 5.4
User data directory: /users/PAS2880/dengyaxin1156/.local/share/pandoc
Copyright (C) 2006-2024 John MacFarlane. Web: https://pandoc.org
This is free software; see the source for copying conditions. There is no
warranty, not even for merchantability or fitness for a particular purpose.
```
## 14.Use the below Pandoc command to create a PDF of your README.md, and check whether the PDF file is there.
I used the following command:
```bash
pandoc -o README.pdf README.md
ls -lh README.pdf
```
The output was:
```
-rw-rw----+ 1 dengyaxin1156 PAS2880 179K Oct  3 17:12 README.pdf
```
To view PDF files in VS Code, you’ll first need to install a VS Code extension. Install the extension “Papyrus PDF Preview”, and take a look at your PDF. Then, download the PDF file to your computer and also take a look at it there.
## 15. To view PDF files in VS Code, you’ll first need to install a VS Code extension. Install the extension “Papyrus PDF Preview”, and take a look at your PDF. Then, download the PDF file to your computer and also take a look at it there.
I have installed the "Papyrus PDF Preview" extension, right clicked on the pdf.
## 16.Does everything in the rendered PDF look OK? Or did you make formatting errors, or did anything else not render as expected? If so, update your Markdown file, rerender the PDF, and check again.

At first the PDF was not rendered, but later I found that it was because two quotation marks were full-width characters. After changing them to half-width characters, the PDF was successfully rendered.
# __Part F: Publish your repo on Github__
## 17.Create a repository on GitHub, connect it to your local repo, and push your local repo to GitHub.
I used the following command:
```bash
git remote add origin git@github.com:Yaxin-Deng/GA3-dengyaxin1156.git

git push -u origin main
```
The output was:
```
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Writing objects: 100% (3/3), 238 bytes | 238.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
To github.com:Yaxin-Deng/GA3-dengyaxin1156.git
* [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
```
