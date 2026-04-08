# FYP-SYY-06

An iOS Swift application for **badminton shuttlecock trajectory analysis**.

This project focuses on video-based shuttle tracking and shot-analysis workflows for badminton match or practice footage.

## Main Workflow

The current recommended workflow is a **single-camera 6-point calibration pipeline**:

1. Import or record a badminton video.
2. Calibrate the court with **BL / BR / TR / TL / Net-L / Net-R**.
3. Run single-camera shot analysis.
4. Review the result on **Camera A**.

## Dual Camera Assisted Analysis

The project also includes a **Dual Camera Assisted Analysis** mode.

In this mode:
- **Camera A** is the main source for segmentation, review, and shot labels.
- **Camera B** is used as an assistant source for false-positive rejection, short-gap recovery, and confidence improvement.
- Stereo 3D points are treated as a support signal instead of the main decision source.

This design improves robustness while avoiding over-reliance on unstable short-baseline phone stereo depth at badminton-court distances.

## Project Structure

- `FYP-SYY-06/` — Swift source files and app assets
- `FYP-SYY-06.xcodeproj/` — Xcode project file
- `README.md` — project overview and setup notes
- `.gitignore` — ignores macOS/Xcode-generated files

## Requirements

- macOS
- Xcode
- Swift
- iPhone or simulator for testing

## How to Open the Project

1. Extract the ZIP file.
2. Open `FYP-SYY-06.xcodeproj` in Xcode.
3. Build and run the app from Xcode.

## GitHub Repository

After uploading this project to GitHub, place your repository link here:

**Repository URL:** `https://github.com/<your-username>/FYP-SYY-06`

You can later replace it with your real link, for example:

`https://github.com/kylekan229/FYP-SYY-06`

## Suggested Steps to Upload to GitHub

```bash
# go into the extracted project folder
cd "/path/to/FYP-SYY-06"

# initialize git
git init

# set your git identity if needed
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"

# add files and commit
git add .
git commit -m "Initial commit"

# rename branch to main
git branch -M main

# connect your GitHub repo
git remote add origin https://github.com/<your-username>/FYP-SYY-06.git

# upload to GitHub
git push -u origin main
```

## Notes for Final Report

For your final report, you can include:
- the **GitHub repository URL**
- a short description of the project purpose
- screenshots of the repository page if required by your professor

## Author

Kyle Kan
