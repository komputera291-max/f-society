#!/usr/bin/env python3
# BlackHelix Tools — Social Media Scanner
# Author: ARIF
# Check if username exists on popular social media platforms

import urllib.request
import urllib.error
import sys
import json
import ssl

SSL_CTX = ssl.create_default_context()
SSL_CTX.check_hostname = False
SSL_CTX.verify_mode = ssl.CERT_NONE

SITES = {
    "GitHub":        "https://github.com/{username}",
    "Twitter/X":     "https://twitter.com/{username}",
    "Instagram":     "https://www.instagram.com/{username}/",
    "Facebook":      "https://www.facebook.com/{username}",
    "LinkedIn":      "https://www.linkedin.com/in/{username}",
    "Telegram":      "https://t.me/{username}",
    "TikTok":        "https://www.tiktok.com/@{username}",
    "YouTube":       "https://www.youtube.com/@{username}",
    "Medium":        "https://medium.com/@{username}",
    "Reddit":        "https://www.reddit.com/user/{username}",
    "Twitch":        "https://www.twitch.tv/{username}",
    "Pinterest":     "https://www.pinterest.com/{username}/",
    "Snapchat":      "https://www.snapchat.com/add/{username}",
    "Tumblr":        "https://{username}.tumblr.com",
    "Flickr":        "https://www.flickr.com/people/{username}/",
    "Behance":       "https://www.behance.net/{username}",
    "Dribbble":      "https://dribbble.com/{username}",
    "DeviantArt":    "https://www.deviantart.com/{username}",
    "SoundCloud":    "https://soundcloud.com/{username}",
    "Spotify":       "https://open.spotify.com/user/{username}",
    "GitLab":        "https://gitlab.com/{username}",
    "Bitbucket":     "https://bitbucket.org/{username}/",
    "HackerNews":    "https://news.ycombinator.com/user?id={username}",
    "Keybase":       "https://keybase.io/{username}",
    "Mastodon.social": "https://mastodon.social/@{username}",
    "VK":            "https://vk.com/{username}",
    "About.me":      "https://about.me/{username}",
    "Imgur":         "https://imgur.com/user/{username}",
    "Patreon":       "https://www.patreon.com/{username}",
    "SlideShare":    "https://www.slideshare.net/{username}",
    "Steam":         "https://steamcommunity.com/id/{username}",
    "Vimeo":         "https://vimeo.com/{username}",
    "WordPress":     "https://{username}.wordpress.com",
    "WhatsApp":      "https://wa.me/{username}",
    "Weibo":         "https://weibo.com/{username}",
}

def check_site(name, url):
    headers = {
        "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36",
        "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
        "Accept-Language": "en-US,en;q=0.5",
    }
    req = urllib.request.Request(url, headers=headers, method="HEAD")
    try:
        resp = urllib.request.urlopen(req, context=SSL_CTX, timeout=10)
        code = resp.getcode()
        if code == 200:
            return ("FOUND", "200 OK")
        elif code in (301, 302, 303, 307, 308):
            return ("REDIR", f"{code} {resp.url}")
        elif code == 403:
            return ("BLOCKED", "403 Forbidden")
        elif code == 429:
            return ("RATE_LIMIT", "429 Too Many Requests")
        else:
            return ("UNKNOWN", f"HTTP {code}")
    except urllib.error.HTTPError as e:
        if e.code == 404:
            return ("NOT_FOUND", "404 Not Found")
        elif e.code == 410:
            return ("GONE", "410 Gone")
        elif e.code == 403:
            return ("BLOCKED", "403 Forbidden")
        elif e.code in (301, 302, 303, 307, 308):
            return ("REDIR", f"{e.code} (redirect)")
        else:
            return ("UNKNOWN", f"HTTP {e.code}")
    except urllib.error.URLError as e:
        return ("ERROR", str(e.reason))
    except Exception as e:
        return ("ERROR", str(e))

def main():
    if len(sys.argv) < 2:
        print("\033[1;33mUsage: python3 social-scanner.py <username>\033[0m")
        sys.exit(1)

    username = sys.argv[1].strip()
    if not username:
        print("\033[1;31mUsername cannot be empty!\033[0m")
        sys.exit(1)

    print("\033[1;36m")
    print("╔═══════════════════════════════════════════════════╗")
    print("║   BlackHelix Tools — SOCIAL MEDIA SCANNER               ║")
    print(f"║   Target: {username:40s}║")
    print("╚═══════════════════════════════════════════════════╝")
    print("\033[0m")

    results = {"found": [], "not_found": [], "redirect": [], "error": []}

    for name, url_template in sorted(SITES.items()):
        url = url_template.format(username=username)
        print(f"  [*] Checking {name}... ", end="", flush=True)
        status, detail = check_site(name, url)

        if status == "FOUND":
            print(f"\033[1;32m FOUND\033[0m — {url}")
            results["found"].append((name, url))
        elif status == "NOT_FOUND":
            print(f"\033[1;90m× Not found\033[0m")
            results["not_found"].append((name, url))
        elif status == "REDIR":
            print(f"\033[1;33m→ {detail}\033[0m — {url}")
            results["redirect"].append((name, url, detail))
        elif status == "BLOCKED":
            print(f"\033[1;31m! Blocked (403)\033[0m — {url}")
            results["error"].append((name, url, detail))
        elif status == "RATE_LIMIT":
            print(f"\033[1;31m! Rate limited\033[0m")
            results["error"].append((name, url, detail))
        else:
            print(f"\033[1;31m {detail}\033[0m")
            results["error"].append((name, url, detail))

    print("\n\033[1;36m═══════════════════════════════════════════════════\033[0m")
    print(f"\n  \033[1;32mFound: {len(results['found'])} platforms\033[0m")
    print(f"  \033[1;33mRedirect: {len(results['redirect'])} platforms\033[0m")
    print(f"  \033[1;31mError/Blocked: {len(results['error'])} platforms\033[0m")
    print(f"  \033[1;90mNot Found: {len(results['not_found'])} platforms\033[0m")

    if results["found"]:
        print("\n\033[1;32m══════ PROFILES FOUND ══════\033[0m")
        for name, url in results["found"]:
            print(f"  \033[1;32m\033[0m {name:20s} {url}")

    if results["redirect"]:
        print("\n\033[1;33m══════ REDIRECTS ══════\033[0m")
        for name, url, detail in results["redirect"]:
            print(f"  \033[1;33m→\033[0m {name:20s} {detail:<15s} {url}")

    print("")

if __name__ == "__main__":
    main()
