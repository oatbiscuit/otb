# otb
oatbiscuit's toolbox for photo library and file management

## why otb?
- **Lightweight**: approximately 1200 lines of POSIX shell
- **Non-destructive**: metadata in XMP sidecars, originals untouched
- **Composable**: works with standard Unix tools
- **Photo-aware**: EXIF-aware import, XMP tags/ratings
- **General-purpose**: `import`, `dupes`, and `audit` work on any file type

## features
- import photos with date based organisation
- tag and rate images with XMP sidecars
- find and delete duplicates (based on file hash)
- verify library integrity

## dependencies
- `b3sum`: BLAKE3 hashing
- `exiftool`: metadata

## examples
```sh
# Import the contents of a mounted camera:
otb import /media/camera/DCIM

# Import using a custom template:
otb --template '%Y/%m/%d' import ~/incoming

# Add and remove tags across a directory tree:
otb tag -r -a vacation -a 2026 -d draft ~/Pictures

# Rate all images in a folder:
otb rate -r -u ~/Pictures/2026

# Find and delete duplicates interactively:
otb dupes --delete

# Audit the library and repair the checksum database:
otb audit --fix --add
```

## configuration
otb reads its config from `~/.config/otb/config` (XDG-compliant).

```sh
# opens the config in $EDITOR:
otb config
```

## data files
otb stores its data in XDG-compliant locations:

- `~/.config/otb/config`: configuration
- `~/.local/share/otb/checksums`: file hashes
- `~/.local/share/otb/metadata`: tag/rating cache

## installation
### manual install
```sh
# Clone the repository or download the script
git clone https://github.com/oatbiscuit/otb.git
cd otb

make install
```

### verify installation
```sh
otb --version
# should output:
-> otb 0.2.5
-> Copyright (c) 2026 oatbiscuit
-> License GPL-3.0-or-later
```

### uninstallation
```sh
make uninstall
```

## license
GPL-3.0-or-later. See [COPYING](https://github.com/oatbiscuit/otb/blob/main/COPYING) for details.
