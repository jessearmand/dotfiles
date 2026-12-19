# Extract one representative advisory per invocation for Notification Center.
# The report retains the full auditor output, including dependency paths.
BEGIN { rank["critical"]=4; rank["high"]=3; rank["moderate"]=2; rank["low"]=1 }
manager == "bun" {
    if (/^[^ ]+@[^ ]/) { pkg=$1; sub(/@[^@]*$/, "", pkg) }
    if (/^  (critical|high|moderate|low): /) {
        level=$1
        sub(/:$/, "", level)
        if (rank[level] > best) {
            best=rank[level]
            title=$0
            sub(/^  [^ ]+ /, "", title)
            sub(/ - https:.*/, "", title)
            if (index(title, pkg) != 1) title=pkg " " title
            result="Bun package • " level " • " title
        }
    }
}
manager == "npm" {
    if (/^[^ ]+  +/) { pkg=$1; level=""; first=0 }
    if (/^Severity:/) level=$2
    if (/ - https:.*GHSA-/ && !result) {
        title=$0
        sub(/ - https:.*/, "", title)
        first=1
        result=(pkg=="npm" ? "npm manager" : "npm package " pkg) " • " level " • " title
    }
}
manager == "npm" && first && /node_modules\/npm\/node_modules\// {
    sub(/^npm package /, "npm manager dependency ", result)
}
manager == "cargo" && /^Crate:/ { pkg=$2 }
manager == "cargo" && /^Title:/ { sub(/^Title: +/, ""); result="Cargo crate " pkg " • " $0 }
(manager == "pnpm" || manager == "yarn") {
    if (/critical|high|moderate|low/ && /│/ && !title) {
        title=$0
        gsub(/ *│ */, " ", title)
    }
    if (/Package *│/) { sub(/^.*Package *│ */, ""); sub(/ *│.*$/, ""); pkg=$0 }
    if (/GHSA-|[1-9][0-9]* vulnerabilit/ && !result) result=manager " package " pkg " • " title
}
END { if (result) print result }
