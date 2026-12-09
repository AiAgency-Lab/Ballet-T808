using System;
using System.IO;
using System.Text.Json;
using System.Threading;

class Program {
    static void Main() {
        string json = File.ReadAllText(@"C:\SPACE\deploy_package\node_C_carbon\ngapuhi_murri_11d_motion_nft.json");
        using var doc = JsonDocument.Parse(json);
        var title = doc.RootElement.GetProperty("Title").GetString();
        var frames = doc.RootElement.GetProperty("AsciiFrames");

        for (int c = 0; c < 3; c++) {
            foreach (var frame in frames.EnumerateArray()) {
                Console.Clear();
                Console.WriteLine($"=== {title} [Frame {frame.GetProperty("FrameIndex")}] ===");
                foreach (var row in frame.GetProperty("Rows").EnumerateArray())
                    Console.WriteLine(row.GetString());
                Thread.Sleep(350);
            }
        }
    }
}