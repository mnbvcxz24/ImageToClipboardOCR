# ImageToClipboardOCR

A small Windows desktop utility that captures a screenshot, lets you select a screen region, reads the selected area with OCR, and copies **numbers only** to the clipboard.

## How to use

1. Install **Python 3.11 or Python 3.12 (64-bit)** from [python.org](https://www.python.org/downloads/). During installation, include the **Python Launcher**.
2. Download this repository or clone it.
3. Double-click `RUN.bat`. It selects Python 3.12 when available, falls back to Python 3.11, checks pip, installs the required packages, and launches the app without a console window.
4. Click **START SELECTION**.
5. Drag a rectangle around the number(s) you want to copy. Press **Esc** to cancel.
6. Recognized numbers are copied to the clipboard. Paste them wherever you need them.

> Python 3.15 is not currently supported by the `rapidocr-onnxruntime` dependency. The launcher intentionally does not select Python 3.15.

## Requirements

- Windows
- Python 3.11 or 3.12
- Pillow
- RapidOCR ONNX Runtime
- NumPy

The first launch requires an internet connection so pip can install the Python packages and RapidOCR can obtain any required model files.

## Troubleshooting

The OCR app runs without a console window. If it fails to start, the launcher attempts to show an error dialog and saves diagnostic details to `error.log` in the application folder. Send that file when reporting a startup problem.

## Number-only output

The tool filters OCR text to numeric tokens, including optional minus/plus signs, decimal points, and comma-separated thousands (for example, `-123`, `45.67`, or `1,234.00`). Non-numeric labels and words are ignored. If multiple numbers are detected, they are copied on separate lines.

## Privacy

The screenshot and crop are processed locally by the application. The script does not connect to a spreadsheet, submit OCR text to a web service, or automatically paste anything. The recognized numbers are placed on your local clipboard only.

## Notes

- Crop tightly around the text for better recognition.
- OCR accuracy depends on image sharpness, contrast, font, and size.
- The current version captures the primary monitor.
