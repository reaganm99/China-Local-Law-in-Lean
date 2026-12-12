"""仅核对原文明示的按期最低次数。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from check_amounts import number
PERIOD={'年':'year','月':'month','季度':'quarter','周':'week','星期':'week','半年':'halfYear','学期':'semester','学年':'schoolYear','届':'term'}
KINDS={'分期最低次数核对'}
RULE=re.compile(r'([^；。：]{2,137}?)(至少)?(每个?)('+'|'.join(PERIOD)+r')([^。，；：]{0,39}?)([一二三四五六七八九十两1-9])次([^，。；：]{0,40})[，。；]')
REJECT=re.compile('不超过|不多于|不高于|至多|一般|适当|特殊情况|视情况|可以|或者每|达到|原则上|下列|另行|前项|本条|未按|以上|以下|[;:!?]|侦查|安保|治安|公安|监控|警务|安检|设施操作|防护设施|体检|疾病')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or REJECT.search(q):return
    lead,before,mark,period,verb,n,tail=m.groups('')
    if re.search('[0-9一二三四五六七八九十百两零〇点.．]$',verb) or '每' in lead+verb+tail:return
    if len(re.findall('至少|不少于|不低于',before+verb))!=1:return
    act=re.sub('至少|不少于|不低于|应当|必须','',verb)+tail
    if not act or re.search('不低于.*?年|以外|经费|时间|不得|或者|最多|未|不必|无需|除外|不少于.+?人|前述|同一|[（(][一二三四五六七八九十0-9]+[)）]',q):return
    if not re.search('召开|举行|举办|开展|报告|检查|组织|评议|审查|参加|培训|学习|研究|考核|听取|接待|探视|履职|走访|联系|评估|会商|议事|活动|审计|通报|会议|审议|指导|讨论|视察|进行|检查',act+lead):return
    if any(t.count(a)!=t.count(b) for t in (lead,verb,tail) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return '分期最低次数核对',lead,before,mark,period,verb,n,tail,number(n)

def select(text):
    if '每' not in text or '次' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:-1]))+[info[-1]]]

INTRO='''import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

'''

def render_clause(tag,kind,quote):
    label,lead,before,mark,period,verb,n,tail,num=parse(quote)
    assert label==kind
    unit=PERIOD[period]
    a='met' if unit=='year' else 'wrongPeriod'
    b='met' if unit=='month' else 'wrongPeriod'
    return f'''def check_{tag} : Rule := ⟨"{lead}", .{unit}, {num}, "{verb+n}次{tail}"⟩
theorem rule_{tag} (x : Record) :
    review check_{tag} x = .met ↔ x.period = .{unit} ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough {num} k := met_iff check_{tag} x
example : tests check_{tag} =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .{a}, .{b}] := by rfl'''
