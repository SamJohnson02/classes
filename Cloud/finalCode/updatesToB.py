# import needed to connect to RDS
import psycopg2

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