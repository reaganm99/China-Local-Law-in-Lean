"""对条文明示的倡导、提倡、鼓励和支持逐一查询，保留不同用词。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

TERMS={'鼓励':'encourage','支持':'support','倡导':'advocate','提倡':'promote'}
PAIRS={'鼓励和支持':('鼓励','支持'),'鼓励、支持':('鼓励','支持'),
       '鼓励并支持':('鼓励','支持'),'鼓励支持':('鼓励','支持'),
       '支持和鼓励':('支持','鼓励'),'支持、鼓励':('支持','鼓励'),
       '倡导和鼓励':('倡导','鼓励'),'提倡和鼓励':('提倡','鼓励'),
       '提倡、鼓励':('提倡','鼓励')}
KINDS={'单项政策用词核对','两项政策用词核对'}
FRONT=re.compile(r'(本市|本省|本自治区|本自治州|本州|本区|本县)?('+'|'.join([*PAIRS,*TERMS])+r')([^。；：]{3,135})[。；]')
STOP=re.compile(r'[\\/#*|\x00-\x1f"<>\ue000-\uf8ff]|应当|必须|不得|禁止|严禁|免除|不予|可以|具体办法|下列|有权|奖励|补贴|无须|鼓励|支持|倡导|提倡|不能|给予|依法享受|享有|应由|但|前款|前项|有关规定的|（[一二三四五六七八九十0-9]+）')
def parse(q):
    m=FRONT.fullmatch(q)
    if not m:return
    area,word,topic=m.groups()
    area=area or ''
    if STOP.search(topic) or topic.count('，')>2:return
    if re.search('，(?:对|由|本市|本省|市、|省、|县级|按照|依照|国家|市人民|各级|县人民|乡镇人民|人民政府|给予|有关部门|依法给予|经批准|以外|市政府|任何|有条件的地方|具体|并可|设区|为其|其|除|需要|可以|属于|可|应|须|要|不得|禁止|如果|符合|实行|同时|并由)',topic):return
    if topic.startswith(('性','与','及','、','并','和','以外','的','政策','方面','工作','措施','力度','或者','对象','等','为','在内','应','下','有下','除','但','符合下列')):return
    if topic.endswith(('的','为','方面','措施','下','等','以','和','或','以及','与','分别','关系','区域','方式','基础上','情形','范围内','之内','情况下','过程中','包括','进行','通过','由','对','依法','时','根据','条件下','有关规定')):return
    if any(topic.count(a)!=topic.count(b) for a,b in [('（','）'),('《','》'),('(',')'),('“','”')]):return
    keys=PAIRS.get(word,(word,))
    return ('两项政策用词核对' if len(keys)>1 else '单项政策用词核对'),area,word,topic,keys

def select(text):
    if not any(w in text for w in TERMS):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=FRONT.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:4]))]

INTRO='''import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

'''

def render_clause(tag,kind,quote):
    label,area,word,topic,keys=parse(quote)
    assert kind==label
    nextTerm='(some .'+TERMS[keys[1]]+')' if len(keys)>1 else 'none'
    cases=', '.join('.stated' if t in keys else '.notStated' for t in TERMS)
    return f'''def check_{tag} : Rule :=
  ⟨"{area}", "{topic}", .{TERMS[keys[0]]}, {nextTerm}⟩
theorem rule_{tag} (e : Evidence) (t : Term) :
    review check_{tag} e t = .stated ↔
    e.applies check_{tag} = .yes ∧ e.matchesTopic check_{tag} = .yes ∧
    (t = check_{tag}.main ∨ check_{tag}.paired = some t) :=
  stated_iff check_{tag} e t
example : tests check_{tag} =
    [{cases},
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl'''
