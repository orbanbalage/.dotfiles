REM robocopy <source> <destination>
REM F: == My Passport (WD Unlocker needed)
REM D: == WD MIRROR
Robocopy.exe "F:\" "D:\" /E /ZB /MT:8 /R:3 /W:5 /log+:Robocopy.log /tee