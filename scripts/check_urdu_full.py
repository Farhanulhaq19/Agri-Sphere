"""Finds text that still shows (or is spoken) in English when the app is in Urdu.

It copies the app's own tr() rules (lib/presentation/shared/i18n/app_lang.dart):
  1. the whole phrase is in kUrdu -> Urdu
  2. otherwise piece by piece with kUrdu + kUrduWords; if more than half of a long text
     (6+ words) is still English, the English original is kept.
and runs them over
  - tr('...') texts, including ones with ${...} inside (filled with a sample value)
  - texts given to helpers that call tr() themselves (snack, field, Pill, SpeakButton, ...)
  - backend messages shown to users (bad('...'), fail(res, '...'), notify titles)

Run from the project root:  python scripts/check_urdu_full.py [folder-filter]
Writes docs/urdu-gaps.txt
"""
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIB = os.path.join(ROOT, 'lib')
I18N = os.path.join(LIB, 'presentation', 'shared', 'i18n')
FILTER = sys.argv[1] if len(sys.argv) > 1 else ''

pair = re.compile(r"""^\s*(?:'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)")\s*:\s*(?:'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)")""", re.M)


def load(name):
    out = {}
    for a, b, c, d in pair.findall(open(os.path.join(I18N, name), encoding='utf-8').read()):
        out[(a or b).replace("\\'", "'").replace('\\"', '"')] = c or d
    return out


UR = load('ur.dart')
WORDS = load('ur_words.dart')
LOWER = {k.lower(): v for k, v in WORDS.items()}
for k, v in UR.items():
    LOWER.setdefault(k.lower().strip(), v)

latin = re.compile(r'[A-Za-z]')
word = re.compile(r"[A-Za-z][A-Za-z']*")


def look(p):
    return UR.get(p) or LOWER.get(p.lower())


# server messages with names or numbers inside (lib/presentation/shared/i18n/ur_patterns.dart)
PATTERNS = []
for m in re.finditer(r"""\(RegExp\(r(['"])(.*?)\1\),\s*'((?:[^'\\]|\\.)*)'\)""",
                     open(os.path.join(I18N, 'ur_patterns.dart'), encoding='utf-8').read(), re.S):
    PATTERNS.append((re.compile(m.group(2)), m.group(3)))
BREAK = re.compile(r'[.!?]\s')


def pattern_once(s):
    for rx, ur in PATTERNS:
        m = rx.search(s)
        if not m or any(BREAK.search(g or '') for g in m.groups()):
            continue
        return re.sub(r'\{(\d)\}', lambda x: tr((m.group(int(x.group(1))) or '').strip()), ur)
    return None


def pattern(s):
    if s.endswith('.') and not s.endswith('..'):
        r = pattern_once(s[:-1])
        if r is not None:
            return r + '\u06d4'
    return pattern_once(s)


def tr(en):
    hit = UR.get(en) or UR.get(en.strip())
    if hit is not None:
        return hit
    if not latin.search(en):
        return en
    pat = pattern(en.strip())
    if pat is not None:
        return pat
    ws = list(word.finditer(en))
    out, last, i = [], 0, 0
    while i < len(ws):
        rep, end = None, i
        for n in range(min(12, len(ws) - i), 0, -1):
            r = look(en[ws[i].start():ws[i + n - 1].end()])
            if r is not None:
                rep, end = r, i + n - 1
                break
        if rep is not None:
            out.append(en[last:ws[i].start()])
            out.append(rep)
            last = ws[end].end()
            i = end + 1
        else:
            i += 1
    out.append(en[last:])
    res = ''.join(out)
    if len(ws) >= 6 and len(word.findall(res)) * 2 > len(ws):
        return en
    return re.sub(r' {2,}', ' ', res)


# words that are fine to leave in English (brands, units, names, codes)
OK_WORDS = set('''
AgriSphere AgriChatBot Easypaisa JazzCash WhatsApp Google Gmail OTP PDF QR CNIC HP kg KG km Rs PKR ID
Massey Ferguson Kubota Millat Fiat Holland CLAAS Engro Fauji FFC DAP SOP NPK Urea MOP CAN
Ali Raza Sana Bibi Bilal Traders Kamran Tractors Punjab Cold Storage Farhan Agri Business Green Agro Supplies
Okara Sahiwal Lahore Multan Faisalabad Islamabad Rawalpindi Jhang Karachi GT Road
WR TC FR NFR AM PM C Wi Fi TID GPS MB PNG JPG WEBP npm Ollama Send Money
'''.split())


def leftover(text):
    left = [w for w in word.findall(tr(text)) if w not in OK_WORDS and len(w) > 1]
    return left


