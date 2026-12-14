"""python redact_log.py <log.txt> <key file with dev_key=...>: replaces the AppsFlyer dev key in a log, in place."""
import re, sys
log, key_file = sys.argv[1:3]
key = re.search(r'^\s*dev_key\s*=\s*(\S+)', open(key_file, encoding='utf-8-sig').read(), re.M).group(1)
data = open(log, 'rb').read()
n = data.count(key.encode())
open(log, 'wb').write(data.replace(key.encode(), b'<dev key>'))
print(f'{n} replaced')
