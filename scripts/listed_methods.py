"""核对通过、采取、采用、利用等示例列举中的手段与事项。"""
import re
from alternatives import SKIP,FILTER,EXTRA,HAZARDS,BAD
from stated_aims import STOP
from occasion_rules import RISK
from conditional import AVOID
from assigned_offices import options

CLASS={'方式':'way','形式':'form','途径':'channel','措施':'measure','渠道':'channel','手段':'means','方法':'way','办法':'way','活动':'activity','平台':'platform','载体':'platform','媒体':'media','媒介':'media','制度':'system','机制':'system','服务':'service','方式和途径':'channel','方式方法':'way'}
KINDS={'列明手段与对应事项核对','可选手段及所属事项核对','办理要求中的列举方式核对'}
FORM=re.compile('([^；。：]{0,105}?)(通过|采取|采用|利用|运用|借助|依托|(?<!可)以(?!及|后|外|前|上|下|内))([^，。；：]{5,131}?)(等)'+options(CLASS)+'(，?)([^，；。：]{3,106})[，；。]')
BLOCK=re.compile('禁止|不得|不应|不宜|严禁|拒绝|擅自|免予|不予|减免|或者按照|除外|除非|但|涉及下列|下列|或者由|所称|另有|下述|之一|未履行|未按|未能|不能|没有|认定为|未通过|不通过|不属于|违反|虚假|非法|损害|侵害|未经|不符合|不得|妨碍|强制|擅自|出售|侦查|违法|侮辱|恐吓|利用职务|阻碍|导致|应予|强迫|欺骗|假冒|冒用|侵占|侵权|威胁|有下列|不得有|不具备|规避|非法|公用设施|访问控制|侦察|防恐|监视|安全技术|黑客|病害|种苗|育种|耕种技术|窃取|毁损|恶意|造成')
def parse(q):
    m=FORM.fullmatch(q)
    if not m or BLOCK.search(q) or RISK.search(q) or STOP.search(q):return
    lead,verb,items,word,kind,sep,action=m.groups()
    if '、' not in items or '等' in items:return
    if re.search('不$|无$|未$|再$|除$|且$|证$|因$|提$|相$|或$|(?<!可)以$|通过$|于$|并非$|利用$|来$|若$|按照$|防止|制止|避免|规定|是否|应对|以便|不得|通过|采取|以便|未|购置|先行|认为|严防|不允许|可否|防范|防控|无法|经审查|不应|不再|不能|若有|限制|依照|须经|免受|包括|未经|严查|制约|不得',lead):return
    if re.search('分别|共同|同时|应当|需要|依照|以其|采取|采用|或者|和其他|以及|根据|联合|通过|并且|以下|其中|选择|包括|目的|[；。，/：:（）()<>《》]|规定|因此|其他|等项|每年|地区|委托其|[应须不未]当|必须|可以|来源于|工作中|完成后|至少|一项|两种|之一|多种|两项|行政区域',items):return
    if verb=='以' and (items.startswith(('及','上','下','外','内','往','后','前','来','此','及其','便','免','其','使','至','下列','不','及其他','示','其所','对','属于','本','内','及有关','有','该','何','利','用于','向','于')) or lead.endswith(('可','足','得','予','有','据','所','可予','难','借','加','用'))):return
    if re.search('^(?:的|和|及|与|或|由|经|应当|必须|可以|在|并|向|对|未|后|中|上|来|于|下|时|作为|是|按照|依照|通过|采取|使用|选择|包括|或者|以|根据|伴随|由其|由本|受委托)|^、|[的上及与或按由向和则将以为在后时前中并、]$|之一|期间|等方式|可以|应当|必须|条件下|时限内|方式|形式|方法|基础上|有关规定|或者|行政区域|，',action):return
    entries=items.split('、')
    if re.search('为主|纳入试点|用于从事|进行方式|县级以上|城市道路设施|不正当|以.*为名|技术措施|防护用品|设施安全',q):return
    if not 2<=len(entries)<=14 or len(set(entries))!=len(entries):return
    if any(not 2<=len(i)<=21 or re.search('^(?:通过|其|并|有权|按照|或者|及其|以及|和|与|又|使|所称|向|提出的|享受|列入|本条例)|[及与和由的或向]$',i) for i in entries):return
    if re.search('检查通过|审核通过|审议通过|选举通过|表决通过|正式通过|申请通过|评审通过|由此通过|准予通过',q):return
    label='可选手段及所属事项核对' if lead.endswith(('可以','可')) else '办理要求中的列举方式核对' if lead.endswith(('应当','必须')) else '列明手段与对应事项核对'
    return label,lead,verb,entries,kind,sep,action

def select(text):
    if '等' not in text or '、' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,AVOID,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=FORM.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:
            label,lead,verb,items,kind,sep,act=info
            return [label,q,[len(lead),len(verb),len(items),*map(len,items),len(kind),len(sep),len(act)]]

INTRO='''import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

'''

def render_clause(tag,kind,quote):
    label,lead,verb,items,word,sep,act=parse(quote)
    assert kind==label
    names=', '.join('"'+x+'"' for x in items)
    return f'''def check_{tag} : Rule :=
  ⟨"{lead+verb}", [{names}], "{word}", "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .listed ↔ matched check_{tag} e :=
  listed_iff check_{tag} e
example : tests check_{tag} =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl'''
