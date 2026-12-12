"""核对行动及其明示的合法性、优先性、时效和办理方式。"""
import re
from conditional import SKIP,FILTER,AVOID,BAD_PREFIX,STOP
from branches import EXTRA
from measures import BAD
from restrictions import BLOCK
from catalogues import BAD as SENSITIVE

CATEGORIES={
'行动合法性核对': ('依法依规','依法','依规'),
'行动优先性核对': ('优先','优先予以'),
'行动时效性核对': ('及时','立即','定期','按时','当场','适时','提前','限期','及时予以'),
'办理程度核对': ('严格','充分','全面','切实','有效','积极','主动','认真','妥善','科学合理','合理','科学','规范','逐步','统一','公平','公正','平等','公开公平公正'),
'行动与明示依据核对': ()}
KINDS=set(CATEGORIES)
MODES={m:k for k,v in CATEGORIES.items() for m in v}
GUIDE=r'(?:按照|依照|依据|根据|按)[^，。；：]{0,54}?(?:规定的程序|规定的期限|规定的时间|规定的标准|规定的要求|规定的条件|有关规定|的规定|管理权限|职责分工|各自职责|规定|标准|规范|程序|要求|原则|职责|权限|方案|计划|条件|法律法规|的决定|的意见|的需要|的安排|的实际情况|的内容|的办法|的范围|的规则|的规划|的用途)'
RULE=re.compile(r'([^。；：！？]{0,86}?)(应当|必须)('+'|'.join(sorted(MODES,key=len,reverse=True))+'|'+GUIDE+r')([^，。；：！？]{3,94})[，。；]')
VERB=re.compile('^(?:办理|受理|履行|实施|开展|进行|组织|提供|缴纳|缴付|发放|缴存|报送|报请|编制|设置|设立|建立|完善|健全|采取|执行|制定|制订|确定|提交|审查|审议|监督|决定|安排|保存|保管|保护|保障|予以|给予|申请|使用|利用|改造|接受|通知|落实|维护|做好|承担|登记|支付|管理|公开|公告|公布|报告|及时|补偿|征求|协调|调解|统筹|建设|推进|推动|行使|控制|实行|开通|处理|交纳|发给|签订|购置|记录|建档|存放|宣传|支持|恢复|配合|参加|纳入|遵守|遵循|配备|配置|征收|供给|补助|列入|划拨|检查|核查|加强|指导|促进|修订|修复|选择|补充|改进|说明|载明|提出|出具|移交|归档|审定|报批|评估|公示|查处|委托|备齐|协助|优化|听取|研究|回答|答复|核实|告知|报备|备案|兑现|改正|统计|收取|补贴|查验|列明|标明|列支|计收|偿还|分配|考核|预留|满足|清理|回收|保留|实现|运用|参与|吸纳|考虑|审理|解决|选用|引导|调动|推广|发挥|尊重|规范|创造|帮助|防止|纠正|保证|发展|构建|鼓励|改善|培训|备份|履约|对[^，]{2,60}(?:进行|作出|采取)|向[^，]{1,40}(?:支付|送达)|将[^，]{2,52}(?:纳入|移送|记入|交给|送达|存入))')
FRAG=re.compile(r'^(?:依法|的|地|、|和|或|与|及|等|而|从|由其|此|其|性|力度|方式|原则|规定|有关规定|程序|要求|标准|规范性|义务|职责|权利|权限|以下|方面|其他|范围|之一|本条|上述|并|按照其|或者|为主|行使的|不|前述|有关部门|自行决定是否)|之前|之日|以后|期间$|过程中$|以上$|之后$|条件下$|过程中|原则$|以外|经批准|未经|作为依据|并将|并向|并由|并在|并按|并对|并报|以及|[、的及时前后或与向和为并]$|按照其|下列|方可|未按|应予|申请的|以下情形')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BLOCK.search(q) or BAD.search(q):return
    lead,word,marker,act=m.groups()
    if STOP.search(lead+marker+act) or BAD_PREFIX.match(lead) or lead.count('，')>2:return
    if re.search('提出意见的|其余|未履行|所谓|督促其|责任追究|不得|说明本|要求其|义务人未|规定的其他|免予|未能|违反|未按照|责令|依法追究|依照前|另有|前款|视情|《[^》]*$|^[（(]',lead):return
    if FRAG.search(act) or not VERB.match(act):return
    if marker in MODES and act.startswith(('管理的','执行的','处理的','采取的','合理的','履行的')):return
    if marker not in MODES and re.search('进行|办理|拟订|给予|配合|执行|管理的|办理的|履行的|提供|开展|并将|采取|下列|实施|建立|参加|申请|[，、]以及',marker):return
    if any(s.count(i)!=s.count(j) for s in (lead,marker,act) for i,j in [('（','）'),('《','》'),('(',')')]):return
    return MODES.get(marker,'行动与明示依据核对'),lead,marker,act

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or not ('应当' in x or '必须' in x):return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,AVOID,EXTRA,SENSITIVE)):return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part) or BLOCK.search(part):continue
        data=parse(m[0])
        if data:return [data[0],m[0],list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

'''
ROLES={'行动合法性核对':'lawful','行动优先性核对':'priority','行动时效性核对':'timing',
       '办理程度核对':'quality','行动与明示依据核对':'reference'}


def render_clause(tag,kind,quote):
    label,lead,marker,act=parse(quote)
    mode=ROLES[label]
    flags=', '.join('.met' if v==mode else '.pending' for v in ROLES.values())
    return f'''def check_{tag} : Rule := ⟨"{lead}", .{mode}, "{marker}", "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ fulfilled check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [{flags}, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl'''
