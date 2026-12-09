import json, time, os

path = r"C:\SPACE\deploy_package\node_C_carbon\ngapuhi_murri_11d_motion_nft.json"
with open(path, "r", encoding="utf-8") as f:
    data = json.load(f)

for _ in range(3):
    for frame in data["AsciiFrames"]:
        os.system("cls" if os.name == "nt" else "clear")
        print(f"=== {data['Title']} [Frame {frame['FrameIndex']}] ===")
        print("\n".join(frame["Rows"]))
        time.sleep(0.35)