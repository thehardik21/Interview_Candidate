



# Comprehensive Interview Analysis System

This project focuses on analyzing interview candidates by performing facial emotion recognition, audio transcription, sentiment analysis, and MBTI assessment. The system generates a comprehensive report based on these analyses.

## Project Description

The Comprehensive Interview Analysis System leverages advanced machine learning and natural language processing techniques to evaluate interview candidates. The system processes video input, extracts audio, transcribes speech to text, analyzes facial emotions, performs sentiment analysis on the transcribed text, and determines the MBTI personality type of the candidate. Finally, it generates a detailed report of the analysis.

## Features

- **Facial Emotion Recognition**: Analyzes facial expressions to determine the candidate's emotions during the interview.
- **Audio Transcription**: Converts the audio from the interview video into text.
- **Sentiment Analysis**: Analyzes the sentiment of the transcribed text to evaluate the candidate's responses.
- **MBTI Assessment**: Determines the candidate's MBTI personality type based on their responses.
- **Report Generation**: Compiles the results of all analyses into a comprehensive report.

  ##
## Structure
The project directory is organized as follows:
  - `main.py`: Main script for training the predictive model.
  - `requirements.txt`: List of required Python libraries.
  - `generate_reportss.py`: Script for generating a comprehensive report from the analysis.
  - `mbti_info.csv`: CSV file containing MBTI information and mappings.
  - `mbti_1.csv`: Script for determining the MBTI personality type of candidates.
  -   Download mbti_1.csv ->  https://www.kaggle.com/datasets/datasnaek/mbti-type

  - `competency_data.csv`: CSV file containing data related to candidate competencies.
  - After running main.py Analysis_report.html will be generated.
  ## Getting started (installing Python and dependencies)

  1. Install Python 3.8+ (recommended). On Windows, download the installer from https://www.python.org/ and make sure to check "Add Python to PATH" during install. Alternatively you can use the `py` launcher which is commonly installed on Windows.

  2. Create and activate a virtual environment (recommended):

     - Windows (PowerShell):

       ```powershell
       py -3 -m venv .venv
       .\.venv\Scripts\Activate.ps1
       ```

     - macOS / Linux / WSL:

       ```bash
       python3 -m venv .venv
       source .venv/bin/activate
       ```

  3. Install dependencies:

     ```bash
     python -m pip install -r requirements.txt
     ```

  4. Run the project (Windows / cross-platform helpers included):

     - Recommended (Windows):

       ```powershell
       .\start.bat
       ```

     - POSIX systems / WSL / macOS:

       ```bash
       ./run.sh
       ```

  Troubleshooting: If running `python main.py` shows "Python was not found", it means Python is not installed or not available in PATH. On Windows either install Python and enable "Add Python to PATH" or run with the `py` launcher (example: `py -3 main.py`). See the Windows App execution aliases in Settings if the store shortcut blocks direct python.

  ## Install FFmpeg automatically (Windows)

  This project uses MoviePy and pydub which require ffmpeg. If `ffmpeg` is missing on your system you can try the bundled installer script for Windows.

  1. Open PowerShell (Admin recommended).
  2. From the project root run (PowerShell):

  ```powershell
  .\install-ffmpeg.ps1
  ```

  The script will try `winget` first, then `choco`, and finally falls back to downloading a static build into `C:\tools\ffmpeg` and adds the `bin` folder to your PATH for the current session.

  If you prefer manual installation, download an FFmpeg build from https://ffmpeg.org/download.html and add the extracted `bin` folder to your PATH.
    

#starting by Ayush
in command prompt    1.  .\.venv\Scripts\activate
                     2.   python main.py
