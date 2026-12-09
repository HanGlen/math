import sys,json
d=json.load(sys.stdin)
print("; ".join("%s=%s %s"%(x["pr"],x["state"],x.get("reason","")[:200]) for x in d.get("submissions",[])))
