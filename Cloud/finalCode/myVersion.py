import json
import urllib3
import urllib.parse
import psycopg2
import os

# Last.fm API key
API_KEY = '<key>'

# Reusable HTTP client for performance
http = urllib3.PoolManager()

# Database connection details
DB_HOST = 'mydb.cu5q6iimgypb.us-east-1.rds.amazonaws.com'
DB_NAME = 'postgres'
DB_USER = 'postgres'
DB_PASSWORD = 'lunar123!'
DB_PORT = 5432

# Function to connect to DB
def get_db_connection():
    return psycopg2.connect(
        host=DB_HOST, dbname=DB_NAME,
        user=DB_USER, password=DB_PASSWORD,
        port=DB_PORT
    )

# Function to check if album is already cached in the database
def get_cached_album(album):
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute("SELECT original_artist, recommendations FROM cached_recommendations WHERE input_album = %s", (album,))
        row = cur.fetchone()
        cur.close()
        conn.close()
        if row:
            artist, recommendations_json = row
            return {
                "input_album": album,
                "original_artist": artist,
                "recommended_albums": recommendations_json
            }
        return None
    except Exception as e:
        print("DB lookup error:", e)
        return None

# Function to save the album and recommendations to the database
def save_album_to_db(album, artist, recommendations):
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute(
            "INSERT INTO cached_recommendations (input_album, original_artist, recommendations) VALUES (%s, %s, %s) ON CONFLICT DO NOTHING",
            (album, artist, json.dumps(recommendations))
        )
        conn.commit()
        cur.close()
        conn.close()
    except Exception as e:
        print("DB save error:", e)

# Lambda handler function
def lambda_handler(event, context):
    try:
        # Parse request body from API Gateway POST request
        raw_body = event.get('body')
        if raw_body is None:
            return {
                "statusCode": 400,
                "body": json.dumps({"error": "Request body is missing"})
            }

        body = json.loads(raw_body)
        print('body: ', body)
        album = body.get('album') or body.get('caption', '')
        album = album.strip()

        # Error handling if no album name provided
        if not album:
            return {
                "statusCode": 400,
                "body": json.dumps({"error": "Album name must be provided."})
            }

        # Check if the album is already cached
        cached = get_cached_album(album)
        if cached:
            return {
                "statusCode": 200,
                "body": json.dumps(cached)
            }

        # Use album.search function from Last.fm to look up artist of album provided
        albumSearch_url = f"http://ws.audioscrobbler.com/2.0/?method=album.search&album={urllib.parse.quote_plus(album)}&api_key={API_KEY}&format=json&limit=1"
        albumSearch_response = http.request('GET', albumSearch_url)
        albumSearch_data = json.loads(albumSearch_response.data.decode('utf-8'))

        # Extract the artist from the first search result
        results = albumSearch_data.get("results", {}).get("albummatches", {}).get("album", [])
        if not results:
            return {
                "statusCode": 404,
                "body": json.dumps({"error": f"No results found for the album: {album}"})
            }
        artist = results[0].get("artist", "")
        if not artist:
            return {
                "statusCode": 404,
                "body": json.dumps({"error": "Could not determine artist from the album."})
            }

        # Call artist.getSimilar Last.fm function if artist found
        similarArtists_url = f"http://ws.audioscrobbler.com/2.0/?method=artist.getsimilar&artist={urllib.parse.quote_plus(artist)}&api_key={API_KEY}&format=json&limit=3"
        similarArtists_response = http.request('GET', similarArtists_url)
        similarArtists_data = json.loads(similarArtists_response.data.decode('utf-8'))

        # Extract list of similar artists from API response
        similarArtists_result = similarArtists_data.get("similarartists", {}).get("artist", [])

        # Logic to recommend albums based upon top similar artists
        recommended_albums = []
        for artist_obj in similarArtists_result:
            similar_artist = artist_obj.get("name", "")
            if not similar_artist:
                continue

            # Fetch top album from similar artists
            topAlbum_url = f"http://ws.audioscrobbler.com/2.0/?method=artist.gettopalbums&artist={urllib.parse.quote_plus(similar_artist)}&api_key={API_KEY}&format=json&limit=1"
            topAlbum_response = http.request('GET', topAlbum_url)
            topAlbum_data = json.loads(topAlbum_response.data.decode('utf-8'))

            # Parse nested JSON
            topAlbums = topAlbum_data.get("topalbums", {}).get("album", [])
            if not topAlbums:
                continue

            top_album = topAlbums[0]
            album_title = top_album.get("name", "Placeholder Album")
            album_artist = top_album.get("artist", {}).get("name", similar_artist)
            image_list = top_album.get("image", [])
            image_url = next((img["#text"] for img in image_list if img.get("size") == "large" and img["#text"]), "")

            recommended_albums.append({
                "title": album_title,
                "artist": album_artist,
                "image_url": image_url
            })

        # Cache the result in the database
        save_album_to_db(album, artist, recommended_albums)

        # Return final result to API Gateway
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