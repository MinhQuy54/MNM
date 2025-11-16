checkSoNguyenTo() {
    local n=$1
    if [[ $n -lt 2 ]]; then
        echo "$n khong la so nguyen to"
        return
    fi
    if [[ $n -eq 2 || $n -eq 3 ]]; then
        echo "$n la so nguyen to"
        return
    fi
    if (( n % 2 == 0 || n % 3 == 0 )); then
        echo "$n khong la so nguyen to"
        return
    fi
    local i=6
    while (( i*i <= n )); do
        if (( n % (i - 1) == 0 || n % (i + 1) == 0 )); then
            echo "$n khong la so nguyen to"
            return
        fi
        ((i+=6))
    done
    echo "$n la so nguyen to"
    return
}
checkSoNguyenTo 3
checkSoNguyenTo 17
checkSoNguyenTo 44
