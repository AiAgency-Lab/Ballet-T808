use std::{fs, thread, time::Duration};
use serde_json::Value;

fn main() {
    let raw = fs::read_to_string(r"C:\SPACE\deploy_package\node_C_carbon\ngapuhi_murri_11d_motion_nft.json").unwrap();
    let v: Value = serde_json::from_str(&raw).unwrap();
    let title = v["Title"].as_str().unwrap_or("");

    for _ in 0..3 {
        for frame in v["AsciiFrames"].as_array().unwrap() {
            print!("\x1B[2J\x1B[1;1H");
            println!("=== {} [Frame {}] ===", title, frame["FrameIndex"]);
            for row in frame["Rows"].as_array().unwrap() {
                println!("{}", row.as_str().unwrap());
            }
            thread::sleep(Duration::from_millis(350));
        }
    }
}