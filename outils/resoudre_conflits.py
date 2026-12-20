import re,sys,subprocess
files=subprocess.run(['git','diff','--name-only','--diff-filter=U'],capture_output=True,text=True).stdout.split()
for p in files:
    s=open(p).read()
    s=re.sub(r'<<<<<<< [^\n]*\n(.*?)=======\n(.*?)>>>>>>> [^\n]*\n', lambda m:m.group(1)+m.group(2), s, flags=re.S)
    open(p,'w').write(s)
print(' '.join(files))
