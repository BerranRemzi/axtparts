import os, importlib.util, json
spec = importlib.util.spec_from_file_location("api_client", "tools/api-client.py")
m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
URL = os.environ["AXT_API_URL"]; USER = os.environ["AXT_API_USER"]; TOK = os.environ["AXT_API_TOKEN"]

# (partid, new_partcatid, reason)
fixes = [
    (281, 125, "PIC PRO Mini -> Module - Dev board"),
    (286, 65,  "LED Clock and Temp -> PCB"),
    (300, 125, "AVR Fuse Reseter -> Module - Dev board"),
    (306, 65,  "Timer Board ATMEGA328 -> PCB"),
    (54,  120, "1xPin Header 2.54mm Right Angle -> Connector SIL header"),
    (55,  120, "2xPin Header 2.54mm -> Connector SIL header"),
    (233, 128, "GY-521 MPU6050 Gyroscope Module -> Module - Sensor"),
    (295, 3,   "KEYSTONE 1066 Battery Holder CR2032 -> Battery"),
    (159, 90,  "NO Thermal Switch 50C -> Switch other"),
]

print("=== BEFORE ===")
for pid, _, _ in fixes:
    r = m.api_call(URL, USER, TOK, "get_part", "GET", {"partid": pid})
    d = r.json()["data"]
    print(f"[{pid:>4}] cat={d.get('catdescr')} (id={d.get('partcatid')})  desc={d.get('partdescr')}")

print("\n=== APPLYING ===")
for pid, catid, reason in fixes:
    r = m.api_call(URL, USER, TOK, "update_part", "POST", None, {"partid": pid, "partcatid": catid})
    j = r.json()
    status = "OK" if j.get("status") else "FAIL: " + str(j.get("error"))
    print(f"[{pid:>4}] -> partcatid={catid}  {status}   ({reason})")

print("\n=== AFTER ===")
for pid, catid, _ in fixes:
    r = m.api_call(URL, USER, TOK, "get_part", "GET", {"partid": pid})
    d = r.json()["data"]
    print(f"[{pid:>4}] cat={d.get('catdescr')} (id={d.get('partcatid')})  desc={d.get('partdescr')}")