const SEQUENCE = "roygbv"

function distance(start, stop)
    start_index = findfirst(start, SEQUENCE)
    stop_index = findfirst(stop, SEQUENCE)

    return mod1(stop_index - start_index, length(SEQUENCE))
end

function part1(input)
    path = "r"*input
    return sum(distance(a,b) for (a,b) in zip(path, path[2:end]))
end

function part2(input)
    path = collect("r"*input)
    total_distance = 0
    for i in 1:length(path)-1
        best = argmax(j -> distance(path[i], path[j]), i+1:length(path))
        total_distance += distance(path[i], path[best])
        path[i+1], path[best] = path[best], path[i+1]
    end
    return total_distance
end

function main()
    input = strip(read(joinpath(@__DIR__, "input.txt"), String))
    println(part1(input))
    println(part2(input))
end

main()