"""分开处理直接禁止、禁止擅自实施、未经特定手续不得实施的分句。"""
import re
from conditional import (SKIP, FILTER, AVOID, STOP, BAD_PREFIX)
from branches import EXTRA

KINDS={'直接禁止行为','擅自行为限制','须事先取得批准','须事先取得同意','须事先办理手续'}
RULE=re.compile(r'([^。；：！？]{0,90}?)(不得|禁止|严禁)([^。；：，！？]{3,90})[。；]')
TRIGGER=re.compile(r'([^，；。]{0,30}?)(未经[^，；。]{0,42}?(?:同意|批准|核准|授权|许可|登记|备案|审批|审查|验收|核准登记))(，?)')
BLOCK=re.compile(r'另有|有权|凡是|免予|除外|尚未|下列|以下情形|例外|但是|从其|其他情形|视情|不适用|有下|另行规定|前条|本款|例外|经批准后|不受|后方可|[;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]|[①②③④⑤⑥⑦⑧⑨⑩]|兵役|安防|警械|侦查|人防工程|人民防空|爆竹|烟花|易燃易爆|射击|弹弓|弓弩|危险化学|危险物品|易燃物品|防护设备|爆炸|强制隔离|隔离治疗|生物制剂|操作方法|防护设施|器械操作|危险技术|弹药|猎捕|捕猎|猎具|毒饵|制备|核设施|违禁品|军事|保密设施|有毒物质|火工品|鉴定胎儿|胎儿性别|超声技术|组织培养|种子繁育|转基因|疫病|防疫|检疫|活体|培植|菌株|微生物|病虫害|药物|致病|毒物|接种|毒品|动植物病害|生物技术|生物安全|消毒技术|有害生物|引爆|侵入信息|互联网攻击|入侵|安全漏洞')
NO_LEAD=re.compile(r'要求|严令|责令|规定|标志|设置|标识|含有|表明|名录|公布|加强|明确|宣传|督促|属于|关于|除|认可|通知|下达|告知|指定|应予|不予|违反|未经|不得|经批准|由其|认定|以上的|被依法|任何情况下|没有取得|未取得|未办理|未履行|经同意|未按|未获|未经|且$|并$|对其$|不$|除非|是指|依法被|予以|已经|不准|限制|条款|禁止性|劝阻|适用|设置|公示|执行|公告|责成|包括|其余|需要|构成')
NO_ACTION=re.compile(r'^(?:[的性，、；]|从事下列|少于|高于|低于|大于|小于|限制在|超过|迟于|早于|多于|为期|作为|是|在此|有下|有以|区域|范围|时间|期间|事项|目[录标]|规定|项目|名录|行为|活动的|擅自$|采用下列|不再|由其|由|享受|参加下列|实施下列|适用|或者|进行下列|进入下列|予以|违反本|违反前|使用下列|按前|不超过|发布下列|水域|路段|地段|通行的|从事以下|采取下列|设置下列|含有以下|有如下|有本|有其他|从事的|在下列|在规定的|从事法律|按照|被)|擅自|另有|除.+外|可以|有下列|前款|原则上|所列行为|依法除外|经批准|的除外|第[一二三四五六七八九十]+条|属于|限制性规定|本条|未取得|未经')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BLOCK.search(q) or '下列' in q or '所称' in q:
        return
    lead,word,act=m.groups()
    if BAD_PREFIX.match(lead) or STOP.search(lead) or STOP.search(act) or lead.count('，')>1:
        return
    if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in (lead,act)):
        return
    if word!='不得' and lead and not lead.endswith(('，','内','中','期间','范围内','区域','区域内','一律')):
        return
    gate=TRIGGER.fullmatch(lead)
    qualifier=''
    label='直接禁止行为'
    if gate:
        subject,qualifier,comma=gate.groups()
        if NO_LEAD.search(subject) or act.startswith('擅自') or re.search('或者|以及|而|、|未按|通过',qualifier):
            return
        if qualifier.endswith('同意'):label='须事先取得同意'
        elif qualifier.endswith(('批准','核准','审批')):label='须事先取得批准'
        else:label='须事先办理手续'
    elif NO_LEAD.search(lead):
        return
    elif act.startswith('擅自'):
        label='擅自行为限制'
        qualifier='擅自'
        act=act[2:]
    if len(act)<3 or NO_ACTION.search(act) or act.endswith(('的','时','前','后','期间','下列行为','下列情形','等情形')):
        return
    return label,lead,word,qualifier,act

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not any(w in x for w in ('不得','禁止','严禁')) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,BLOCK)):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        data=parse(q)
        if data and x.count(q)==1:
            label,lead,word,qualifier,act=data
            return [label,q,[len(lead),len(qualifier),len(act)]]

INTRO = '''import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

'''
TYPES={'直接禁止行为':'.direct','擅自行为限制':'.unilateral','须事先取得批准':'.prior .approval',
       '须事先取得同意':'.prior .consent','须事先办理手续':'.prior .procedure'}


def render_clause(tag,kind,quote):
    label,lead,word,qualifier,act=parse(quote)
    route=TYPES[label]
    if route=='.direct':
        middle='.conflict, .conflict, .conflict'
    elif route=='.unilateral':
        middle='.notTriggered, .pending, .conflict'
    else:
        middle='.notTriggered, .conflict, .pending'
    return f'''def check_{tag} : Rule := ⟨{route}, "{lead}", "{qualifier}", "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .conflict ↔ conflictFacts check_{tag} e :=
  conflict_iff check_{tag} e
example : tests check_{tag} =
    [.conflict, {middle}, .notTriggered, .notTriggered, .pending, .pending] := by rfl'''
