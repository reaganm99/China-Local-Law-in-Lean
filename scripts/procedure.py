"""提取规范词后明示的时间、共同办理、费用、方式及依据。保留前文供核实适用范围。"""
import re
from conditional import SKIP,FILTER,AVOID,STOP,BAD_PREFIX
from branches import EXTRA

MODES={'及时':'及时办理','立即':'立即办理','当场':'当场办理','按时':'按时办理','定期':'周期办理',
       '每年':'逐年办理','书面':'书面方式','如实':'如实提供','无偿':'无偿办理','免费':'免费办理',
       '会同':'会同办理','按照':'依指定依据办理','依照':'依指定依据办理','根据':'依指定依据办理',
       '向社会':'社会公开','向公众':'公众公开','向社会公众':'社会公众公开'}
KINDS=set(MODES.values())
GUIDE=r'(?:按照|依照|根据)[^，；。：]{1,48}?(?:规定的程序|规定的期限|规定的时间|规定的标准|规定的要求|规定的条件|有关规定|的规定|管理权限|职责分工|各自职责|规定)'
TOGETHER=r'会同[^，；。：]{2,41}?(?:部门|政府|机关|单位|组织|机构|委员会)'
RULE=re.compile(r'([^。；：！？]{0,114}?)(应当|必须)('+GUIDE+'|'+TOGETHER+r'|及时|立即|当场|定期|每年|按时|书面|如实|无偿|免费|向社会公众|向社会|向公众)([^，；。！？：]{3,95})[，。；]')
# 只对明示动作建模，排除修饰语可能与后续文字连成其他词的情形。
BAD=re.compile(r'但|另有|下列|前条|视情|原则上|按照其|前述|以外|不适用|除非|免予|免于|豁免|另有|不再|从其|情形之一|方可|必要时|之一的|依法免|[;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]|兵役|动员令|作战|警械|安防|侦查|强制隔离|强制传唤|烟花爆竹')
BAD_START=re.compile(r'^(?:的|，|、|或|和|及|与|等|内|中|外|除|后|前|不|由|是|有|为|按其|以外|以上|规定|条例|办法|且|再|性|间|限|率|段|部分|所属|所在地|依法设立的|之前|之后|以及|其他有关部门)')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q):
        return
    context,word,mode,act=m.groups()
    if STOP.search(context+mode) or STOP.search(act) or BAD_START.search(act) or BAD_PREFIX.match(context):
        return
    if context.count('，')>2 or act.endswith(('的','时','后','前','期间','过程中','阶段','情况下','以及','并且','或者','同时','并','为','之日起')):
        return
    if mode.startswith('向') and not act.startswith(('公布','公告','公示','发布','公开')):
        return
    if mode=='书面' and not act.startswith(('报告','通知','答复','告知','说明','征求','征询','提出','报送','申请','回复','反馈','答辩','送达','记录','确认','告示','作出')):
        return
    if mode.startswith('会同') and not act.startswith(('制定','拟订','编制','组织','建立','开展','确定','提出','加强','划定','公布','安排','实施','推进','研究','设立','指导','统筹','调查','审核','完善','做好','对','根据','依照','按照','及时')):
        return
    if mode[:2] in ('按照','依照','根据') and not act.startswith(('办理','履行','实施','开展','进行','组织','提供','缴纳','缴付','报送','编制','建立','采取','执行','制定','提交','向','对','申请','设置','支付','报','作出','落实','定期','及时','如实','配备','登记','参加','做好','管理','使用','保护','加强','保存','给予','实行','核发','公开','承担','建设','予以','补偿','赔偿','收取','审查','处理','安排','公布','签订','确定','处置')):
        return
    if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in (context,mode,act)):
        return
    return context,word,mode,act


def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('应当' in x or '必须' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID)):
        return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part):
            continue
        q=m[0]
        data=parse(q)
        if data:
            context,word,mode,act=data
            label=MODES[mode if mode.startswith('向') else mode[:2]]
            return [label,q,[len(context),len(mode),len(act)]]

INTRO = '''import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

'''
METHOD={'及时':'time','立即':'time','当场':'time','按时':'time','定期':'period','每年':'period',
        '书面':'written','如实':'truthful','无偿':'free','免费':'free','会同':'joint',
        '按照':'basis','依照':'basis','根据':'basis','向社会':'publicNotice',
        '向公众':'publicNotice','向社会公众':'publicNotice'}


def render_clause(tag,kind,quote):
    lead,word,mode,act=parse(quote)
    method=METHOD[mode if mode.startswith('向') else mode[:2]]
    return f'''def check_{tag} : Rule := ⟨.{method}, "{lead}", "{mode}", "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .complete ↔ fulfilled check_{tag} e :=
  complete_iff check_{tag} e
example : tests check_{tag} =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl'''
