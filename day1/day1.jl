function main()
    counts = Dict{Int, Int}()

    for x in [parse(Int, line) for line in eachline("input.txt")]
        counts[x] = get(counts, x, 0) + 1
    end

    sorted = sort(collect(counts), by = p -> p[2], rev=true)
    
    println(prod(first, sorted[1:3]))
    println(prod(first, sorted[end-2:end]))
end

main()