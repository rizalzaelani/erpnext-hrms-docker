import glob
import json
import os

BENCH = "/home/frappe/frappe-bench"
ASSETS = os.path.join(BENCH, "assets")
PUBLIC = os.path.join(BENCH, "apps/hrms/hrms/public")

os.makedirs(ASSETS, exist_ok=True)
link = os.path.join(ASSETS, "hrms")
if os.path.islink(link) or os.path.exists(link):
    os.remove(link)
os.symlink(PUBLIC, link)

path = os.path.join(ASSETS, "assets.json")
data = json.load(open(path)) if os.path.exists(path) else {}
for f in glob.glob(os.path.join(PUBLIC, "dist/*/*.bundle.*")):
    if f.endswith(".map"):
        continue
    name = os.path.basename(f)
    ext = ".css" if name.endswith(".css") else ".js"
    sub = "css" if ext == ".css" else "js"
    data[name.split(".bundle.")[0] + ".bundle" + ext] = f"/assets/hrms/dist/{sub}/{name}"
json.dump(data, open(path, "w"), indent=4)
print("registered hrms assets:", sorted(k for k in data if not k.startswith(("frappe", "desk"))))
