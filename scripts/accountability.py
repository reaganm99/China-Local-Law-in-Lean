"""核对地方条文的处分分支和明示的责任人员，单独保留序号项。"""
import re,json
from conditional import SKIP,FILTER
from branches import EXTRA
from catalogues import BAD as SAFETY
from index import ORDERED

KINDS={'列举行为处分核对','列举行为行政处分核对','履职行为处分核对','履职行为行政处分核对'}
# 保留风险主题筛选。责任条文本身需要识别“违反”“不履行”等表述。
SENSITIVE=re.compile(SAFETY.pattern[SAFETY.pattern.index('检疫'):])
GUARD=re.compile('冲突|另有|除外|未构成|尚不构成|不构成|免于|免予|不予处分|无需|但是|不适用|例外|另行规定|刑事处罚|前款|其中|视情|必要时|从重|从轻|减轻|或者给予|或者依法给予|并可|可以|核事故|动物|疾病|麻醉|毒素|护理操作|传染|菌|种质|繁育|药剂|医用|疫|国防|武装|安全保卫|捕猎|化学危险品|易燃物|列举情形之外|[“”"\\#*<>【】①②③④⑤⑥⑦⑧⑨⑩]')
NUMBER=re.compile(r'（([一二三四五六七八九十]+)）')
HEAD=re.compile(r'([^。；：;:]{2,130}?)(有下列行为之一的|有下列情形之一的|有下列情形之一|有下列行为之一|有下列行为的|有下列情形的)[，,]([^。；：;:]{0,110}给予(?:行政)?处分)([；;](?:构成犯罪的[，,](?:由司法机关)?依法追究(?:其)?刑事责任|依法追究刑事责任))?[：:]')
SINGLE=re.compile(r'([^。；：;:]{4,154}?的)[，,]([^。；：;:]{0,105}给予(?:行政)?处分)[。；;]')
PEOPLE=re.compile('人民政府|工作人员|国家机关|公职人员|国家工作人员|管理部门|主管部门|行政部门|有关部门|行政机关|监督机构|执法人员|监察机关|有关机关|有关单位|其他部门|国家机关及其|法律法规授权|权力机关|事业单位|行政管理人员|管理机构')
CONDUCT=re.compile('玩忽职守|滥用职权|徇私舞弊|失职渎职|不履行|未履行|不依法履行|不正确履行|未依法履行|不按照规定履行|未按规定履行|违反本条例|违反本规定|违反本办法|徇私枉法|索取|弄虚作假')
BLOCK=re.compile(r'另行|前述|按前|发生事故|特殊情况|经批准的|追究刑事责任|并处|罚款|责令|造成严重后果的，|下列|其余|以上规定|以下行为|的，依|对其给予|拒不改正|通报批评|批评教育|处分|本条第|应当|情节严重|行政处罚|不服')
RECIPIENT=re.compile(r'^(?:由([^，,；。]{2,48}?))?(?:按照管理权限|依照管理权限|按管理权限|按照人事管理权限|依法)?[，,]?(?:对([^，,；。]{2,54}?)[，,]?)?(?:按照管理权限|依照管理权限|按管理权限|按照人事管理权限|依法|依法依规)?给予(行政)?处分$')
BAD_ACTOR=re.compile('责令|可以|批评|应当|依法对|对其|予以|给予|决定对|的，|先行|另按|视情|根据|视其|情节|告诫|调整|逾期|处分|处罚|责成|提出|按照|依照|从重|移送|没收|不予|除外')
PERSON=re.compile('人员|领导|责任人|负责人|当事人|工作者|直接责任者|直接负责者|责任者|行为人|主管人|主管领导')
def details(clause):
    m=RECIPIENT.fullmatch(clause)
    if not m:return
    authority,person,admin=m.groups('')
    if authority:
        if BAD_ACTOR.search(authority) or '对' in authority or not authority.endswith(('机关','部门','政府','单位','组织','委员会','机构','监察机关','管理局','管理机构','办事处')):return
    if person and (BAD_ACTOR.search(person) or not PERSON.search(person)):return
    return authority,person,admin

def parse(q):
    if GUARD.search(q) or not PEOPLE.search(q):return
    m=HEAD.match(q)
    if m:
        actor,link,outcome,other=m.groups('')
        if '之一' not in link or BLOCK.search(actor) or not PEOPLE.search(actor):return
        marks=list(NUMBER.finditer(q))
        if not 2<=len(marks)<=12 or marks[0].start()!=m.end():return
        if [ORDERED.get(i[1]) for i in marks]!=list(range(1,len(marks)+1)):return
        facts=[]
        for i,a in enumerate(marks):
            end=marks[i+1].start() if i+1<len(marks) else len(q)
            item=q[a.end():end]
            if not 3<=len(item)<=157 or item[-1] not in ('；;' if i+1<len(marks) else '。'):return
            if re.search('[。：；;:]|下列|另有|免于|处分|逾期拒不改正的，',item[:-1]):return
            facts.append(item[:-1])
        if len(set(facts))!=len(facts):return
        prefix='列举行为'
    else:
        m=SINGLE.fullmatch(q)
        if not m:return
        actor,outcome=m.groups()
        if not PEOPLE.search(actor) or not CONDUCT.search(actor) or BLOCK.search(actor) or NUMBER.search(actor):return
        if actor.startswith(('并','但','经','对于前','同时','或者','其中','除','以及','以上')):return
        facts=[actor]
        prefix='履职行为'
    data=details(outcome)
    if not data:return
    authority,target,admin=data
    if any(t.count(i)!=t.count(j) for t in [actor,outcome,*facts] for i,j in [('（','）'),('《','》'),('(',')')]):return
    return prefix+admin+'处分核对',actor,outcome,authority,target,facts

def select(text):
    if '给予处分' not in text and '给予行政处分' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,SENSITIVE,GUARD)):return
    if '下列' in x:
        q=x
    else:
        q=x.split('。',1)[0]+'。'
        m=SINGLE.match(q)
        if not m:return
        q=m[0]
    if x.count(q)!=1:return
    info=parse(q)
    if info:
        kind,actor,outcome,authority,target,facts=info
        return [kind,q,list(map(len,[actor,outcome,authority,target,*facts]))]

INTRO = '''import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

'''

def render_clause(tag,kind,quote):
    label,actor,outcome,office,target,facts=parse(quote)
    assert kind==label
    lead=actor if len(facts)>1 else ''
    admin='行政处分' in kind
    form='administrative' if admin else 'discipline'
    cases='.wrongForm, .matched' if admin else '.matched, .wrongForm'
    a='.wrongOffice' if office else '.matched'
    b='.wrongPerson' if target else '.matched'
    def opt(x):
        return f'some "{x}"' if x else 'none'
    return f'''def check_{tag} : Rule := ⟨"{lead}", "{outcome}", {opt(office)}, {opt(target)}, .{form},
    "{facts[0]}", {json.dumps(facts[1:],ensure_ascii=False)}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ supported check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [{cases}, .outside, .noGround, {a}, {b}, .pending, .pending, .pending] := by rfl'''
