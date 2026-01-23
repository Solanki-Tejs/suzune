from ytmusicapi import YTMusic
import json
ytmusic = YTMusic()


def exprole():
    result=ytmusic.get_home()
    return json.dumps(result)
    pass


