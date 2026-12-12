"""核对同一规范词统领的两个步骤，另处理后段明示的禁止。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

SPLIT=re.compile(r'([^。；：]{1,108}?)(应当|必须)([^。；：，]{2,88})，(并且|并|同时|不得|)([^。；：，]{2,88})[。；]')
NEG=re.compile(r'应当|不得|必须|可以|应予|应由|可由|无须|应依|有权|否则|以便|只有|若|禁止|不应|无需|方可|下列|情形之一|除非|违反|擅自决定是否|（[一二三四五六七八九十0-9]+）|“|”|[\x00-\x1f"\\/#*|<>]')
WEAK=re.compile(r'^(?:在|于|自|至|按|按照|依照|根据|依|从|对|除|凡|如|对于|为了|因|基于|为此|当|通过|由|经|每当|向|随|就|参照|遵照|依据).*(?:内|前|后|时|之日|之日起|按照|依照|规定|规定的|要求|程序|职责|办法|标准|条件|范围|权限|原则|需要|基础上|情况下|为准|基础|为主|情况|期间|方式|范围内|期限内|分工|实际|流程|依据|权限内|同时|期间内|情形|计划|时间|过程中)$')
TAIL=re.compile(r'需要|外的|的|时候|时|之内|情况|原则上|按照|依法|分别|经|认为|例如|为|和|或者|及|以及|等|以外|前提下|情况下|前后|之后|以前|以内|之日起|以便|如下|根据|之后|之前|之日|之时|方可|期间|年内|日内|个月内|天内|内的')
ACTION=re.compile(r'^(?:依法|及时|定期|严格|切实|积极|主动|认真|统一|共同|逐步|不断|进一步|全面|持续|大力|有效|深入|加快|分别|重点|科学|合理|充分|广泛|适时|提前|立即|正确|自觉|如实|妥善|按时|书面|依规|向社会|向公众){0,2}'
                  r'(?:建立|完善|健全|制定|报送|提交|组织|开展|检查|处理|加强|落实|执行|遵守|遵循|履行|接受|配合|支持|鼓励|引导|宣传|实行|维护|保护|提供|推进|推动|公布|公开|公示|发布|报告|作出|告知|通知|征求|记录|登记|签订|编制|安排|实施|设置|设立|召开|出具|保存|培训|参加|支付|缴纳|办理|审查|审核|做好|清理|清除|协助|督促|监督|管理|指导|规范|配备|配置|建设|培育|推广|普及|扶持|划定|研究|确定|明确|报请|答复|收集|分析|评估|收取|纠正|制止|调查|整改|修复|标明|保守|保管|移交|申报|完成|补偿|补办|解决|排查|协调|推行|改进|运用|利用|培养|发展|维护|服从|尊重|爱护|倡导|提出|保障).{1,}$')
KINDS={'并列行动分别核对','同案两步履行核对','同案履行及禁止核对'}
def parse(q):
    m=SPLIT.fullmatch(q)
    if not m:return
    pre,verb,first,join,last=m.groups()
    if NEG.search(pre+first+last) or pre.endswith(('不','未','是否','认为','均不','不再','其','应','不应','不必','不予','不是','对于','尚未','可以不','须','以及','委托','的有关')):return
    if pre.count('，')>4 or any(part.count(a)!=part.count(b) for part in [pre,first,last] for a,b in [('（','）'),('《','》'),('(',')')]):return
    if WEAK.search(first) or any(TAIL.fullmatch(first[i:]) for i in range(max(len(first)-5,0),len(first))):return
    if first==last or last.startswith(('非','不','无','未','由','应','可','另有','且','但','或者','如果','在必要时','可以','不得','存在','确需','经批准的','视为','才','为此','有下列','须','对未')):return
    if first.startswith(('由','先由','分别由','经由','自','不','被','为下列','于每','经下列')):return
    if last.endswith(('的','的除外','的规定除外','除外','为限')):return
    if not join:
        if not ACTION.fullmatch(first) or not ACTION.fullmatch(last):return
        if re.search('下列|发生|其中|以便|以上|是指|可以|或者|通过|之一|等方式|视为|方式|其他情形|下达|需要|以下|造成|措施$|[^进]行的|等措施|行为的|后果|使其|切实做到|及时向|未按|违法的|不符合|不能|未能|不予|不得|达到|否则|但|从而',first+last):return
        return '并列行动分别核对',pre,verb,first,join,last
    return ('同案履行及禁止核对' if join=='不得' else '同案两步履行核对'),pre,verb,first,join,last

def select(text):
    if '，' not in text or ('应当' not in text and '必须' not in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall('[^。；]+[。；]',x):
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

'''

def render_clause(tag,kind,quote):
    label,pre,op,first,join,second=parse(quote)
    assert kind==label
    ban=join=='不得'
    form='mustNot' if ban else 'must'
    result=('.prohibited, .met, .bothFail, .missingFirst' if ban else
            '.met, .missingSecond, .missingFirst, .bothFail')
    return f'''def check_{tag} : Rule :=
  ⟨"{pre+op}", "{first}", "{join}", "{second}", .{form}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ complete check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [{result}, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl'''
