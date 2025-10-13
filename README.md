# imgtool

A powerful command-line image processing tool built with ImageMagick for quick image operations like resizing, compression, and analysis.

[![GitHub](https://img.shields.io/badge/GitHub-Repository-blue?style=flat&logo=github)](https://github.com/yourusername/imgtool)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 📋 Table of Contents

- [Features](#-features)
- [Requirements](#-requirements)
- [Installation](#️-installation)
- [Usage](#-usage)
- [Examples](#-examples)
- [Command Reference](#-command-reference)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)

## 🚀 Features

- **📏 Dimension Analysis**: Get image dimensions quickly
- **🔄 Resize Images**: Resize images with automatic aspect ratio preservation
- **🗜️ Compress Images**: Reduce file size with quality control
- **🎯 Combined Operations**: Resize and compress in one command
- **📊 File Size Reporting**: See before/after file sizes with percentage reduction
- **💾 Overwrite Support**: Option to overwrite original files
- **📁 Output Directory Control**: Specify custom output locations

## ⚡ Quick Start

```bash
# Clone and install
git clone https://github.com/yourusername/imgtool.git
cd imgtool
chmod +x install-imgtool.sh
./install-imgtool.sh

# Use immediately
imgtool --dimensions photo.jpg
imgtool --compress photo.jpg 85
```

## 📋 Requirements

- **ImageMagick**: Required for image processing operations
- **Bash**: Compatible with bash shell (macOS/Linux)

### Installing ImageMagick

**macOS (using Homebrew):**

```bash
brew install imagemagick
```

**Ubuntu/Debian:**

```bash
sudo apt-get install imagemagick
```

**CentOS/RHEL:**

```bash
sudo yum install ImageMagick
```

## 🛠️ Installation

### Quick Install (Recommended)

1. **Clone the repository:**

   ```bash
   git clone https://github.com/yourusername/imgtool.git
   cd imgtool
   ```

2. **Run the installer:**
   ```bash
   chmod +x install-imgtool.sh
   ./install-imgtool.sh
   ```

The installer will:

- ✅ Check if ImageMagick is installed
- 📁 Create `~/bin` directory if needed
- 🔧 Install imgtool to `~/bin/imgtool`
- 📎 Add `~/bin` to your PATH (if not already there)
- 🎉 Make `imgtool` available globally

### Manual Installation

If you prefer manual installation:

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/imgtool.git
   cd imgtool
   ```
2. **Make it executable:**
   ```bash
   chmod +x imgtool.sh
   ```
3. **Install globally** (choose one):

   ```bash
   # Install to system-wide location
   sudo cp imgtool.sh /usr/local/bin/imgtool

   # Or install to your user bin directory
   cp imgtool.sh ~/bin/imgtool
   ```

## 📖 Usage

### Basic Commands

#### Get Image Dimensions

```bash
imgtool --dimensions photo.jpg
```

**Output:** `📏 Dimensions of photo.jpg: 1920x1080`

#### Resize Image (Creates new file)

```bash
imgtool --resize-in-place photo.jpg 1200
```

**Creates:** `photo_resized.jpg` with max width of 1200px

#### Compress Image (Creates new file)

```bash
imgtool --compress photo.jpg 85
```

**Creates:** `photo_compressed.jpg` with 85% quality

#### Resize and Compress (Creates new file)

```bash
imgtool --resize-compress photo.jpg 1200 85 ./output
```

**Creates:** `./output/photo_resized_compressed.jpg`

### Advanced Options

#### Overwrite Original Files

```bash
# Overwrite original with resized version
imgtool --resize-in-place photo.jpg 1200 --overwrite

# Overwrite original with compressed version
imgtool --compress photo.jpg 85 --overwrite

# Overwrite original with resized+compressed version
imgtool --resize-compress photo.jpg 1200 85 ./output --overwrite
```

## 📊 File Size Reporting

Both compression commands now show detailed file size information:

```bash
imgtool --compress large-photo.jpg 50
```

**Output:**

```
🗜️ Compressing large-photo.jpg → large-photo_compressed.jpg (quality: 50)
✅ Done: large-photo_compressed.jpg
📊 File size: 2.5MiB → 1.2MiB
💾 Size reduction: 1.3MiB (52%)
```

## 🎯 Examples

### Batch Processing

```bash
# Compress all JPG files in current directory
for file in *.jpg; do
    imgtool --compress "$file" 80
done
```

### Create Web-Optimized Images

```bash
# Resize and compress for web use
imgtool --resize-compress photo.jpg 800 75 ./web-images
```

### Quick Analysis

```bash
# Check dimensions of multiple images
for file in *.png; do
    imgtool --dimensions "$file"
done
```

## 🔧 Command Reference

| Command             | Description          | Parameters                                                 |
| ------------------- | -------------------- | ---------------------------------------------------------- |
| `--dimensions`      | Get image dimensions | `<image>`                                                  |
| `--resize-in-place` | Resize image         | `<image> <max_width> [--overwrite]`                        |
| `--compress`        | Compress image       | `<image> <quality> [--overwrite]`                          |
| `--resize-compress` | Resize and compress  | `<image> <max_width> <quality> <output_dir> [--overwrite]` |

### Parameter Details

- **`<image>`**: Path to input image file
- **`<max_width>`**: Maximum width in pixels (height scales proportionally)
- **`<quality>`**: JPEG quality (1-100, higher = better quality)
- **`<output_dir>`**: Directory for output files
- **`--overwrite`**: Optional flag to overwrite original file

## 🐛 Troubleshooting

### Common Issues

**"magick: command not found"**

- Install ImageMagick (see Requirements section)

**"Permission denied"**

- Make script executable: `chmod +x imgtool.sh`

**"stat: command not found"**

- This is a core Unix command and should be available on all systems

**"Permission denied" when running installer**

- Make the installer executable: `chmod +x install-imgtool.sh`

### Quality Guidelines

- **90-100**: High quality, minimal compression
- **80-89**: Good quality, moderate compression
- **60-79**: Medium quality, significant compression
- **Below 60**: Low quality, maximum compression

## 🤝 Contributing

We welcome contributions! Here's how you can help:

1. **🐛 Report Issues**: Found a bug? [Open an issue](https://github.com/yourusername/imgtool/issues)
2. **💡 Suggest Features**: Have an idea? [Create a feature request](https://github.com/yourusername/imgtool/issues)
3. **🔧 Submit Pull Requests**:
   - Fork the repository
   - Create a feature branch (`git checkout -b feature/amazing-feature`)
   - Commit your changes (`git commit -m 'Add amazing feature'`)
   - Push to the branch (`git push origin feature/amazing-feature`)
   - Open a Pull Request

### Development Setup

```bash
git clone https://github.com/yourusername/imgtool.git
cd imgtool
# Make changes and test locally
./imgtool.sh --dimensions test-image.jpg
```


## Author

Created by Kevin Kane of [10xDev](https://10xdev.io)

## 📄 License

This project is open source and available under the MIT License.
