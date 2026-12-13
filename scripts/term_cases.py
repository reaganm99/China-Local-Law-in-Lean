"""将本条的术语、完整限定语和末尾属类绑定到同一待核对象。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP
from disciplinary_roles import UNSAFE

KINDS={'分项释义同一对象核对','术语与末尾属类同一对象核对','释义及其明列示例核对'}
FORM=re.compile(r'(（[一二三四五六七八九十百]+）|\([一二三四五六七八九十百]+\)|本(?:条例|办法|规定|规则|细则|实施细则|实施办法|决定)所称的?)?([^，。；：]{2,32}?)(，是指|是指|，指)([^。；：]{3,132})的([^，。；：的]{2,22})(，包括[^。；：]{3,94})?[。；]')
BLOCK=re.compile('，是|所称|指的是|下列|另有|上列|不包括|不含|除外|前款|前项|除非|不适用|有下列|本条例|本规定|本办法|本规则|依照前|视为|也称|以下简称|简称|不属于|指本|必须|应当|可以|不得|禁止|从其规定|之一|包括|“|”|《|》|；|\\[|【|\\]|→|应予|是指|法律责任|犯罪|刑事|治安|查封|防护|军|应急|技术操作|接种|血液|监控|安全检查|防空|安全防范|医疗|疫|细胞|警卫|遗体|动物|病害|动植物|传染|监测|卫生防护|化学品|救援|爆|枪|检疫|武器|窝藏|查缉|侦查|饲养|动物防疫|农药|种苗|菌|药|病毒|化学制剂|生物|灭火|毒|病原|制品生产|检测设备|计算机系统|危险|网络安全|基因|军人|施工技术|反恐|武装|保密|安全技术')
BAD_NAME=re.compile(r'^[为的于虽按对以自由并为本其凡是除未与在就即将向其他这该但则无，、及]|[（()）]|所说|所指|这里|本章|所称|在此|上条|以上|以下|另行|依照|作为|其他规定|或者|、|有关规定|其中|根据|上述|是指|依据|指本|提供的|以下简称|第一|这里的|同一|除非|按照|属于|规定|本条|办理|本市的|本区域|具体指|是指|的范围|本办法|是依|本法')
BAD_COND=re.compile(r'^(?:，|或者|；|、|但|此外|还|除|以上|下列|另一|另一个|其一|以及|由下列|[（(][一二三四五六七八九十])|[在和向及以的、与把并由或等为其按于，是可从因]$|采用下列|设立，|，但|，即|，指|，或者|，其中|，其他|，另|，不含|，不包括|，有以下|应由|均属|属于以下|相应$|以下$|上述$|按照$|其他$|所需$|有关$|根据$|相关$|同类$|规定$|本条$|第[一二三四五六七八九十0-9]+条|[0-9]{4,}')
BAD_CATEGORY=re.compile(r'^(?:以及|和|及|或者|其他|有关|相关|所在|依法|以下|上述|其中|以|等|总称|统称|简称|一种|范围|各类|法律|负责|实施|依据|使用的|从事|进行|依照|这些|所有的|实施|专门|在|为|由|与|属于|应|按|同时|可以|有关|从|是|具有|或者)|规定|统称|和其他|以及|或者|具体指|以下|总和|除此|等等|为主|以上|其他|之一|[、和及或与等]|\d|含有|主要是|管理的|本条|依法|行为人应|标准为|不得|用以|生产的|建设的|符合|范围内|按照|范围外|一致|以下|有权|称为|承担|[（(][一二三四五六七八九十]+[）)]|[的有后中前在内，向于上时下成应最所，]$')
def parse(q):
    m=FORM.fullmatch(q)
    if not m or STOP.search(q) or UNSAFE.search(q):return
    prefix,term,sep,cond,category,examples=m.groups('')
    if BLOCK.search(term) or BLOCK.search(cond) or BLOCK.search(category):return
    if BAD_NAME.search(term) or BAD_COND.search(cond) or BAD_CATEGORY.search(category):return
    if not re.fullmatch(r'[\u4e00-\u9fff]{2,22}',category):return
    if re.search('雷达|飞行|航空|机场|无线电|电磁环境|应战|军事|敏感|实验室|动物|微生物|枪|核设施|监控|救治|野生|养殖|病害|防盗|防暴|细菌|化学|隔离|烟花|消防|警戒|毒|救援|防御|放射|救灾|爆|基因|遗传|繁育|病原|网络安全|安全防范|检查站|疫|蚕种|防疫|反间谍|攻击|医疗|安检',q):return
    if term==category or ('的' in term and not prefix):return
    if not prefix and ('，' not in sep or len(term)>15 or not re.fullmatch(r'[\u4e00-\u9fff]+',term)):return
    if examples and (not re.fullmatch(r'，包括[^；。：，]{3,85}',examples) or BLOCK.search(examples[3:])):return
    if re.search('^[数十百千零一二三四五六七八九0-9]+[、.．]|(?:此外|除外|或者|有关|但书|规定|指|简称|除去|本条|单称|亦称|即|并称|所谓|具体为|或者是|所列|分别为|是指|内涵|定义为|来讲)$',term):return
    if re.search('，(?:有权|并非|未|可|在此|否则|其他|以上|则|又称|有以下)|[0-9]+年[0-9]+月|的范围|本条[第所]|本法|简写|权利义务|本章所列|一是|二是|指下列|人员是|本条例',cond):return
    if re.search('法律法规|适用范围|儿科|文中|下列财产|自然保护区内|全部|所需|承担|从事|仅限|符合条件|是由|包括|造成|所有|情形|用于|如下|建筑物内|本行政区域|简称',category):return
    if any(v.count(l)!=v.count(r) for l,r in [('（','）'),('(',')'),('《','》'),('“','”')] for v in (term,cond,category,examples)):return
    label='释义及其明列示例核对' if examples else '分项释义同一对象核对' if prefix.startswith(('（','(')) else '术语与末尾属类同一对象核对'
    return label,prefix,term,sep,cond,category,examples

def select(text):
    if '是指' not in text and '，指' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,AVOID,BAD)):return
    for q in re.findall('[^。；：]+[。；]',x):
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

'''

def render_clause(tag,kind,quote):
    label,_,term,_,cond,category,examples=parse(quote)
    assert label==kind
    extra='some "'+examples[3:]+'"' if examples else 'none'
    pos='explicitlyListed' if examples else 'coreMatched'
    other='reviewList' if examples else 'coreMatched'
    return f'''def check_{tag} : Rule :=
  ⟨"{term}", "{cond}", "{category}", {extra}⟩
theorem rule_{tag} (e : Evidence) :
    positive (review check_{tag} e) ↔ confirmed check_{tag} e :=
  positive_iff check_{tag} e
example : tests check_{tag} =
    [.{pos}, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .{other}, .{other}, .missingCondition] := by rfl'''
