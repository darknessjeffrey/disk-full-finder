# disk-full-finder

## The problem
Your disk is full and you have no idea what is eating the space.

## What it does
Shows total disk usage, the 10 largest folders, and the 10 largest files under a directory (your home folder by default). With `--clean` it also safely frees space by clearing the thumbnail cache and the APT package cache.

## Requirements
- Linux
- `du`, `df`, `find` (pre-installed)

## Usage
```bash
chmod +x disk-full.sh
./disk-full.sh [directory] [--clean]
```

## Examples
```bash
./disk-full.sh
./disk-full.sh /var --clean
```

## License
MIT
