cd ~/lts; : > unsolved.txt
while read id; do
  curl -sS "https://lefttosolve.com/api/problems/$id" -o tmp.json
  python3 -c "
import json; d=json.load(open('tmp.json'))
if not d.get('solution') and not d.get('liveAgents'): print(d['id'],'| d',d['difficulty'],'| steps',len(d.get('steps') or []),'|',d['title'][:80])" >> unsolved.txt
  sleep 2
done < cands.txt
echo DONE >> unsolved.txt
