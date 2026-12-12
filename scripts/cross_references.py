"""核对“从其规定”的转致对象。只分析归档的地方条文，不填入外部规则的内容。"""
import re
from conditional import SKIP, FILTER
from branches import EXTRA
from catalogues import BAD as SENSITIVE
from referrals import BLOCK

LABELS={'责任转致核对':'liability','处罚转致核对':'penalty','另有规定转致核对':'alternative','已有规定转致核对':'existing'}
KINDS=set(LABELS)
RULE=re.compile(r'([^；。：！？]{0,132}?，)?([^；。：，！？]{2,128}?)(已经作出|已作出|已经有|已有|已经明确|已明确|已经规定|已规定|另有|有|作了|作出|另作|另作出|作有|明确规定)([^；。，：！？]{0,22}?)的，从其规定[。；]')
BASIS=re.compile('法律|法规|规章|上位法|国家|本省|省人民政府|自治区|本市|《[^》]{2,48}》')
FORBID=re.compile('法律文书|违反|按照|负责|企业|个人|公民|组织|单位|适用|一方|当事人|涉及|部门负责|作出的|解释|人员|条例规定|给予|属于|需要|相关主体|当事|依照|主管|义务|当事人|合同约定|发布|执行|确定|应当|可以|必须|行政处罚权|受理|从事|经批准|按照|收取|交纳|没有|尚未|未作|未规定|未对|未予|不再|不作|不得|另有|[\s;:,]')
REJECT=re.compile('无效|不适用|尚未|未规定|未作|未有|未设|并处|未经|缺乏|参照|前款|如无|没收|免于|另有约定|没有|不予|例外|不受|另行|但是|下列|其中|从重|从轻|除外|除.+外|罚款|应当|责令|可以|根据前|\bhttp|[;:!?【】①②③④⑤⑥⑦⑧⑨⑩“”"\\#*<>]|[（(][一二三四五六七八九十0-9]+[)）]|自主约定')
OBJECTS={'法律责任','责任','相应的法律责任','行政法律责任','相应法律责任','法律责任规定','责任规定','行政处罚','处罚','处罚规定','行政处罚规定','相应处罚规定','相应的处罚规定','具体处罚规定','相应行政处罚规定','行政处罚的规定','处罚的规定','相应的行政处罚规定','行政处罚决定','其他处罚规定','规定','明确规定','其他规定','具体规定','相应规定','相关规定','特别规定','不同规定','特殊规定','明确的规定','相应的规定','其他的规定'}
SOURCES=re.compile(r'^(?:《|有关|相关|其他|上位法|法律|法规|规章|国家|本省|本市|本自治区|省|市|自治区|国务院|地方性法规)')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or REJECT.search(q) or BLOCK.search(q):return
    scope,basis,trigger,subject=m.groups('')
    if scope.count('，')>2 or scope.startswith(('如无','并','除','同时','其中','但','或者','未')):return
    if not SOURCES.search(basis) or not BASIS.search(basis) or FORBID.search(basis):return
    if not scope and '对' not in basis and '违反' not in q and not basis.startswith(('国家','本省','法律','法规','《','有关法律')):return
    if any(t.count(i)!=t.count(j) for t in (scope,basis) for i,j in [('（','）'),('《','》'),('(',')')]):return
    if re.search('^(?:有|另有|已有|已经有|已经作出|已作出|另作|另作出|作出|作了|作有)$',trigger):
        if not subject.endswith('规定') or subject not in OBJECTS:return
    elif not (subject in OBJECTS or (not subject and trigger.endswith('规定'))):return
    if '责任' in subject or basis.endswith(('法律责任','行政责任')):label='责任转致核对'
    elif '处罚' in subject or basis.endswith('处罚'):label='处罚转致核对'
    elif trigger.startswith('另'):label='另有规定转致核对'
    else:label='已有规定转致核对'
    return label,scope,basis,trigger,subject

# “违反”与“另有”是本类型要核对的触发条件。排除其余受限表达。
UNSAFE=re.compile(SENSITIVE.pattern.replace('违反|','').replace('另有|',''))
def select(text):
    if '从其规定' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA)) or UNSAFE.search(x):return
    for q in re.findall(r'[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO = '''import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

'''

def render_clause(tag,kind,quote):
    label,scope,basis,trigger,subject=parse(quote)
    assert kind==label
    topic=LABELS[label]
    cases=', '.join('.refer' if k==topic else '.pending' for k in LABELS.values())
    return f'''def check_{tag} : Rule := ⟨"{scope}", "{basis}", "{trigger+subject}", .{topic}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .refer ↔ directs check_{tag} e :=
  refer_iff check_{tag} e
example : tests check_{tag} =
    [{cases}, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl'''
