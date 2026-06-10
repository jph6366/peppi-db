using Test
using Distributed
using JSON
using MD5
using p7zip_jll: p7zip
using StatsBase
using PyCall
using Arrow

#@TODO Yggdrasil replcae
include("../src/PeppiDB.jl")


#@TODO reduce peppi-jl pkgs
using JlrsCore.Wrap

testfiles = [
    "slippidb.jl",
   #@TODO add HF dataset Slippi Public Dataset v3.7
   # 95,102 SLP files. Unzips to 200GB.
   # All tournament sets, with varying skill levels.
   # Pruned to remove handwarmers, doubles, <30 second matches.
   # "slippipublicdataset.jl"
]

@testset "PeppiDB.jl" begin
    for testfile in testfiles
        println("Testing $testfile...")
        include(testfile)
    end
end
