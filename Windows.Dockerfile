# Note: Windows containers require the host to be running Windows and Docker set to "Windows Containers" mode.
# The base image version (e.g., ltsc2022) should ideally match your Windows host OS version.
FROM mcr.microsoft.com/windows/servercore:ltsc2022

# Install any basic utilities if needed, or keep it barebones.
# PowerShell is included by default in servercore.

# Keep the container running
CMD ["ping", "-t", "localhost"]
