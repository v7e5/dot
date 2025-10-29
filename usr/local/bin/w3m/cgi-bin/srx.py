#!/usr/bin/python

import json
from urllib.request import urlopen

with urlopen('https://searx.space/data/instances.json') as r:
    print(
        '\n'.join(
            k
            for k, v in json.load(r)['instances'].items()
            if v['network_type'] == 'normal'
            and v.get('http').get('grade', '') == 'A+'
            and len(v.get('comments')) == 0
        )
    )
