# dpkgForTesting

This is just a basic helloworld type of Debian package one can build and use to test deployment tools to debian based systems (like Ubuntu).

I am writing up a blog entry on FleetDM and needed something

## File Structure

The workspace dpkgForTesting contains the following files:

- control: Package metadata defining Package: hello-fresh, Version: 1.0, Architecture: all, etc.
- postinst: Post-installation script ensuring /tmp/hello.txt contains 1.0.
- postrm: Post-removal script that cleans up /tmp/hello.txt when the package is uninstalled.
- hello.txt: The payload file containing 1.0 installed into /tmp/hello.txt.
- build_deb.sh: Executable bash script that packages everything into a .deb file using dpkg-deb --root-owner-group.
- dbpk_create.sh: Alias executable script pointing to build_deb.sh.

## How to Build the Package

Run either of the build scripts in your terminal:

```
  ./build_deb.sh
  # or
  ./dbpk_create.sh
```

e.g.
```
builder@bosgamerz9:~/Workspaces/dpkgForTesting$ ./build_deb.sh
=== Building Debian package 'hello-fresh' (v1.0) ===
dpkg-deb: building package 'hello-fresh' in '/home/builder/Workspaces/dpkgForTesting/hello-fresh_1.0_all.deb'.
==================================================
Successfully created Debian package:
  /home/builder/Workspaces/dpkgForTesting/hello-fresh_1.0_all.deb
==================================================
```

This generates hello-fresh_1.0_all.deb in the working directory.

## Verification

1. Inspect Package Contents:
```
  dpkg-deb -c hello-fresh_1.0_all.deb
  Output:
    drwxrwxr-x root/root         0 2026-08-21 07:44 ./
    drwxrwxr-x root/root         0 2026-08-21 07:44 ./tmp/
    -rw-r--r-- root/root         4 2026-08-21 07:44 ./tmp/hello.txt
```
2. Inspect Metadata:
```
 dpkg-deb -I hello-fresh_1.0_all.deb
```

3. Install Package Locally (Requires sudo):
```
    sudo dpkg -i hello-fresh_1.0_all.deb
    cat /tmp/hello.txt  # Prints: 1.0
```

## Continuous Integration & Releases

A GitHub Actions workflow ([build-and-release.yml](file:///.github/workflows/build-and-release.yml)) is configured in `.github/workflows/build-and-release.yml`:
- **Build & Artifact Upload**: Runs on pushes to `main`/`master`, pull requests, and manual triggers (`workflow_dispatch`), building the `.deb` package and publishing it as a GitHub Actions artifact (`hello-fresh-deb-package`).
- **Release Publishing**: Automatically creates a GitHub Release and attaches the `.deb` package whenever a version tag (e.g., `v1.0` or `v1.0.0`) is pushed to the repository.

