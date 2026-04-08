import re

# ----------------------------
# CONFIG: input file
# ----------------------------
INPUT_FILE = "py/wowhead_links.txt"  # each line = a Wowhead item link

# ----------------------------
# Read links
# ----------------------------
with open(INPUT_FILE, "r") as f:
    lines = [line.strip() for line in f if line.strip()]

lua_item_names = []
lua_bis_entries = []

for link in lines:
    # Parse ID and slug from URL
    match = re.search(r"/item=(\d+)/([a-z0-9\-]+)", link)
    if not match:
        print("Skipping invalid link:", link)
        continue
    item_id = match.group(1)
    name_slug = match.group(2)
    # Convert slug to human-readable name
    item_name = " ".join(word.capitalize() for word in name_slug.split("-"))
    lua_item_names.append(f"    [{item_id}] = \"{item_name}\",")
    # Prepare empty BiS entry
    lua_bis_entries.append(f"    [{item_id}] = {{}},  -- {item_name}")

# ----------------------------
# Output Lua tables
# ----------------------------
print("-- LD.data.ItemNames")
print("LD.data.ItemNames = {")
for line in lua_item_names:
    print(line)
print("}\n")

print("-- LD.data.BiS (empty, ready to fill)")
print("LD.data.BiS = {")
for line in lua_bis_entries:
    print(line)
print("}")