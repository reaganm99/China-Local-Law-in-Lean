"""逐项核对按日计的原定期限，不推断日历及顺延规则。"""
import json
import re
from check_amounts import compact, number
from index import ROOT, cn, LABEL, ORDERED
from texts import filename


def check(path, article, code, raw):
    k = article['number']
    body = compact(article['text'])
    if not body.startswith('第' + cn(k) + '条') or body not in compact(raw) or body not in compact(code):
        raise ValueError((path, k, '原文不匹配'))
    phrases = re.findall(r'「(.*?)」', article['rule'])
    if not phrases or article['part'] != f'原定期限余量（{len(phrases)} 项）':
        raise ValueError((path, k, '期限项数不一致'))
    section = code.split(f'def daysLeft{k} (item : Nat)', 1)[1].split('/- 原文', 1)[0]
    if section.count('=> some (') != len(phrases):
        raise ValueError((path, k, '期限分支数量不符'))
    cursor = 0
    for i, phrase in enumerate(phrases, 1):
        cursor = body.index(phrase, cursor) + len(phrase)
        match = re.fullmatch(r'自.+?之日起([零一二三四五六七八九十百0-9]+)(个?工作)?日内', phrase)
        if not match:
            raise ValueError((path, k, phrase))
        n = number(match[1])
        unit, other = ('true', 'false') if match[2] else ('false', 'true')
        branch = f'| {i}, {unit} => some ({n} - (elapsed : Int))'
        inputs = [(unit, n-1), (unit, n), (unit, n+1), (other, n)]
        tests = ', '.join(f'daysLeft{k} {i} {u} {v}' for u, v in inputs)
        if n < 1 or branch not in section or tests + ') =\n    (some 1, some 0, some (-1), none)' not in section:
            raise ValueError((path, k, phrase, '期限、计日单位或测试不一致'))
    return len(phrases)


def verify():
    count = periods = 0
    for path in sorted((ROOT/'LocalLaw').glob('*/*/*.json')):
        if path.stem in ('数值规则','条文节选') or path.stem.startswith(('条文补录','行为规范')):
            continue  # 由相应的批量生成器单独核对
        data = json.loads(path.read_text())
        items = [a for a in data['articles'] if a['part'].startswith('原定期限余量（')]
        if not items:
            continue
        code = path.with_suffix('.lean').read_text()
        source = (path.parent/'原文'/filename(data['title'])).read_text()
        marks = list(LABEL.finditer(source))
        if [ORDERED.get(''.join(m[1].split())) for m in marks] != list(range(1, data['total']+1)):
            raise ValueError((path, '条号不连续'))
        for item in items:
            k = item['number']
            raw = source[marks[k-1].start():marks[k].start() if k < len(marks) else None]
            count += 1
            periods += check(path, item, code, raw)
    print(f'核对原定期限：{count} 个条号，{periods} 项，{4*periods} 个边界或单位输入。')


if __name__ == '__main__':
    verify()
