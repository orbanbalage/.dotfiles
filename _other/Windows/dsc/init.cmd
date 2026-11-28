:: https://devblogs.microsoft.com/powershell/get-started-with-dsc-v3/
winget search DesiredStateConfiguration
winget install --id <insert-package-id> --source msstore

:: https://learn.microsoft.com/en-us/powershell/dsc/reference/cli/config/set
dsc config set --what-if --file ./sample-configuration.dsc.yaml
