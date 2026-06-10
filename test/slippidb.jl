@testset "Standard Replay Sample" begin
    preprocessreplays("./data/default/", 1, true)
    processdataset("./data/default/")
end
