"""按项核对清单。每一项都保留原文，不把列举的权利或职权解释成必须行使。"""
import re,json
from conditional import SKIP,FILTER
from branches import EXTRA
from index import ORDERED

KINDS={'清单义务适用','清单禁止适用','清单权利适用','清单职权适用','清单许可适用','清单职责适用'}
MARK=re.compile(r'（([一二三四五六七八九十百]+)）')
BAD=re.compile(r'除外|另有|不适用|但是|除非|应当免|免于|免予|无需|不必|视情|情形之一|前条|下列之一|至少一|任选|以下之一|任意一|可以不|有下列|无需|方可|不得不|不应当|违反|未按|不履行|未履行|未提供|未提交|不符合|不遵守|拒绝|[;"\\#*<>【】①②③④⑤⑥⑦⑧⑨⑩]|检疫|临床|医疗机构|治疗|育种|菌株|病媒|遗传资源|中药材|疫苗|活体|病害|农药|农作物品种|医疗器械|生物|疫情|药品|危险物品|危化品|毒品|兵役|军事|公安|武装|警务|武器|安保|侦查|防卫|安防|安全防范|防爆|治安|危险化学品|爆竹|反恐|弹药|枪支|防护装置|防范设施|技术防范|网络安全|保密|入侵|计算机病毒|攻击|放射性|危险废物|活性物质|消防设施|消防器材|危险物|引爆|爆炸|化学品|易燃|易爆|燃爆|刺刀|管制刀具|毒物|放射源|制造毒|麻醉|有毒|侵入|电击|防护系统|安全检查|检测装置|防御装置|防护装备|安检设备|管制器具|杀伤|捕猎|猎具|有害生物|药剂|放射|细胞|化学制剂|育苗|繁殖|菌种|技术操作|消毒|污水处理工艺|动物防疫')
PREFIX=re.compile(r'^(?:但|或者|并且|然而|因此|否则|除|其中|根据前款|前款|本款|对上述|有下列|未|违反|禁止性|不得有下列情形之一)')
RULES=[
 ('清单权利适用',r'(?:依法)?(?:享有|享受|具有|行使)(?:以下|下列)(?:基本)?(?:权利|权益|待遇|优惠待遇|优惠政策|保障|服务|便利|优待)：'),
 ('清单职权适用',r'(?:依法)?(?:行使|具有|享有|履行)(?:以下|下列)(?:职权|权限|权力|管理权限)：'),
 ('清单职责适用',r'(?:依法)?(?:履行|承担|负责|行使|具有|负有)(?:以下|下列)(?:工作职责|监督职责|管理职责|法定职责|职责|职能|任务|工作|义务|责任)：'),
 ('清单禁止适用',r'(?:禁止|不得|严禁)(?:有|实施|进行|从事|作出|组织|举办|采取|开展)?(?:以下|下列)[^，。；：]{0,24}(?:行为|事项|活动|情形|作业)：'),
 ('清单许可适用',r'可以(?:依法)?(?:采取|采用|通过|开展|提供|申请|办理|使用|享受|获得|选择|从事|参加|行使|实施|进行|组织|委托|享有|实行|设立|以|在)(?:以下|下列)[^，。；：]{0,16}(?:方式|措施|形式|活动|事项|途径|方法|权利|权力|手段|职权|工作|服务|项目|优惠政策|范围|内容|待遇|条件|奖励|扶持|支持|便利|资助|补助|优待|补贴)：'),
 ('清单义务适用',r'(?:应当|必须)(?:依法|分别|按照各自职责|严格|共同|重点|及时|向[^，；：。]{2,25})?(?:遵守|履行|执行|符合|做到|满足|提交|提供|采取|包括|载明|具备|落实|遵循|做好|开展|加强|承担|组织|建立|完善|制定|实行|负责|施行|保护|办理|列明|公开|公布|包含|明确|坚持|保证|进行|实施|告知|列入|实行|报送|遵照|考虑|推行|保障|收集|设置|确定|提供|维护|安排|设立|公示|配备|采取|说明|登记|记载|注明|审查|编制|达到|形成|标明|出具|完成)(?:以下|下列)[^，。；：]{1,20}：')]
