"""从已归档地方性法规中提取可逐字核对的数值片段，逐地区生成 Lean。"""
import json
import re
from pathlib import Path
from index import LABEL, ORDERED, cn
from texts import dest, id_of
from check_amounts import number

BUNDLE = '数值规则'
DIGITS = r'[零一二三四五六七八九十百千两0-9]+'
MONEY = rf'({DIGITS}万?)'
LEFT = r'(?<![零一二三四五六七八九十百千万亿两0-9.．点,，分之])'
FINE = re.compile(LEFT + MONEY + r'元以上[，、]?' + MONEY + r'元以下的?罚款')
DAYS = re.compile(LEFT + rf'({DIGITS})(个?工作)?日内')
ANCHOR = re.compile(r'自[^，。；：！？]{1,44}?之日起$')


def value(raw):
    """只接收规范书写且能由第二套算法独立解读的正整数。"""
    x = raw.rstrip('万')
    if x.isdecimal() and x[0] != '0':
        n = int(x)
    elif x.replace('两', '二') in ORDERED:
        n = ORDERED[x.replace('两', '二')]
    elif re.fullmatch('[一二三四五六七八九两]千', x):
        n = ORDERED[x[0].replace('两', '二')] * 1000
    else:
        return 0
    n *= 10000 if raw.endswith('万') else 1
    if n != number(raw):
        raise ValueError(('金额或天数解析不一致', raw))
    return n


def select(prov, city, title, uid, total):
    """优先选起算事件明确的期限或单一罚款区间，保留整条原文。"""
    src = dest(prov, city, title).read_bytes()
    if id_of(src) != uid:
        raise ValueError((title, '版本不符'))
    s = src.decode()
    office = re.search(r'^office: "([^"]+)"', s, re.M)
    if not office:
        return
    issuer = office[1].strip().replace('人大常委会', '人民代表大会常务委员会')
    if issuer not in (city+'人民代表大会', city+'人民代表大会常务委员会'):
        return
    marks = list(LABEL.finditer(s))
    if len(marks) != total or any(ORDERED.get(''.join(m[1].split())) != k for k,m in enumerate(marks, 1)):
        return
    choices = []
    for k, (a, b) in enumerate(zip(marks, marks[1:]), 1):
        block = s[a.end():b.start()]
        if '罚款' not in block and '日内' not in block:
            continue
        block = re.split(r'(?m)^[\s#>*]*第[零一二三四五六七八九十百]+[编章节]', block)[0]
        body = '\n'.join(line.strip(' \t\u3000\ufeff\u200b#>*') for line in block.splitlines()
                         if line.strip(' \t\u3000\ufeff\u200b#>*'))
        plain = re.sub(r'[\s\u200b\ufeff]', '', body)
        if len(plain) > 1300 or not plain.endswith('。') or any(w in body for w in ('/-','-/','http','```','\ufffd')):
            continue
        text = '第'+cn(k)+'条　'+body
        for m in FINE.finditer(plain):
            lo, hi = value(m[1]), value(m[2])
            if 0 < lo < hi <= 10**9 and plain.count(m[0]) == 1:
                choices.append((1 if plain.count('罚款') == 1 else 3, len(plain), k, text, m[0], '元', [lo,hi]))
        for m in DAYS.finditer(plain):
            days = value(m[1])
            if not 1 <= days <= 365:
                continue
            before = plain[:m.start()]
            anchor = ANCHOR.search(before)
            if not anchor and not before.endswith(('之日起','之日后','后','后的','日起的','应当在','应在','并在','应当于','并于')):
                continue
            if anchor and re.search('之日起', anchor[0][:-3]):
                continue
            quote = (anchor[0] if anchor else '') + m[0]
            if plain.count(quote) != 1 or before.endswith(('至','到','—','或','、','每','第','余','数','超过','不少于','不低于')):
                continue
            choices.append((0 if anchor else 4, len(plain), k, text, quote, '工作日' if m[2] else '日', [days]))
    if choices:
        _, _, k, text, quote, unit, vals = min(choices)
        return dict(title=title, id=uid, number=k, quote=quote, unit=unit, values=vals), text


def suffix(uid):
    # 旧版本号往往有长公共前缀。用完整 ID，跨批次不依赖法规排列顺序。
    return uid


def render(item):
    key = suffix(item['id'])
    vals = item['values']
    if item['unit'] == '元':
        lo, hi = (v * 100 for v in vals)
        f = 'fine_' + key
        return f'''def {f} := inBand {lo} {hi}
theorem rule_{key} (fen : Nat) :
    {f} fen = true ↔ {lo} ≤ fen ∧ fen - {lo} ≤ {hi-lo} :=
  offset_iff {lo} {hi} fen (by decide)
example : ({f} {lo-1}, {f} {lo}, {f} {hi}, {f} {hi+1}) =
    (false, true, true, false) := by decide'''
    n, = vals
    unit, wrong = ('.day', '.workday') if item['unit'] == '日' else ('.workday', '.day')
    f = 'left_' + key
    return f'''def {f} := remaining {unit} {n}
theorem rule_{key} (used : Nat) :
    (∃ r : Int, {f} {unit} used = some r ∧ 0 ≤ r) ↔ used ≤ {n} :=
  remaining_iff {unit} {n} used
example : ({f} {unit} {n-1}, {f} {unit} {n}, {f} {unit} {n+1}, {f} {wrong} {n}) =
    (some 1, some 0, some (-1), none) := by decide'''


INTRO = '''import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

'''


def generate(file, city, inv, names, out, imports, module):
    _, prov, level, _ = file.parts
    contents = json.loads(file.read_text())
    path = file.with_suffix('.lean')
    code = [INTRO]
    line = INTRO.count('\n') + 1
    if not contents or city != (prov if level == '本级' else level):
        raise ValueError(file)
    for item in contents:
        title, uid, k = item['title'], item['id'], item['number']
        law = inv[city, title]
        if law['id'] != uid or not law['n'] or k in law['model']:
            raise ValueError((file, title, '重复条号或版本不一致'))
        selected = select(prov, city, title, uid, law['n'])
        if not selected or item != dict(selected[0], text=selected[1]):
            raise ValueError((file, title, '原文或数值不符'))
        theorem = 'LocalLaw.Numeric.rule_' + suffix(uid)
        if theorem in names:
            raise ValueError((file, title, '规则重名'))
        names.add(theorem)
        label = '罚款区间' if item['unit']=='元' else '期限余量'
        header = f"/- 《{title}》\n{law['source']}\n原文\n"
        text = item['text']
        segment = header + text + f"\n{label} · 「{item['quote']}」\n-/\n" + render(item) + '\n\n'
        if segment.count('/-') != 1 or segment.count('-/') != 1:
            raise ValueError((file, title))
        law['model'][k] = (path, text, label, line)
        code.append(segment)
        line += segment.count('\n')
    out[path] = ''.join(code)+'end LocalLaw.Numeric\n'
    imports.add(module(path))
