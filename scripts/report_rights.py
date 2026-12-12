"""将面向单位或组织与个人的列明举报、投诉等权利拆成可独立核对的选项。"""
import re
from conditional import SKIP,FILTER,AVOID
from branches import EXTRA
from catalogues import BAD
ACTS={'劝阻':'dissuade','劝告':'advise','制止':'stop','投诉':'complain','举报':'report','检举':'denounce',
      '控告':'accuse','反映':'inform','报告':'notify','监督':'oversee','批评':'criticize'}
KINDS={'组织及个人监督权核对','单位及个人监督权核对'}
ACTOR=r'任何(单位|组织)(?:和|或者|或|、)个人'
RULE=re.compile(r'([^。；：]{0,68}?)('+ACTOR+r')([^。；：]{0,92}?)有权([^；。：]{2,115})[。；]')
VERB=r'(?:'+'|'.join(ACTS)+')'
LIST=VERB+r'(?:(?:、|和|或|或者|及|以及)?'+VERB+r'){0,4}'
FRONT=re.compile('('+LIST+r')([^，]{3,102})')
BACK=re.compile(r'([^，]{0,101}?)('+LIST+r')')
CHANNEL=re.compile(r'(?:向|向其|向所在地|直接向)([^，]{2,65}?(?:机关|单位|部门|人民政府|委员会|机构|管理局|执法局|管理处|组织|办公室|政府|办事处|服务中心))$')
LIMIT=re.compile(r'另有|其中|除外|前款|上述|不适用|但是|如有|例外|其他情形|严禁|不得|应当|禁止|必须|可以|无权|有下列|有权机关|责令|依照前|不准|有权利|不需要|刑事|依法追究|强制|扣押|刑罚|及时|事故现场|紧急|实施救助|执法权|有权的|予以奖励|有权部门|有权组织|有权人员|出具|采取措施|无人机|受伤|射击|防空|反恐|网络安全|攻击|侦查|军|毒|危险|捕杀|治安|卫星|保卫|报警|安检|枪|检测|药物|病|传染|疫|菌|血液|医学|生物|野生动物|人身|殴打|暴力|管制|伤害|持械|袭击|[;:!?“”"\\#*<>【】①②③④⑤⑥⑦⑧⑨⑩]|[（(][一二三四五六七八九十0-9]+[)）]')
UNSAFE=re.compile(BAD.pattern.replace('违反|','').replace('未按|','').replace('不履行|',''))
def parse(q):
    m=RULE.fullmatch(q)
    if not m or q.count('有权')!=1 or LIMIT.search(q):return
    before,group,who,left,right=m.groups()
    if before and (not before.startswith(('对','发现')) or not before.endswith('，')):return
    if '任何' in before+left+right or '的权利' in right or re.search('除|无权|不受|但|并对|，并向|负责|拒绝|不予|，向',right):return
    if left and not left.startswith(('均','都','有','对','发现','认为','，','在','进行','负有')):return
    if '，' in right:return
    v=BACK.fullmatch(right)
    recipient=''
    if v:
        subject,verbs=v.groups()
        if subject and re.search(r'(?:进行|予以|依法|加以)$',subject):
            subject=re.sub(r'(?:进行|予以|依法|加以)$','',subject)
        ch=CHANNEL.search(subject)
        if ch:recipient=ch[1]
        if ('向' in subject and not ch) or (subject and not subject.startswith(('对','向','就','针对','依法','予以','进行'))):return
        if not subject and not before and not re.search('对|发现|行为|损害|破坏|违反',left):return
        if subject and re.search(r'以及$|或者$|和$|及$|、$|并$|其$|的$|并向|后|^(?:对|向|针对|就)$',subject):return
        if not (before or left or subject):return
        position='后置'
    else:
        v=FRONT.fullmatch(right)
        if not v:return
        verbs,subject=v.groups()
        if not subject.endswith(('行为','活动','现象','问题','人员','违法事实','违法建设','违法建筑','行为人','违法事件','违法情形','违法事项')):return
        if re.match('对|向|和|、|及|并|或者|或|其|等|的|依法|以及|由|提出|进行|予以|[，]',subject):return
        position='前置'
    if re.search(VERB,subject) or re.search('，|适用|程序',subject):return
    acts=re.findall(VERB,verbs)
    if recipient and any(a in ('制止','劝阻','监督','批评','劝告') for a in acts):return
    if re.search('制止|举报|检举|控告|投诉|报告|反映|劝阻',left):return
    if not acts or len(acts)!=len(set(acts)) or not any(a in acts for a in ('举报','投诉','检举','控告','报告','反映')):return
    if any(t.count(i)!=t.count(j) for t in (before,left,subject,recipient) for i,j in [('（','）'),('《','》'),('(',')')]):return
    return who+'及个人监督权核对',before,group,left,right,verbs,recipient,acts,position

def select(text):
    if '有权' not in text or '任何' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,UNSAFE)):return
    for q in re.findall(r'[^；。]+[；。]',x):
        if x.count(q)!=1:continue
        data=parse(q)
        if not data:continue
        label,b,g,l,r,v,c,a,p=data
        return [label,q,[len(b),len(g),len(l),len(r),len(v),len(c),len(a),int(p=='前置')]]

INTRO = '''import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

'''

def render_clause(tag,kind,quote):
    label,before,holder,left,right,verbs,recipient,acts,position=parse(quote)
    assert kind==label
    org='组织' in holder
    role='organization' if org else 'unit'
    channel=f'some "{recipient}"' if recipient else 'none'
    group='.listed, .unlistedHolder' if org else '.unlistedHolder, .listed'
    outcomes=['.listed' if x in acts else '.unlistedAct' for x in ACTS]
    first=', '.join(outcomes[:6])
    rest=', '.join(outcomes[6:])
    other='.wrongChannel' if recipient else '.listed'
    tail=', '.join('.'+ACTS[x] for x in acts[1:])
    return f'''def check_{tag} : Rule := ⟨.{role}, "{before+holder+left}", "{right}",
    .{ACTS[acts[0]]}, [{tail}], {channel}⟩
theorem rule_{tag} (e : Evidence) (h : Holder) (a : Act) :
    review check_{tag} e h a = .listed ↔ covered check_{tag} e h a :=
  covered_iff check_{tag} e h a
example : tests check_{tag} =
    [{group}, {first},
     {rest}, {other}, .outside, .outside, .pending, .pending] := by rfl'''
