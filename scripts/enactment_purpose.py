"""地方性法规制定条款。将目的、明示依据及本地实际分栏核对，不解读被援引的法律。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

LABEL={(True,True):'制定目的与依据及本地背景核对',(True,False):'制定目的与明列依据核对',
       (False,True):'制定目的与本地前提核对',(False,False):'制定目的中多项目标核对'}
KINDS=set(LABEL.values())
HEAD=re.compile(r'(为了|为)([^。；：]{4,332})[，,](?:特)?制定本(?:条例|办法|规定|规则|守则|实施办法|实施细则|细则)。')
BASIS=re.compile(r'(?:根据|依据|依照|按照|遵照).{2,192}')
LOCAL=re.compile(r'(?:结合|联系)[^，,]{0,30}(?:实际|实际情况|具体情况|实际需要|具体实际)')
PUNCT=re.compile(r'[，,]')
REJECT=re.compile(r'涉及国家秘密|涉密|保密|血液|生物|临床|动物|病毒|传染|养殖|疫情|疾病|医药|用药|药物|检验|检疫|检测|防护|应急|毒|危险|监控|警察|武装|枪|弹药|战时|军事|侦查|治安|作战|攻击|安检|防卫|安防|军队|暴力|军人|爆|安全防范|消防|预警|防空|生化|恐怖|样本|战备|特种设备|已经|出于|；|;|：|:|“根据')
def parse(q):
    z=HEAD.fullmatch(q)
    if not z or any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE,REJECT)):return
    parts=PUNCT.split(z[2])
    if any(not 2<=len(s)<=195 or s.count('《')!=s.count('》') or s.count('（')!=s.count('）') or s.count('“')!=s.count('”') for s in parts):return
    local=parts.pop() if parts and LOCAL.fullmatch(parts[-1]) else ''
    basis=parts.pop() if parts and BASIS.fullmatch(parts[-1]) else ''
    if not 1<=len(parts)<=12 or not local and not basis and len(parts)<2:return
    if any(s.startswith(('以','和','或','以及','及','根据','依照','依据','按照','遵循','结合','联系','制定','《','等','有关','依照','在','通过','从')) or s.endswith(('的','、','与','及','等','和')) or re.search('实际情况|结合本|依据《|法律法规的规定|，制定|根据《|依法制定|\\b及\\b|制定本',s) for s in parts):return
    if len(set(parts))!=len(parts) or any(len(s)<4 for s in parts):return
    if basis and not re.search('法|规定|决定|意见|章程|条例|宪章|办法|规章|要求|决议|规则|纲要|政策|制度|细则|文件|《',basis):return
    if basis and any(w in basis for w in ('结合本','结合实际','联系本','制定本','为依据')):return
    if basis and (basis.count('《')!=basis.count('》') or '、根据' in basis):return
    if any(s in (local,basis) for s in parts):return
    return LABEL[bool(basis),bool(local)],parts,basis,local
def select(text):
    if not text.startswith('第一条　'):return
    q=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if any(w in q for w in ('/-','-/','http',chr(96)*3,'�')):return
    r=parse(q)
    if r:return [r[0],q,[len(r[1]),*map(len,r[1]),len(r[2]),len(r[3])]]


# 对未能逐项拆开的复合目的，只把原文的整组目标作为一个输入。
COMPOUND='首条整组目的和明示背景核对'
KINDS.add(COMPOUND)
def compound(q):
    from scoped_acts import ADMIN_BLOCK, balanced
    if ADMIN_BLOCK.search(q) or not balanced(q) or re.search(r'[\[\]{}|#*_<>\x00-\x1f]|\.mark|PAGE|http|/-|-/|�|紧急救援|处置程序|征兵|军|警戒|武装|安全检查|军事|操作规程|技防|急救技术|技术防范|救治|医学|防空|网络安全|医疗技术|防爆|动植物|武器|警用|枪|战时|防范措施|兵役|安保|安检|救援技术|疾病|采集|血液|健康检查',q):return
    m=re.fullmatch(r'(?:为了|为)([^。；：]{4,430})[，,](?:特)?制定本(?:条例|办法|规定|规则|细则|实施办法|实施细则|守则)。',q)
    if not m:return
    prefix=m[1]
    local=basis=''
    background=re.search(r'[，,]((?:结合|联系|根据)[^，,。]{0,38}(?:实际情况|实际|实际需要|具体情况|实际需要和具体情况))$',prefix)
    if background:
        local=background[1]
        prefix=prefix[:background.start()]
    source=re.search(r'[，,]((?:依照|依据|根据|按照|遵照|参照).{2,260})$',prefix)
    if source:
        basis=source[1]
        prefix=prefix[:source.start()]
        if not re.search('法|条例|规定|办法|决定|规章|规则|细则|纲要|政策|文件|意见|要求|制度|《',basis):return
        if re.search('结合|联系本|制定本|应当|可以|必须|不得|禁止|实施本',basis):return
    if len(prefix)<4 or re.search('结合本|制定本|实际情况|依据|根据|应当|可以|必须|不得|禁止|依照|按照|参照|联系本|^此|[，,、和或及等与]$',prefix):return
    if any(not balanced(z) for z in (prefix,local,basis)):return
    return COMPOUND,[prefix],basis,local

def compound_select(text):
    if not text.startswith('第一条　'):return
    plain=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '。' not in plain:return
    q=plain.split('。',1)[0]+'。'
    r=compound(q)
    if r:return [r[0],q,[1,len(r[1][0]),len(r[2]),len(r[3])]]

# 只核对第一条明示的公共政策目标、立法依据和地方背景。保留并列目标及其共同限定。
POLICY_AIM='首条公共目的和立法依据分栏核对'
GOAL_KINDS={POLICY_AIM}
KINDS.update(GOAL_KINDS)
def policy_goal(q):
    from scoped_acts import balanced
    m=HEAD.fullmatch(q)
    if not m or any(p.search(q) for p in (SKIP,EXTRA,FILTER)):return
    if re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff“”]|\.mark|PAGE|http|�|[：:；;]|^为此|技术流程|采样|标本|实验|试验|化验|药品生产|工艺|检测方法|操作规程|繁殖|繁育|工程技术|检验方法|病毒|遗传技术|技术要求|技术规范|防护用品|配制|消毒|采集血|血液|实验室|采血|传染病防治技术|技术防范|装备|弹药|作战|武器|枪|爆破|军事设施|战术|战时|军火|训练|部署|武装|技术手段|安全检查|侦查|防爆|预警系统|监测系统|处置程序|防御设施|网络攻击|反恐|排查|制备|应当|不得|必须|可以|禁止|下列|除外|适用范围',q):return
    goals=m[2]
    local=basis=''
    bg=re.search(r'[，,]((?:结合|联系|根据)[^，,]{1,39}(?:实际情况|实际|具体情况|实际需要|实际和需要))$',goals)
    if bg:local=bg[1];goals=goals[:bg.start()]
    ref=re.search(r'[，,]((?:根据|依照|遵照|参照|依据|按照)[^，,]{3,230})$',goals)
    if ref:
        basis=ref[1];goals=goals[:ref.start()]
        if not re.search('法|条例|规定|办法|规则|规章|《|政策|决定|细则',basis):return
    if not basis and not local:return
    if not re.match('促进|增强|构建|加强|增进|发挥|提高|推进|推动|防止|鼓励|保障|维护|保护|规范|建立|完善|预防|培育|弘扬|改善|贯彻|加快|传承|倡导|发展|引导|实现|优化|有效|统筹|支持|巩固|坚持|深入|落实|确保|减少|健全|制止|合理|适应|进一步',goals):return
    if re.search(r'实际情况|根据|依照|依据|按照|参照|结合本|联系本|制定本|[，,、的和及与或]$',goals):return
    if not all(balanced(z) for z in (goals,basis,local)):return
    return POLICY_AIM,[goals],basis,local

def policy_goal_select(text):
    if not text.startswith('第一条　'):return
    q=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    r=policy_goal(q)
    if r:return [r[0],q,[1,len(r[1][0]),len(r[2]),len(r[3])]]

PURPOSE_SET='立法目的中相邻的多项目标'
PURPOSE_KINDS={PURPOSE_SET}
KINDS.update(PURPOSE_KINDS)
AIM_START=re.compile(r'^(?:保护|加强|推动|保障|发展|维护|规范|促进|提高|增进|落实|贯彻|增强|推进|引导|改善|适应|预防|防止|减少|制止|完善|传承|弘扬|坚持|支持|确保|保证|巩固|鼓励|加快|建立|健全|实现|治理|构建|加大|发挥|深化|激发|优化|节约|防治|有效|服务|提升|防范|惩治|遏制|加速|倡导|建设|培育|培植|繁荣|合理|进一步|强化|推进|推行|全面|深入|统一|增进|控制|管理|扩大|科学|保持|协调|推进|严格|动员|加快|扶持|保卫|体现|营造|巩固|利用|防御|开发|推行|适应|推动|消除|发挥|妥善|做好|倡导|创建|筑牢|发展|实行|实施|坚持|监管|引领|提高|便利)')
def purpose_span(q):
    from scoped_acts import balanced
    from consequence_checks import SKIP,EXTRA,FILTER
    if re.search(r'["/\\#*<>{}\[\]|]|技术操作|侦查|武器|化学品|实验|基因|微生物|培养|制备|感染|繁殖|攻防|病原|处置方法|毒素|战斗|军队|安检|警报|暴力袭击|反恐|涉及国家秘密|爆炸|传染|采血|标本|致病|毒品|放射|射击',q) or any(r.search(q) for r in (SKIP,EXTRA,FILTER)):return
    goals=re.split('[，,]',re.sub(r'^为了?', '',q))
    if not 2<=len(goals)<=12:return
    for item in goals:
        if not 4<=len(item)<=115 or not AIM_START.match(item) or not balanced(item):return
        if re.search('制定本|法》|根据|依照|按照|《|结合|联系本|依据|规定的|应当|可以|不得|下列|依据|作为|[:：]|[与和及、或的为]$',item):return
    return PURPOSE_SET,goals,'',''
def purpose_span_select(text):
    if not text.startswith('第一条　'):return
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not re.match('^为了?',body) or '制定' not in body:return
    head=re.split('[，,](?=根据|依照|依据|按照|遵照|参照|结合|联系|特制定|制定|依宪|遵循|经|依《|贯彻实施《)|[。；;]',body)[0]
    spans=list(re.finditer('[^，,]+',head))
    for n in range(min(len(spans),12),1,-1):
        for start in range(len(spans)-n+1):
            q=head[spans[start].start():spans[start+n-1].end()]
            if len(q)>275 or body.count(q)!=1:continue
            r=purpose_span(q)
            if r:return [r[0],q,[len(r[1]),*map(len,r[1])]]

INTRO='''import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

'''

def render_clause(tag,kind,quote):
    typ,goals,basis,local=purpose_span(quote) if kind in PURPOSE_KINDS else policy_goal(quote) if kind in GOAL_KINDS else compound(quote) if kind==COMPOUND else parse(quote)
    assert typ==kind
    fields=', '.join('"'+s+'"' for s in goals)
    opt=lambda s:'some "'+s+'"' if s else 'none'
    return f'''def check_{tag} : Rule :=
  ⟨[{fields}], {opt(basis)}, {opt(local)}⟩
theorem rule_{tag} (e : Review) :
    linked check_{tag} e = true ↔ e.sameVersion = true ∧ check_{tag}.goals ≠ [] ∧
      (∀ g ∈ check_{tag}.goals, e.supported g = true) ∧
      (∀ s, check_{tag}.basis = some s → e.traced s = true) ∧
      (∀ s, check_{tag}.background = some s → e.identified s = true) :=
  linked_iff check_{tag} e
set_option maxRecDepth 4096 in
example : tests check_{tag} =
    [true, false, false, false, false, {str(not basis).lower()}, {str(not local).lower()}, false] := by rfl'''
