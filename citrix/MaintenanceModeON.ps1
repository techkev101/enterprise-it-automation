# Import CSV with MachineName column
$machines = Import-Csv -Path "D:\Kevin\vdis.csv"

foreach ($m in $machines) {
    $name = $m.MachineName

    Write-Host "Enabling maintenance mode on $name..."

    Get-BrokerMachine -MachineName $name |
        Set-BrokerMachineMaintenanceMode -MaintenanceMode $true
}