RULES=[(kind,re.compile(pat+'$')) for kind,pat in RULES]
def parse(q):
    marks=list(MARK.finditer(q))
    if not 2<=len(marks)<=16 or [ORDERED.get(m[1]) for m in marks]!=list(range(1,len(marks)+1)):
        return
    head=q[:marks[0].start()]
    if not 5<=len(head)<=130 or head.count('：')!=1 or '。' in head or '；' in head or PREFIX.search(head) or BAD.search(q):
        return
    if re.search('不属于|没有|不具备|不享有|未能|未履行|无权|不具有|不予|之一|未提交|不提供|不予办理|不符合|不接受|不得拒绝|责令|以外|仅限|未经|不再|可以不|为主|[一二三四五六七八九十0-9]项以上|之一的|选择其一',head):
        return
    kind=next((k for k,rx in RULES if rx.search(head)),None)
    if not kind:return
    if kind=='清单职责适用' and (head.endswith('义务：') or '应当' in head or '必须' in head):
        kind='清单义务适用'
    if kind=='清单义务适用' and re.search('以下(?:两|三|四|五|六|七|八|九|十)项之一|不应|不得|禁止|任选|可以|无须|不须|不需|不独立',head):return
    if kind in ('清单权利适用','清单职权适用','清单职责适用') and re.search('不得|禁止|可以|不得|无权|不应',head):return
    if kind in ('清单权利适用','清单职权适用') and '应当' in head:return
    items=[]
    for i,m in enumerate(marks):
        end=marks[i+1].start() if i+1<len(marks) else len(q)
        item=q[m.end():end]
        if item[-1:]!=('；' if i+1<len(marks) else '。') or not 2<=len(item[:-1])<=174 or re.search('。|：|；|[①②③④⑤⑥⑦⑧⑨⑩]',item[:-1]):return
        items.append(item[:-1])
    if len(items)!=len(set(items)):return
    if any(t.count(a)!=t.count(b) for t in [head,*items] for a,b in [('（','）'),('《','》'),('(',')')]):return
    return kind,head,items

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '（一）' not in x or not x.endswith('。') or len(x)>1050:return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,BAD)):return
    for q in re.findall(r'[^。]+。',x):
        data=parse(q)
        if not data or x.count(q)!=1:continue
        kind,head,items=data
        return [kind,q,[len(head)]+list(map(len,items))]

INTRO = '''import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

'''
MODES={'清单义务适用':'duty','清单禁止适用':'prohibition','清单权利适用':'right',
       '清单职权适用':'power','清单许可适用':'option','清单职责适用':'responsibility'}
EFFECTS={'right':'listedRight','power':'listedPower','option':'availableOption','responsibility':'assignedResponsibility'}


def render_clause(tag,kind,quote):
    label,head,items=parse(quote)
    mode=MODES[label]
    if mode=='duty':
        examples='.met, .unmet, .pending'
    elif mode=='prohibition':
        examples='.prohibitedAct, .met, .pending'
    else:
        examples=', '.join(['.'+EFFECTS[mode]]*3)
    body=json.dumps(items,ensure_ascii=False)
    return f'''def check_{tag} : Rule := ⟨.{mode}, "{head}", {body}⟩
theorem rule_{tag} (e : Evidence) (k : Nat) (s : String)
    (h : check_{tag}.items[k]? = some s) (a : eligible e s) :
    review check_{tag} e (k+1) = resolve .{mode} (e.acted s) :=
  applicable check_{tag} e k s h a
example : tests check_{tag} =
    [.invalidIndex, {examples}, .excepted, .pending, .outside, .outside, .pending] := by rfl'''
