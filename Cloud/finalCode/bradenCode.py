
#import required modules
import json
import urllib3
import urllib.parse
import datetime

#last.fm API key
API_KEY = "inDiscord"

#create reusable HTTP client for performance
http = urllib3.PoolManager()

def lambda_handler(event, context):
    #lambda entry point func
    try:
        #parse request body from API gateway POST request
        body = json.loads(event.get('body', '{}'))

        #structured JSON log of user's input parsed from req body
        print(json.dumps({
            "level": "INFO",
            "event": "request_received",
            "input": body,
            "timestamp": str(datetime.datetime.utcnow())
        }))

        #accept input from either "album or "caption" (image case)
        album = body.get('album') or body.get('caption', '')
        #remove leading/trailing whitespace
        album = album.strip()

        #error handling if no album name provided
        if not album:
            return {
                "statusCode": 400,
                "body":json.dumps({"error": "Album name must be provided."})
            }
        #use album.search function from lastfm to look up artist of album provided
        albumSearch_url = f"http://ws.audioscrobbler.com/2.0/?method=album.search&album={urllib.parse.quote_plus(album)}&api_key={API_KEY}&format=json&limit=1"
        
        #make HTTP GET request to lastfm, decode response into string and parse string into Python dictionary
        albumSearch_response = http.request('GET', albumSearch_url)
        albumSearch_data = json.loads(albumSearch_response.data.decode('utf-8'))

        #try to extract the artist from first search result's nested JSON
        results = albumSearch_data.get("results", {}).get("albummatches", {}).get("album", [])
        #if no match for artist, return error
        if not results:
            return {
                "statusCode": 404,
                "body": json.dumps({"error": f"No results found for the album: {album}"})          
            }
        #retrieve artist from top result 
        artist = results[0].get("artist", "")

        #log artist generated from input album
        print(json.dumps({
            "level": "INFO",
            "event": "artist_identified",
            "input_album": album,
            "artist": artist,
            "timestamp": str(datetime.datetime.utcnow())
        }))

        #if no artist match from album, return error
        if not artist:
            return {
                "statusCode": 404,
                "body":json.dumps({"error": "could not determine artist from the album."})
            }

        #call artist.getSimilar lastfm func if artist found
        #new lastfm API URL built using method to find similar artists
        similarArtists_url = f"http://ws.audioscrobbler.com/2.0/?method=artist.getsimilar&artist={urllib.parse.quote_plus(artist)}&api_key={API_KEY}&format=json&limit=3"
        similarArtists_response = http.request('GET', similarArtists_url)
        similarArtists_data = json.loads(similarArtists_response.data.decode('utf-8'))

        #extract list of similar artists from API response by parsing nested JSON
        similarArtists_result = similarArtists_data.get("similarartists", {}).get("artist", [])

        #logic to recommend albums based upon top similar artists
        recommended_albums = []

        for artist_obj in similarArtists_result:
            similar_artist = artist_obj.get("name", "")
            if not similar_artist:
                continue

            #fetch top album from similar artists
            topAlbum_url = f"http://ws.audioscrobbler.com/2.0/?method=artist.gettopalbums&artist={urllib.parse.quote_plus(similar_artist)}&api_key={API_KEY}&format=json&limit=1"
            topAlbum_response = http.request('GET', topAlbum_url)
            topAlbum_data = json.loads(topAlbum_response.data.decode('utf-8'))

            #parse nested JSON
            topAlbums = topAlbum_data.get("topalbums", {}).get("album", [])

            if not topAlbums:
                continue

            top_album = topAlbums[0]
            album_title = top_album.get("name", "Placeholder Album")
            album_artist = top_album.get("artist", {}).get("name", similar_artist)

            #get album image to return to user
            image_list = top_album.get("image", [])
            image_url = next((img["#text"] for img in image_list if img.get("size") == "large" and img["#text"]), "")

        
            
            recommended_albums.append({
                "title" : album_title,
                "artist": album_artist,
                "image_url": image_url
            })

        #log finalized recommendation including the input artist and recommended album and its artist
        print(json.dumps({
            "level": "INFO",
            "event": "recommendation_complete",
            "input_album": album,
            "original_artist": artist,
            "recommended_albums": [
                {"title": a["title"], "artist": a["artist"]}
                for a in recommended_albums
            ],
            "timestamp": str(datetime.datetime.utcnow())
        }))
        #return final result to API gateway, which will send HTTP response back to frontend
        return {
           "statusCode": 200,
            "body": json.dumps({
                "input_album": album,
                "original_artist": artist,
                "recommended_albums": recommended_albums
            }) 
        }

    except Exception as e:
            return {
                "statusCode": 500, 
                "body": json.dumps({"error": str(e)})
            }