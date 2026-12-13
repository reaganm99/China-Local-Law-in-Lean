"""按连续的（一）（二）核对清单前两项，保留各项自身的条件和例外。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

HEAD=re.compile(r'([^。；：]{2,140})：（一）([^。；：]{2,165})；（二）([^。；：]{2,165})[；。]')
UNSAFE=re.compile(r'[\\/#*|\x00-\x1f"<>]|任选|选择其中|下列之一|以下之一|情形之一|其中之一|条件之一|行为之一|至少一|二者之一|统一解释|之一[，：]|（[一二三四五六七八九十0-9]+）')
NEED=re.compile(r'(?:应当|必须|须)(?:[^，。；：]{0,52})(?:履行|符合|遵守|提交|具备|遵循|执行|载明|包括|提供|报送|登记|开展|做好|注明|审查|检查|说明|列明|明确|公示|记载|公布|落实|承担|采取|包含|记明|告知|查明|记录|标明|公开|建立|核实)(?:下列|以下|如下|这些)?(?:[一-龥]{0,13})$')
BAN=re.compile(r'(?:禁止|不得有|严禁)[^，。；：]{0,32}(?:下列|以下)[^，。；：]{0,8}行为$')
LIST=re.compile(r'(?:包括|包含|分为|主要是|包括下列内容|包括以下内容|含有|主要职责是|主要职责|职责是|工作职责|具体职责|职责包括|职权是|主要职权|下列职责|以下职责|下列职权|以下职权|下列权利|以下权利|下列义务|以下义务|主要内容是|主要内容|范围是|范围包括|具体内容是|包括下列(?:[一-龥]{1,8})|包括以下(?:[一-龥]{1,8}))$')
K={'must':'列举前两项分别核对','ban':'列举前两项禁止核对','member':'列举前两项归类核对'}
KINDS=set(K.values())
def parse(q):
    m=HEAD.fullmatch(q)
    if not m:return
    pre,a,b=m.groups()
    if UNSAFE.search(pre+a+b) or a==b or pre.count('，')>4:return
    if any(t.count(o)!=t.count(c) for t in (pre,a,b) for o,c in [('（','）'),('《','》'),('(',')'),('“','”')]):return
    if re.search(r'可以|不必|不应|无须|不包括|不包含|不需|毋须|无需|免于|不予|例外|不适用|外的|不属于|不用|不得不|违反|不履行|有权选择|根据需要|分别按照|选择|是否|决定是否|不符合|不具备|或者是',pre):return
    if BAN.search(pre):mode='ban'
    elif re.search(r'不得|禁止|严禁',pre):return
    elif NEED.search(pre) and not re.search(r'提出|选择|酌情|[^履]行使|按需|视情况|之一|适当|程序|有权|决定|规定下列|作出下列|予以|分别|对应|处理|可以|任意',pre):
        if re.search('之一|或者$|或$|必要时|可不',a+b):return
        mode='must'
    elif LIST.search(pre):mode='member'
    else:return
    return K[mode],pre,a,b,mode

def select(text):
    if '（二）' not in text or '（一）' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1150 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for m in re.finditer(r'(?:^|[。；])('+HEAD.pattern+r')',x):
        q=m[1]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:4]))]

# 逐项处理列举的前两项。条件、外部转引和但书不在本段内补写。
ITEM_LABEL={'must':'按引导语核对前两项义务','ban':'按引导语核对前两项禁止事项','member':'按引导语核对前两项的归属'}
ITEM_KINDS=set(ITEM_LABEL.values())
KINDS.update(ITEM_KINDS)
ITEM_NUM=re.compile(r'（([一二三四五六七八九十百]+)）|\(([一二三四五六七八九十百]+)\)')
ITEM_BLOCK=re.compile(
    r'军事|军用|部队|警务|军队|危害.*设施|破坏.*设施|危害.*飞行安全|防爆|干扰.*信号|窃取|防暴|火控|猎具|弹弓|火药|野生动物捕|猎捕|威胁|机场净空|重大事故|安全防范|防护装备|炸药|警用|武力|隐蔽|打击|铁路安全|军民|有害生物|试剂|生物制品|病害|防疫|繁殖技术|标本|病理|农药使用技术|传染|有毒有害|射击|专用装备|枪械|武装|防护|安保|安全技术|消防设施|消防通道|消防设备|疏散|作业规程|危险物品|监视|检查站|巡逻|值守|核设施|'
    r'样品采集|标本|有害生物|人工繁殖|繁育|药物|疾病防治|采血|血小板|病虫|药品生产|药品研制|预警系统|监测设备|防治技术|放射源|'
    r'危化|安保|传染|安全防范|设施安装|病媒|遗传|配备.*器材|应急救援装备|消杀|染疫|检验方法|技术操作|动植物检|防控技术|种质|养殖技术|配方')
def pair_parse(q):
    from scoped_acts import plain_clause
    from enumerated_tests import group_mode
    marks=list(ITEM_NUM.finditer(q))
    if len(marks)!=2 or (marks[0][1] or marks[0][2])!='一' or (marks[1][1] or marks[1][2])!='二':return
    heading=q[:marks[0].start()]
    one=q[marks[0].end():marks[1].start()]
    two=q[marks[1].end():]
    if len(heading)<4 or heading[-1] not in '：:' or len(heading)>235 or re.search('[：:]',heading[:-1]):return
    if not 3<=len(one)<=335 or not 3<=len(two)<=335 or one[-1] not in '；;。' or two[-1] not in '；;。':return
    if ITEM_BLOCK.search(q) or not all(plain_clause('分项文字'+s) for s in (heading,one,two)):return
    if re.search('本条第|前项|前款|上述|上述各项|下列各款|前两项|前述|另有解释|上述各款|以下各项中|上款|本款|违反前|前条|上述行为',q):return
    if re.match('^(?:其中|或者|但是|并且|此前|上述|其余|其他情形|后者|另有规定的|前者|本项)',heading):return
    if re.search('^(?:以及|或者|其中|和|但|另有|上述|前者)|[，、]$|下列|如下|[:：]',one[:-1]) or re.search('^(?:以及|或者|其中|和|但|另有|上述|前者)|[，、]$|下列|如下|[:：]',two[:-1]):return
    if one[:-1]==two[:-1]:return
    route=group_mode(heading) if not re.search('[;；]',heading) else None
    # 先判断引导语本身的强制性。分别核对归属时不自动确认处罚或授权。
    if route=='prohibited' and not re.search('免除|除.*外|除外|例外|但|不在此限|主要是|情形之一的除外',heading):mode='ban'
    elif (route in ('role','duty') and not re.search(
            '任选|至少一|以下任一|选择|之一|可以|择一|应当鼓励|指导|支持|或有|有权|不得|禁止|但|条件的|违反|不遵守|未履行|免除|除外|不适用',heading)
          and not re.search('不得|禁止|选择一项|不必|无须|任选|择一|可以不|选取一种|免于',one+two)):mode='must'
    elif route or re.search('下列|以下|如下|包括|条件|范围|依据|主要有|来源|职责|标准|含义|事项|规定|内容|程序|对象|任务|权利|义务|方式|职权|用语|认定|情形|分为|行为|要求',heading):
        mode='member'
    else:return
    return ITEM_LABEL[mode],heading[:-1],one[:-1],two[:-1],mode

def pair_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '（一）' not in x and '(一)' not in x:return
    marks=list(ITEM_NUM.finditer(x))
    for i,m in enumerate(marks[:-1]):
        if (m[1] or m[2])!='一' or (marks[i+1][1] or marks[i+1][2])!='二':continue
        start=x.rfind('。',0,m.start())+1
        end=marks[i+2].start() if i+2<len(marks) and (marks[i+2][1] or marks[i+2][2])=='三' else x.find('。',marks[i+1].end())+1
        if not end:continue
        q=x[start:end].lstrip('\\\ue004')
        if x.count(q)!=1:continue
        r=pair_parse(q)
        if r:return [r[0],q,list(map(len,r[1:4]))]

# 存在复合条件、转引或限定的列举，只核对前两项分别是否命中。不推导列举后的处罚、义务或权利。
CONTEXT_ITEM='按共同前提逐项核对前两项归属'
CONTEXT_KINDS={CONTEXT_ITEM}
KINDS.update(CONTEXT_KINDS)
def context_parse(q):
    from scoped_acts import balanced
    from consequence_checks import SKIP,FILTER,EXTRA
    if not 14<=len(q)<=800 or any(p.search(q) for p in (SKIP,EXTRA,FILTER,ITEM_BLOCK)):return
    if re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff]|\.mark|PAGE|http|�|枪|火器|刀具|武器|弩|弹药|危险物品|暴力|杀伤|爆炸|爆破|烟花|火药|狩猎|捕猎|捕杀|配枪|实战|军|民兵|战备|防空|警用|武装|警戒|保卫|安全检查|反恐|安全技术|安检|网络安全|防范系统|预警|监控|威胁|隐匿|袭击|警械|警报|侦查|防护|破坏|涉密|窃取|技术秘密|侵犯系统|密码|病毒|细菌|病原|疫情|检疫|微生物|化验|实验|试验|菌种|基因|细胞|防疫|生化|毒品|医疗|传染|血液|动物疫|野生动物|动物防|药品|临床|疾病|病虫|畜禽|标本|种苗|应急处置|抢险|防治技术|植物检|样本|消毒|诊疗|消杀|本条第|前条|前款|前项|本款|前两项|上述各款|上款',q):return
    marks=list(ITEM_NUM.finditer(q))
    if len(marks)!=2 or (marks[0][1] or marks[0][2])!='一' or (marks[1][1] or marks[1][2])!='二':return
    head=q[:marks[0].start()]
    one=q[marks[0].end():marks[1].start()]
    two=q[marks[1].end():]
    if not 5<=len(head)<=255 or head[-1] not in ':：' or re.search('[:：。]',head[:-1]):return
    if not re.search('下列|以下|如下|分别|分类|分为|保护范围|适用范围|包括|职责|标准|条件|权利|义务|措施|规定|内容|职责|原则|职权|划分|分工|要求|类型|情形|方式|含义|区域|主要有|用语|范围|部分|种类|处理|类别|工作|事项|主要是|实行|制度',head):return
    if head.startswith(('但','其中','或者','以上','上述','前述','除外','具体见','其中的','以及')):return
    if one==two or not balanced(head):return
    for piece in (one,two):
        if not 3<=len(piece)<=286 or piece[-1] not in '；;。' or not balanced(piece):return
        if re.search(r'[。]|^[，。、；]|[，、]$|^(?:以及|或者|其中|和|但|另有|上述|前者|本项|其他)|下列|如下|^(?:一|二|三)[、.]',piece[:-1]):return
    return CONTEXT_ITEM,head[:-1],one[:-1],two[:-1],'member'

def context_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '（一）' not in x and '(一)' not in x:return
    marks=list(ITEM_NUM.finditer(x))
    for i,m in enumerate(marks[:-1]):
        if (m[1] or m[2])!='一' or (marks[i+1][1] or marks[i+1][2])!='二':continue
        start=x.rfind('。',0,m.start())+1
        end=marks[i+2].start() if i+2<len(marks) and (marks[i+2][1] or marks[i+2][2])=='三' else x.find('。',marks[i+1].end())+1
        if not end:continue
        q=x[start:end].lstrip('\\\ue004')
        if x.count(q)!=1:continue
        r=context_parse(q)
        if r:return [r[0],q,list(map(len,r[1:4]))]

INTRO='''import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

'''

def render_clause(tag,kind,quote):
    label,pre,a,b,mode=context_parse(quote) if kind in CONTEXT_KINDS else pair_parse(quote) if kind in ITEM_KINDS else parse(quote)
    assert kind==label
    pos,neg={'ban':('.prohibited','.clear'),'member':('.listed','.noMatch'),
             'must':('.fulfilled','.missing')}[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}", .{mode}, "{a}", "{b}"⟩
theorem rule_{tag} (e : Evidence) (i : Position) :
    review check_{tag} e i = {pos} ↔
    e.applies check_{tag} i (words check_{tag} i) = .yes ∧
    e.fact check_{tag} i (words check_{tag} i) = .yes :=
  positive_iff check_{tag} e i
example : tests check_{tag} =
    [{pos}, {neg}, {neg}, {pos}, .pending, {pos}, {pos}, .pending,
     .outside, {neg}, {neg}, .outside, .pending, {neg}, {neg}, .pending] := by rfl'''