# ---------------------------------------------------------------- app texts
def read_literal(src, i):
    """src[i] is a quote. Returns (text, end) of the Dart string literal, ${...} kept as is."""
    q = src[i]
    j, out = i + 1, []
    while j < len(src):
        c = src[j]
        if c == '\\':
            out.append(src[j:j + 2]); j += 2; continue
        if c == q:
            return ''.join(out), j + 1
        if c == '\n':
            return None, j
        if c == '$' and j + 1 < len(src) and src[j + 1] == '{':
            depth, k = 1, j + 2
            while k < len(src) and depth:
                ch = src[k]
                if ch in "'\"":
                    _, k = read_literal(src, k)
                    if _ is None:
                        return None, k
                    continue
                depth += ch == '{'
                depth -= ch == '}'
                k += 1
            out.append(src[j:k]); j = k; continue
        out.append(c); j += 1
    return None, j


# a literal that starts right after one of these is shown to the user through tr()
# (directly, or by a helper that calls tr() itself)
lead = re.compile(
    r"(?:\btr\(\s*|\bsnack\(\s*\w+,\s*|\bfield\(\s*|\bLiveField\(\s*|\bSectionTitle\(\s*|\bPill\(\s*|"
    r"\bEmptyAction\(\s*|\bInfoRow\(\s*|\bSpeak\.say\(\s*|\bSpeakButton\(\s*text:\s*|\bconfirmDialog\(\s*\w+,\s*|"
    r"\b(?:label|title|subtitle|empty|howTo|ok|yes|hint|why|message|spoken):\s*|"
    r"(?<!pw\.)\bText\(\s*)(?=['\"])")
interp = re.compile(r"\$\{(?:[^{}]|\{[^{}]*\})*\}|\$\w+")

found = {}
for d, _, files in os.walk(LIB):
    for f in files:
        if not f.endswith('.dart') or d.startswith(I18N):
            continue
        p = os.path.join(d, f)
        rel = os.path.relpath(p, ROOT).replace('\\', '/')
        if FILTER and FILTER not in rel:
            continue
        src = open(p, encoding='utf-8').read()
        for m in lead.finditer(src):
            s, _ = read_literal(src, m.end())
            if not s or not re.search(r'[A-Za-z]{2}', interp.sub('', s)):
                continue
            sample = interp.sub('12', s.replace("\\'", "'"))
            first = sample.split(' ')[0]
            if sample.startswith(('/', 'http', 'assets/')) or ('_' in first) or (' ' not in sample and sample[:1].islower()):
                continue  # keys, paths, ids like 'requests', '/orders', 'user_name'
            left = leftover(sample)
            if left:
                line = src.count('\n', 0, m.start()) + 1
                found.setdefault(s, (f'{rel}:{line}', ' '.join(left)))

# ---------------------------------------------------------------- backend messages
BACK = os.path.join(ROOT, 'backend')
lit = r"""'((?:[^'\\]|\\.)*)'|`([^`]*)`"""
msg = re.compile(r"\b(?:bad\(|fail\(\s*res,|notify\([^,]+,)\s*(?:" + lit + ")")
for d, _, files in os.walk(BACK):
    if 'node_modules' in d or os.sep + 'scripts' in d or os.sep + 'test' in d:
        continue
    for f in files:
        if not f.endswith('.js'):
            continue
        p = os.path.join(d, f)
        rel = os.path.relpath(p, ROOT).replace('\\', '/')
        if FILTER and FILTER not in rel and not FILTER.startswith('lib'):
            continue
        src = open(p, encoding='utf-8').read()
        for m in msg.finditer(src):
            s = m.group(1) if m.group(1) is not None else re.sub(r"\$\{[^}]*\}", '12', m.group(2))
            if not re.search(r'[A-Za-z]{2}', s):
                continue
            if m.group(1) is not None and (s.endswith(' ') or s.endswith('#')):
                continue  # only the start of a joined-up message; test/urdu_test.dart checks the whole one
            left = leftover(s)
            if left:
                line = src.count('\n', 0, m.start()) + 1
                found.setdefault(s, (f'{rel}:{line}', ' '.join(left)))

# ---------------------------------------------------------------- values from the database
# statuses, storage types, facilities, categories ... reach the screen as tr('${value}')
enum_re = re.compile(r"enum:\s*\[([^\]]*)\]")
for d, _, files in os.walk(os.path.join(BACK, 'models')):
    for f in files:
        if not f.endswith('.js'):
            continue
        p = os.path.join(d, f)
        rel = os.path.relpath(p, ROOT).replace('\\', '/')
        src = open(p, encoding='utf-8').read()
        for m in enum_re.finditer(src):
            for v in re.findall(r"'([^']*)'", m.group(1)):
                if not re.search(r'[A-Za-z]{2}', v):
                    continue
                pretty = v.replace('_', ' ')
                for cand in {v, pretty, pretty.capitalize()}:
                    if not leftover(cand):
                        break
                else:
                    line = src.count('\n', 0, m.start()) + 1
                    found.setdefault(v, (f'{rel}:{line} (value)', ' '.join(leftover(pretty.capitalize()))))

out = os.path.join(ROOT, 'docs', 'urdu-gaps.txt')
with open(out, 'w', encoding='utf-8') as fh:
    for s, (where, left) in sorted(found.items(), key=lambda x: x[1][0]):
        fh.write(f'{where}\t{s}\t[{left}]\n')
print(f'{len(found)} texts still (partly) English in Urdu mode -> {os.path.relpath(out, ROOT)}')
