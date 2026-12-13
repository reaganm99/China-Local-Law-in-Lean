"""按同一事项核对条款前件、责令机关、要求的改正内容及有无明示限期。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from stated_aims import STOP
from disciplinary_roles import UNSAFE

KINDS={'责令改正事项核对','责令限期改正事项核对','责令停止事项核对','责令恢复事项核对'}
START=re.compile(r'([^；。:：]{3,164}?)，由([^，；。:：]{1,78}?)(依法|按照职责分工|按照各自职责|依照各自职责|在各自职责范围内|按照管理权限|按职责分工|根据职责分工|按各自职责)?责令(限期|立即|及时|当场)?([^，；。：:]{2,60})[，；。]')
BLOCK=re.compile(r'可以|有权|不得|免予|不予|未予|另有|除外|从轻|减轻|从重|罚款|以上|以下|没收|给予处分|警告|刑事|对其违法|犯罪|公安|治安|追究|处罚|建议|扣押|查封|当场处罚|拒绝执行|拒不执行|关于|毒|放射|爆|武器|打击|疾病|防范|诊断|保密|注销|吊销|查处|监测|不应|行政强制|禁止下列|重伤|死亡|执法装备|查验设备|检查设施|应当先|应当责令|或者责令|后仍|尚未|需要责令|一经|造成事故|特别重大|应急|情节特别|依法撤销|有下列|下列|本款|前款|前条|前项|除非|但是|但书|违法所得|[“”《》]|(?:（|\()[一二三四五六七八九十0-9]+(?:）|\))')
OFFICE=re.compile(r'部门|政府|主管机关|机构|行政机关|委员会|人民法院|行政管理局|执法局|管理局|街道办事处|事业单位|主管单位|城市管理局|办公室|执法机关|审计机关|管理机关|有权机关|有关机关|行政管理机关|上级机关|监察机关|上级单位|所在单位|所属单位|原批准机关|审批机关|原审批机关|登记机关|登记管理机关|主管组织|机关|管理组织')
FIX={'改正','改正违法行为','改正其违法行为','改正违法违规行为','纠正','纠正违法行为','予以改正','其改正','整改','其整改','予以纠正','更正','改正或者限期改正','改正或者予以补救','消除影响','补办手续','补办有关手续','补办相关手续','重新办理','履行职责','清理','退还','拆除','修复','迁移','清除','补交','缴纳','补缴','补报','报送','履行','补偿','退回','补正','补种','归还'}
def parse(q):
    m=START.fullmatch(q)
    if not m or STOP.search(q) or UNSAFE.search(q) or BLOCK.search(q.replace('县级以上','县级').replace('区级以上','区级').replace('市级以上','市级')):return
    lead,office,division,deadline,act=m.groups('')
    if not lead.endswith(('的','规定','行为','情形','义务','要求')) or not re.search('违反|未|擅自|违法|不履行|不按照|拒不|逾期|非法|不符合|不按|不遵守|不配合|不执行|不改正|不服从|没有|拒绝|不及时|不落实|不办理|不缴纳|超出|不接受|不提供|不组织|未能|不履行',lead):return
    if re.search('责令|或者由|，由|除.*外|有下列|可由|分别由|，可|可以|之一|需要|则由|经批准|不属于|职责范围内应|按照.*办理|作出行政|承担责任|下列|依法处理|依法追究|已经|不服|能够|应当',lead):return
    if not OFFICE.search(office):return
    if not re.search('部门$|政府$|组织$|机构$|单位$|机关$|委员会$|局$|办事处$|办公室$|法院$|管理处$|主管部门$',office):return
    if re.search('依法|责令|通知|要求|处以|建议|予以|根据|依照|按照|履行|负责|配合|给予|撤销|提请|批准后|不予|并|行为人|报请|事后|处置|予以|规定|违法|向其|视情况|可|决定|移送',office):return
    if re.search('或者|并|和|、|及|由|之前|的$|后$|前$|未|拒|不改|限期|立即|[0-9]|[十百千]日|当事人|期限|采取|警示|责令|其他|履行.*协议|停产|关闭|停业|处罚|不能|停止使用|危险|排除|消除隐患|强制',act):return
    if any(v.count(a)!=v.count(b) for v in (lead,office,act) for a,b in [('（','）'),('(',')')]):return
    if act.startswith('停止') and len(act)>3:kind='责令停止事项核对'
    elif act.startswith('恢复') and len(act)>3:kind='责令恢复事项核对'
    elif act in FIX:kind='责令限期改正事项核对' if deadline=='限期' else '责令改正事项核对'
    else:return
    return kind,lead,office,division,deadline,act

def select(text):
    if '责令' not in text or '由' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,BAD)):return
    for sentence in re.findall('[^；。]+[；。]',x):
        m=START.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

TIMING={'':'unspecified','限期':'deadline','立即':'immediate','及时':'timely','当场':'onSite'}

INTRO='''import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

'''

def render_clause(tag,kind,quote):
    label,lead,office,division,deadline,act=parse(quote)
    assert label==kind
    timing=TIMING[deadline]
    unknown='pending' if deadline else 'matched'
    cases=', '.join('.matched' if not deadline or t==deadline else '.wrongTime' for t in TIMING)
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", "{office+division}", "{act}", .{timing}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .{unknown}, {cases}] := by rfl'''
