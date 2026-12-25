# Connect IQ container

A debian-based Docker image containing the Garmin Connect IQ SDK and corresponding device files for building, testing, and documenting watch faces, apps, and barrels.

## Usage

### Building the image
You can build the image yourself using Docker.
#### Linux:
```bash
export GARMIN_USERNAME="<YOUR_USERNAME>"
export GARMIN_PASSWORD="<YOUR_PASSWORD>"
docker build -t connectiq-container \
    --secret id=garmin_username,env=GARMIN_USERNAME \
    --secret id=garmin_password,env=GARMIN_PASSWORD \
    .
```
#### PowerShell:
```powershell
$env:GARMIN_USERNAME="<YOUR_USERNAME>"
$env:GARMIN_PASSWORD="<YOUR_PASSWORD>"
docker build -t connectiq-container `
    --secret id=garmin_username,env=GARMIN_USERNAME `
    --secret id=garmin_password,env=GARMIN_PASSWORD `
    .
```

### Using the container
The container can be used to build barrels and generate documentation.
#### Building a barrel
```bash
docker run --rm \
    -v "<PATH_TO_BARREL>:/work" \
    -w /work \
    connectiq-container \
    barrelbuild -f monkey.jungle -o "bin/<YOUR_BARREL>.barrel"
```
#### Build documentation:
```bash
docker run --rm \
     -v "<PATH_TO_BARREL>:/work" \
     -w /work \
     connectiq-container \
     /bin/bash -c "find source -type f -name '*.mc' -exec monkeydoc -f /connectiq/bin/api.mir -j monkey.jungle -o ./docs-artifact {} +"
```

## Acknowledgements

- The Connect IQ SDK and device configuration files are fetched using the [connect-iq-sdk-manager](https://github.com/lindell/connect-iq-sdk-manager-cli/tree/master).
- This container is inspired by the [ConnectIQ Test container](https://github.com/matco/connectiq-tester/tree/master) and the [ConnectIQ tool container](https://github.com/blackshadev/garmin-connectiq-tools).
