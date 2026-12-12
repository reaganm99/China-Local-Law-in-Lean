"""识别并验证可独立计算的门槛，只处理选定的文字片段。"""
import re
from numeric import value

NUM = r'[零一二三四五六七八九十百千万两0-9]+'
START = r'(?<![零一二三四五六七八九十百千万亿两0-9.．点至到余分之])'
FRACTION = re.compile(START+rf'({NUM})分之({NUM})以上')
HALF = re.compile(r'(?<![超不未少无])过半数(?!以上)|(?<![超过不未少无])半数以上')
PERCENT = re.compile(r'(?<![未非不])(?:不得低于|不得超过|不得高于|不少于|不低于|不超过|不高于)百分之('+NUM+r')(?![点.．])')
AGE = re.compile(r'(?<![未不非])(?:年满|未满|不满|已满)('+NUM+r')周岁(?!以上|以下|以内|至|到|及以上|及以下)')
BOUND = re.compile(r'(?<![非不未])(?:不得少于|不得低于|不得超过|不少于|不低于|不超过|至少|最长为|最长不得超过)('+NUM+r')(个工作日|个月|小时|人|名|年|次|米|日|天)(?![以每分民大年月日人时元至到0-9零一二三四五六七八九十百千万])')
LEAD = re.compile(r'提前('+NUM+r')(个工作日|个月|小时|日|天)(?![以至到0-9零一二三四五六七八九十百千万])')
CAP = re.compile(START+rf'({NUM})元以下的?罚款')
MULTIPLE = re.compile(START+rf'({NUM})倍以上[，、]?({NUM})倍以下的?罚款')
SKIP = re.compile(r'武器|弹药|枪支|爆炸物|病原|毒株|菌株|实验室|军火|引爆|开火|安检设备|安防设施|微生物|抗病性|病毒|试验操作|采血|采集全血|献血间隔|用药剂量|常用量|麻黄素')
VOTE = re.compile(r'同意|通过|表决|参加|赞成|出席|选举|联名|提议|到会|到场')

KINDS = {'过半数','比例下限','比例上限','倍数罚款','罚款上限','未满周岁','年满周岁','数量下限','数量上限','提前量'}

INTRO = '''import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

'''


def select(text):
    s = re.sub(r'[\s\u200b\ufeff]', '', text.split('　',1)[1])
    if len(s)>1000 or not s.endswith('。') or SKIP.search(s) or any(x in s for x in ('/-','-/','http','```','\ufffd')):
        return
    for pattern in (MULTIPLE, AGE, BOUND, LEAD, HALF, FRACTION, PERCENT, CAP):
        for m in pattern.finditer(s):
            q = m[0]
            if s.count(q)!=1:
                continue
            before, after = s[:m.start()], s[m.end():]
            if before.endswith(('不满','低于','不到','未达到','不及','不足','少于','未获','未过','不超过','未超过','超过','未达','除','不','未','非','至少','不再')):
                continue
            if pattern in (HALF,FRACTION):
                if not VOTE.search(after[:24]) or after.startswith(('以下','以上','至','到')):
                    continue
                if pattern is HALF:
                    if q=='过半数':
                        return ['过半数',q,[1,2]]
                    return ['比例下限',q,[1,2]]
                d,n = map(value,m.groups())
                if 0<n<d<=100:
                    return ['比例下限',q,[n,d]]
                continue
            v = value(m[1])
            if not 0<v<=10**9:
                continue
            if pattern is MULTIPLE:
                hi=value(m[2])
                if v<hi<=1000:
                    return ['倍数罚款',q,[v,hi]]
            elif pattern is AGE:
                if v<=100 and not before.endswith(('不足','超过','已','未','满')):
                    return ['未满周岁' if q.startswith(('不满','未满')) else '年满周岁',q,[v]]
            elif pattern is BOUND:
                if m[2] in ('米','人','名') and after.startswith(('次','数','额','工','次以上','民币','平方','范围','宽','以下','或者以上')):
                    continue
                return ['数量上限' if q.startswith(('不超过','不得超过','最长')) else '数量下限',q,[v]]
            elif pattern is LEAD:
                if v<=3650:
                    return ['提前量',q,[v]]
            elif pattern is PERCENT:
                if v<100 and not re.search('增速|增长率|增幅|涨幅|幅度|浮动|上浮|下调|调增|调减|下降率|增减|同比|环比',before[-20:]):
                    return ['比例下限' if q.startswith(('不得低于','不低于','不少于')) else '比例上限',q,[v,100]]
            elif pattern is CAP:
                if '以上' not in before[-12:] and not before.endswith(('万','千','百','至','到','、','，','和','或者')):
                    return ['罚款上限',q,[100*v]]


def render(tag, kind, vals):
    f, th = 'check_'+tag, 'rule_'+tag
    if kind == '倍数罚款':
        lo,hi = vals
        base = 101
        a,b = lo*base,hi*base
        return f'''def {f} := scaledBand {lo} {hi}
theorem {th} (base paid : Nat) :
    {f} base paid = true ↔ 0 < base ∧ {lo} * base ≤ paid ∧
      paid - {lo} * base ≤ {hi-lo} * base :=
  scaled_offset {lo} {hi} base paid (by decide)
example : ({f} 101 {a-1}, {f} 101 {a}, {f} 101 {b}, {f} 101 {b+1}, {f} 0 0) =
    (false, true, true, false, false) := by decide'''
    if kind == '过半数':
        return f'''def {f} := moreThanHalf
theorem {th} (total yes : Nat) :
    {f} total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : ({f} 6 3, {f} 6 4, {f} 5 3, {f} 5 6, {f} 0 0) =
    (false, true, true, false, false) := by decide'''
    if kind in ('比例下限','比例上限'):
        n,d = vals
        if kind=='比例下限':
            op,lemma,test = 'fractionMin','fraction_min_gap','false, true, true'
            gap = f'{n} * total - {d} * part'
        else:
            op,lemma,test = 'fractionMax','fraction_max_excess','true, true, false'
            gap = f'{d} * part - {n} * total'
        return f'''def {f} := {op} {n} {d}
theorem {th} (total part : Nat) :
    {f} total part = true ↔ 0 < total ∧ part ≤ total ∧ {gap} = 0 :=
  {lemma} {n} {d} total part
example : ({f} {d} {n-1}, {f} {d} {n}, {f} {d} {n+1}, {f} 0 0, {f} {d} {d+1}) =
    ({test}, false, false) := by decide'''
    n, = vals
    if kind=='提前量':
        return f'''def {f} := leadDifference {n}
theorem {th} (actual : Nat) : {f} actual = 0 ↔ actual = {n} :=
  lead_exact {n} actual
example : ({f} {n-1}, {f} {n}, {f} {n+1}) = (-1, 0, 1) := by decide'''
    if kind in ('罚款上限','数量上限'):
        op,lemma,test = 'ceilingMet','ceiling_excess','true, true, false'
        gap = f'actual - {n} = 0'
    elif kind in ('年满周岁','数量下限'):
        op,lemma,test = 'floorMet','floor_gap','false, true, true'
        gap = f'{n} - actual = 0'
    elif kind=='未满周岁':
        op,lemma,test = 'younger','younger_gap','true, false, false'
        gap = f'0 < {n} - actual'
    else:
        raise ValueError(kind)
    return f'''def {f} := {op} {n}
theorem {th} (actual : Nat) : {f} actual = true ↔ {gap} :=
  {lemma} {n} actual
example : ({f} {n-1}, {f} {n}, {f} {n+1}) = ({test}) := by decide'''
