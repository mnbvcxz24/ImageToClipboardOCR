"""Start ImageToClipboardOCR without a console and record startup errors."""

import contextlib
import logging
from pathlib import Path
import runpy
import traceback

APP_DIR = Path(__file__).resolve().parent
APP_SCRIPT = APP_DIR / "image_to_clipboard_ocr.py"
LOG_FILE = APP_DIR / "error.log"


def main():
    logging.basicConfig(
        filename=str(LOG_FILE),
        level=logging.ERROR,
        format="%(asctime)s %(levelname)s %(message)s",
        encoding="utf-8",
    )

    try:
        # pythonw has no console; redirect output so diagnostics are not lost.
        with LOG_FILE.open("a", encoding="utf-8") as log:
            with contextlib.redirect_stdout(log), contextlib.redirect_stderr(log):
                runpy.run_path(str(APP_SCRIPT), run_name="__main__")
    except BaseException:
        error_text = traceback.format_exc()
        logging.error("ImageToClipboardOCR failed to start:\n%s", error_text)
        try:
            import tkinter as tk
            from tkinter import messagebox

            dialog = tk.Tk()
            dialog.withdraw()
            messagebox.showerror(
                "ImageToClipboardOCR - Startup Error",
                "The app could not start. Details were saved to error.log.\n\n"
                + error_text[-2500:],
                parent=dialog,
            )
            dialog.destroy()
        except Exception:
            # The log file remains available even if a dialog cannot be shown.
            pass


if __name__ == "__main__":
    main()
