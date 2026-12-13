"""区分直接负责的主管人员与其他直接责任人员。另核处分权限，不判断犯罪。"""
import re
from alternatives import SKIP,FILTER,EXTRA,HAZARDS,BAD
from stated_aims import STOP
from occasion_rules import RISK

KINDS={'处分对象及实施权限核对','处分对象与直接责任核对'}
UNSAFE=re.compile(RISK.pattern.split('|罚金')[0])
RECIPIENT=r'(直接负责的主管人员)(和|、|及|以及|或者)(其他直接责任人员|其他直接责任人|其他直接负责人员)'
FORM=re.compile(r'([^。]{0,263}?)对(其)?'+RECIPIENT+r'(，?)(由[^，。：；]{2,53}?)?(依法|依纪依法|依法依规|按照管理权限依法|按照有关规定|按照规定|依法依纪|依照有关规定)?(给予行政处分|给予处分|予以处分|予以行政处分)([。；：:，])')
DENY=re.compile('建议|可以|由其申请|涉嫌犯罪|构成犯罪|不构成|应予|不予|免于|从轻|从重|减轻|视情节|视情况|情节严重的除外|除外|免予|并非|不应|是否|从严|依次|由其决定|不承担|经.*申请|不受|有权向|不得给予|不宜|可对|不再|应否|必要时|刑事|拘留|故意伤害|伤亡|安全防范|罚款|罚金|治安|处以|没收|依法给予赔偿|轻微|非法所得|吊销|有关人员建议|给予处分的|“|”|《|》')
def parse(q):
    m=FORM.fullmatch(q)
    if not m or STOP.search(q) or UNSAFE.search(q) or DENY.search(q):return
    lead,whose,first,link,second,comma,office,basis,action,stop=m.groups('')
    if not lead or len(lead)<4 or '对直接负责' in lead or '对其直接负责' in lead:return
    if not lead.endswith(('，','；','并','同时','的','应当','依法','机关','部门','单位','政府','组织','机构','权限','规定','职权','会','行政机关')):return
    if lead.endswith(('不','不得','可以','拒绝','免予','提请','应建议','建议','除','应当建议')):return
    if office and (not re.search('机关|部门|单位|政府|组织|机构|委员会|主管|所在|任免|监察|行政|管理|按照职权|有权',office) or '给予' in office):return
    if stop in ('：',':') and not re.search('下列|之一|情形',lead):return
    if stop=='，':return
    if '或者' in link or '处分' in lead or '给予' in lead or re.search('作出处理|可由|视其|依情节|从宽|不再|相应处理|下列.*除|建议|补救措施|应当根据情节|有权提出|移交|转交|可以由',lead):return
    if not re.search('的，|情形|行为|违反|玩忽职守|逾期|情节|构成|不履行|不改正|未改正|出现|责令|造成|根据|应当|未按照|不予|有下列',lead):return
    return ('处分对象及实施权限核对' if office else '处分对象与直接责任核对'),lead,whose,first,link,second,comma,office,basis,action,stop

def select(text):
    if '直接负责的主管人员' not in text or '处分' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,BAD)):return
    for sentence in re.findall('[^。]+。',x):
        match=FORM.match(sentence)
        if not match:continue
        q=match[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

'''

def render_clause(tag,kind,quote):
    label,lead,_,_,_,_,_,office,basis,disposition,_=parse(quote)
    assert kind==label
    org='some "'+office+'"' if office else 'none'
    last='.wrongOffice, .pending' if office else '.supervisorBranch, .supervisorBranch'
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", {org}, "{basis+disposition}"⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .supervisorBranch ∨ review check_{tag} e = .otherBranch) ↔
      identified check_{tag} e :=
  identified_iff check_{tag} e
example : tests check_{tag} =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, {last}] := by rfl'''
