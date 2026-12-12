"""从义务分句核对公开、通知、报告、送达和报备要求，仅取明确的通报动作。"""
import re
from conditional import SKIP,FILTER,AVOID,BAD_PREFIX,STOP
from branches import EXTRA
from catalogues import BAD as HAZARDS
from measures import BAD
from restrictions import BLOCK
ACTIONS={
'公示公开要求':('公告','公布','公示','公开','披露','发布','向社会公开','向社会公布'),
'通知告知要求':('通知','告知','通报','告示','说明理由','书面答复','反馈','答复'),
'报告报送要求':('报告','报送','抄送','上报','报请','汇报','提交','报备'),
'文件送达要求':('送达','印发','分送','发送','送交','交付','发给','转交','转送'),
'登记备案要求':('备案','登记','存档','归档','记录','记载','载明','注明','列明')}
KINDS=set(ACTIONS)
WORDS={v:k for k,vs in ACTIONS.items() for v in vs if not v.startswith(('向','书面'))}
ALT='|'.join(sorted(WORDS,key=len,reverse=True))
DIRECT=re.compile(r'([^。；：！？]{0,88}?)(应当|必须)(及时|定期|立即|书面|如实|按时|依法|当场|每年|提前|主动|向社会公众|向公众|向社会|向全体业主|向社会各界)?('+ALT+r')([^，。；：！？]{2,75})[，。；]')
END=re.compile(r'([^。；：！？]{0,88}?)(应当|必须)(及时|定期|立即|书面|如实|按时|依法|当场|每年|提前|主动)?((?:将|把|向|在|对|于|自|报|通过|按照|依照|经)[^，。；：！？]{2,85}?)(及时|定期|立即|书面|如实|按时|依法|当场|每年|向社会公众|向公众|向社会|向全体业主|予以|进行)?('+ALT+r')[，。；]')
LAST=re.compile(r'([^。；：！？]{0,88}?)(应当|必须)(及时|定期|立即|书面|如实|按时|依法|当场|每年|提前|主动)?(向[^，。；：！？]{1,55}?(?:政府|部门|机构|单位|机关|当事人|申请人|管理人|居民|全体业主|委员会|会议|职工|社会|公众|个人|所有人|代表大会|常委会|大会|组织|利害关系人|权利人|投诉人|举报人|使用权人|经营者|申请者|全体成员))(及时|定期|立即|书面|如实|按时|依法|当场|每年)?('+ALT+r')([^，。；：！？]{2,72})[，。；]')
BAD_END=re.compile(r'未按|逾期|申请登记|不予|本条|的除外|视为|应由|方可|其它情形|采取下列|有权|不再|完成后|不受|前款|前条|本款|未及时|责令|同时符合|使用后|手续|前述|情形之一|规定的其他|无需|法律责任|免予|经其同意|依法追究|未经|[;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]')
NO_BODY=re.compile(r'^(?:登记|书|人|的|行为|和|与|、|及|等|并|后|前|机关|机构|部门|期间|时|时间|后果|之日|期满|或者|完毕|期限|表|者|地|制|事项的|单位|性|程序|处|证)|[予以]外|之后|报请批准|依法办理|[的及和前后与为并时或向对、]$|过程中$|以内$|之日起$|期间$|之后$|之前$|以及$|自行决定|以上$|以下$')
NO_PREFIX=re.compile('登记机关|备案机关|登记机构|备案机构|登记部门|地登记|违反|受到|提出申请|未经|不得|责令|除外|报送的|拒绝|通知的|未履行|只有|不予|本条|下列')
def parse(q):
    if BAD.search(q) or BLOCK.search(q) or BAD_END.search(q):return
    m=LAST.fullmatch(q)
    if m:
        lead,word,front,prefix,tail,verb,obj=m.groups('')
    elif (m:=END.fullmatch(q)):
        lead,word,front,prefix,tail,verb=m.groups('')
        obj=''
    elif (m:=DIRECT.fullmatch(q)):
        lead,word,front,verb,obj=m.groups('')
        prefix=tail=''
    else:return
    if BAD_PREFIX.match(lead) or lead.count('，')>2 or STOP.search(lead+prefix+obj) or NO_PREFIX.search(lead):return
    if obj and (NO_BODY.search(obj) or obj.startswith(('书面报告的','机关','有效期','事项有','事项中','期限为','本规定'))):return
    if prefix and re.search('报请|并|根据|批准后|同意后|完成后|依照前|下列|未按|除外|以外|^(?:按照|依照|经|通过).{1,22}(?:意见|时间|期限|方式|规定|要求|条件|申请|程序)$',prefix):return
    if verb in ('公开','公布','公示','发布') and obj.startswith(('征求','招标','选聘','招聘','拍卖','竞争','选拔','选择','转让','征集','处置','交易','征询','招募','选举','竞价','竞聘','出让','发包','招收','招租','发行','选取','评选','招考')):return
    if verb=='说明理由' and obj:return
    if front.startswith('向') and WORDS[verb]!='公示公开要求':return
    if any(t.count(a)!=t.count(b) for t in (lead,prefix,obj) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return WORDS[verb],lead,front,prefix,tail,verb,obj
def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('应当' in x or '必须' in x) or not x.endswith('。') or len(x)>1050:return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,HAZARDS)):return
    for part in re.findall(r'[^。；]+[。；]',x):
        if BAD.search(part) or BLOCK.search(part) or BAD_END.search(part):continue
        for m in re.finditer('[，。；]',part):
            q=part[:m.end()]
            if x.count(q)!=1:continue
            data=parse(q)
            if data:return [data[0],q,list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

'''
MODES={'公示公开要求':'publish','通知告知要求':'notify','报告报送要求':'report','文件送达要求':'deliver','登记备案要求':'register'}


def render_clause(tag,kind,quote):
    label,lead,front,before,tail,verb,after=parse(quote)
    mode=MODES[label]
    def option(t):
        return f'some "{t}"' if t else 'none'
    mid=', '.join('.met' if m==mode else '.missing' for m in MODES.values())
    marks='.missing, .pending' if front or tail else '.met, .met'
    return f'''def check_{tag} : Rule := ⟨"{lead}", {option(front)}, "{before}", {option(tail)}, .{mode}, "{verb}", "{after}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .missing ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [{mid}, .missing, .pending, {marks}, .outside, .pending] := by rfl'''
