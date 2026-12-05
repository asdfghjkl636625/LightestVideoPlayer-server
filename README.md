# LightestVideoPlayer Server

A local HLS relay server for LightestVideoPlayer.

Memory usage remains at 10 MB even while streaming.

It returns the YouTube HLS master m3u8 URL. Even if the video and audio are separated, it processes the EXT-X-MEDIA header from the hls.js master as-is.


## Requirements

- Python

https://www.python.org/downloads/
- yt-dlp
```bash
pip install -U yt-dlp
```

## Usage

```bash
python lvp_server.py
```

```bash
python lvp_server.py --port 8765
```

## Auto-Start on Windows

1. Keep `start_lvp_server.vbs` and `lvp_server.py` in the same folder.
2. Right-click `start_lvp_server.vbs` and choose **Create shortcut** (on Windows 11: **Show more options** → **Create shortcut**).
3. Press `Win + R`, enter `shell:startup`, and press Enter.
4. Move the shortcut into the opened Startup folder.

Place the **shortcut**, not the `.vbs` file itself, in the Startup folder. The script looks for `lvp_server.py` next to its own location, so copying the `.vbs` there would break it.
