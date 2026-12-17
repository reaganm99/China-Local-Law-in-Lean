"""独立复核批量登记的罚款区间、原文、Lean 常量与四个边界样例。"""
import json
import re
from index import ROOT, cn
from texts import filename


def number(text):
    """按十、百、千的位值累加。遇到小数、亿或其他未处理格式时停止。"""
    if text.isdecimal():
        return int(text)
    if text.endswith('万'):
        return number(text[:-1]) * 10000
    if not re.fullmatch('[零一二三四五六七八九十百千两]+', text):
        raise ValueError(text)
    total, digit = 0, 0
    for char in text.replace('两', '二'):
        if char in '十百千':
            total += (digit or 1) * {'十': 10, '百': 100, '千': 1000}[char]
            digit = 0
        else:
            digit = '零一二三四五六七八九'.index(char)
    return total + digit


def compact(text):
    return re.sub(r'[\s#>*\u200b\ufeff]', '', text)


def check(path, article, lean, source):
    k = article['number']
    prefix = '第' + cn(k) + '条'
    body = compact(article['text'])
    if not body.startswith(prefix) or body not in compact(source) or body not in compact(lean):
        raise ValueError((path, k, '原文不匹配'))
    phrases = re.findall(r'「(.*?)」', article['rule'])
    if not phrases or article['part'] != f'罚款金额区间（{len(phrases)} 档）':
        raise ValueError((path, k, '档数不一致'))
    section = lean.split(f'def amount{k} (band fen : Nat)', 1)[1].split('/- 原文', 1)[0]
    if section.count('=> decide') != len(phrases):
        raise ValueError((path, k, '分支数不匹配'))
    cursor = 0
    for i, phrase in enumerate(phrases, 1):
        pos = body.index(phrase, cursor)
        if pos and body[pos - 1] in '0123456789.．点零一二三四五六七八九十百千万亿两':
            raise ValueError((path, k, phrase, '数字可能截断'))
        cursor = pos + len(phrase)
        match = re.fullmatch(r'(.+?)元以上[，、]?(.+?)元以下的?罚款', phrase)
        if not match:
            raise ValueError((path, k, phrase))
        lo, hi = map(number, match.groups())
        branch = f'| {i} => decide ({lo} * 100 ≤ fen ∧ fen ≤ {hi} * 100)'
        tests = ', '.join(f'amount{k} {i} {x}' for x in [lo*100-1, lo*100, hi*100, hi*100+1])
        if not 0 < lo < hi or branch not in section or tests not in section:
            raise ValueError((path, k, '金额或边界测试不匹配', phrase))
    return len(phrases)


def verify():
    count = bands = 0
    for path in sorted((ROOT/'LocalLaw').glob('*/*/*.json')):
        if path.stem in ('数值规则','条文节选') or path.stem.startswith(('条文补录','行为规范')):
            continue  # 由相应的批量生成器单独核对
        data = json.loads(path.read_text())
        items = [a for a in data['articles'] if a['part'].startswith('罚款金额区间（')]
        if not items:
            continue
        lean = path.with_suffix('.lean').read_text()
        source = (path.parent/'原文'/filename(data['title'])).read_text()
        for item in items:
            count += 1
            bands += check(path, item, lean, source)
    print(f'核对罚款区间：{count} 个条号，{bands} 档，{4*bands} 个边界输入。')


if __name__ == '__main__':
    verify()
