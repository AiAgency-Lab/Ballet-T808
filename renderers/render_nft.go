package main

import (
    "encoding/json"
    "fmt"
    "os"
    "strings"
    "time"
)

type Manifest struct {
    Title       string `json:"Title"`
    AsciiFrames []struct {
        FrameIndex int      `json:"FrameIndex"`
        Rows       []string `json:"Rows"`
    } `json:"AsciiFrames"`
}

func main() {
    raw, _ := os.ReadFile(`C:\SPACE\deploy_package\node_C_carbon\ngapuhi_murri_11d_motion_nft.json`)
    var m Manifest
    json.Unmarshal(raw, &m)

    for c := 0; c < 3; c++ {
        for _, f := range m.AsciiFrames {
            fmt.Print("\033[H\033[2J")
            fmt.Printf("=== %s [Frame %d] ===\n%s\n", m.Title, f.FrameIndex, strings.Join(f.Rows, "\n"))
            time.Sleep(350 * time.Millisecond)
        }
    }
}