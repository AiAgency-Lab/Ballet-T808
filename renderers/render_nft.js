const fs = require("fs");
const data = JSON.parse(fs.readFileSync("C:\\SPACE\\deploy_package\\node_C_carbon\\ngapuhi_murri_11d_motion_nft.json", "utf8"));

let step = 0;
const timer = setInterval(() => {
    const frame = data.AsciiFrames[step % data.AsciiFrames.length];
    console.clear();
    console.log(`=== ${data.Title} [Frame ${frame.FrameIndex}] ===`);
    console.log(frame.Rows.join("\n"));
    if (++step >= data.AsciiFrames.length * 3) clearInterval(timer);
}, 350);