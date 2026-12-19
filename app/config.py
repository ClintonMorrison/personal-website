import os

base_url = os.environ.get('PERSONAL_WEBSITE_BASE_URL', 'localhost')
protocol = os.environ.get('PERSONAL_WEBSITE_PROTOCOL', 'http')

debug = False
timezone = 'America/Toronto'
cache_path = 'static/cache'
