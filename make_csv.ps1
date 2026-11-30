Remove-Item "$pwd\batch*.csv" -ErrorAction SilentlyContinue
$prefix = "https://://githubusercontent.com"
$all = Get-ChildItem -Path "All_Pics" -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|png)$' } | Sort-Object Name
for ($i = 0; $i -lt $all.Count; $i += 100) {
    $num = [math]::Floor($i / 100) + 1
    $lines = @("img")
    $end = [math]::Min($i + 99, $all.Count - 1)
    foreach ($f in $all[$i..$end]) {
        $lines += ($prefix + $f.Name)
    }
    [System.IO.File]::WriteAllLines("$pwd\batch$num.csv", $lines, [System.Text.UTF8Encoding]::new($false))
}
Get-Content "$pwd\batch1.csv" -TotalCount 4

