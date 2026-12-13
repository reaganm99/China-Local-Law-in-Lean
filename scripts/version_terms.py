"""在指定法规版本与同一对象内核对定义的名称、限定和末尾属类。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from defined_subjects import NOUN,REJECT
from twin_clauses import BLOCK
KINDS={'同版术语与属类核对','同版术语及简称与属类核对'}
FORM=re.compile(r'(本(?:条例|办法|规定|规则|实施办法|细则|决定|章|条|市条例)所称的?)?([一-龥]{2,35})(?:（(?:以下简称|简称|以下称)([一-龥]{2,17})）)?(，是指|是指|，指)([^。：；]{2,165})的([一-龥]{1,21})。')
TAIL=re.compile('(?:[一-龥]{0,13})(?:景观|市场|区域|集体|单位|部门|平台|经费|资金|区域内|土地|森林|水面|草原|湿地|林木|山体|山地|场地|自然资源|文物|材料|设施|村落|街道|商品|物品|场馆|行为|空间|系统|事项|园区|城市|专业|范围|组织|村民|人员|居民|人员|成员|财物|标准|场所|海域|地带|景区|产业|文件|基金|主体|华侨|产品|动物园|公路|通道|作物|合同|公约|决议|方案|作品|档案|交通工具|线路|水系|车辆|服务|职工|工人|管道|用地|房产|信息|财产|职权|手段|权力|遗产|凭证|支出|协议|收入|标志|城区|种类|数据|文化|人群|产业|队伍|机构|个体工商户|经济活动|资源|站|旅客|名录|财物|区域|事务|费用|规定|设备|商品房|特征|技术|手艺|植物|风貌|建筑群|小区|主体|名胜区|桥梁|山林|海岸线|事项|家属|投资|树种|固体废物|垃圾|废弃物|公房|居民区|公民|载体|用水|职位|场地|商品|滩涂|遗址|公共设施|标识|道路|学校|产业园|经营者|法定代表人)')
DENY=re.compile('本条例所称.*本条例所称|包括|即指|前款|条规定|前条|不含|不包括|不在|不具备|除外|但|其中|以下情形|符合下列|条件之一|其他规定|各项|下列|分为|有下列|具体范围|或者是|受保护|视为|属于|尤其|等情形|不属于|除.*以外|不适用|指下列|解释为|应当|可以|不得|禁止|必须|其含义|其范围|只是指|仅指|所指|作出规定|另有|，含|，另|，具体|，并不|，其中|此外|以下简称.*以下简称|指本条所|之一|换言之|军事|战时|安全防护|警用|灭火|攻击|有害生物|检疫|活体|防火|安全技术|射击|保安|传染|生物|转基因|毒|繁育|养殖|人体|医学|动物|植物病|科学实验|执法设备|武器|爆破|保密|空袭|野生|灾害|防御|管制|飞行|航空|无线电|药|治安|军|伤害|消防|血液|化学|疾病|病毒|网络安全|炮|枪|安防|实验|菌|医学|灭鼠')
def parse(q):
    if not ('是指' in q or '，指' in q) or any(p.search(q) for p in (STOP,BAD,UNSAFE,DENY)):return
    if BLOCK.search(q.replace('所称','')):return
    match=FORM.fullmatch(q)
    if not match:return
    prefix,term,alias,sep,detail,head=match.groups('')
    if not NOUN.fullmatch(head) and not TAIL.fullmatch(head):return
    if alias and (alias==term or alias==head or len(alias)>=len(term)):return
    if '，以及' in detail or '，还有' in detail or '以及为' in detail or '，又' in detail:return
    if term==head or any(REJECT.search(s) for s in (term,head,detail)):return
    if re.search('^第|其中|前述|上述|下列|本条|是指|或指|条例|所称|[和与及或等]$|[的]$|以下简称|简称|统称|中所|指的是|一般|名称为|规定|亦称|不含|系指|包括|范围为|特指|指代|主要|仅|及其|不单|含义|其他|下称',term):return
    if not prefix and ('的' in term or len(term)>22):return
    if re.search('的|和|或|以及|及|与|等|其他|以上|以下|之|本条|规定|用于|有权|依法|属于|采用|进行|从事|开展|经营的|所称|情形|总称|总和|统称|[内前后]$|^(而|在|已|又|尚|由|可|为|并|按|所|依|如|其|有|未|是|能|不|非|对|从|向|包括|且|将|须|经由|供|以及|等|作为|用于|以|指|但|应|经批准)',head):return
    if len(head)==1 and head!='人':return
    if detail.endswith(('和','，','、','或','及','以及','还有','；','且','与','或者','还','等其他','有下列情形','是指','称为','分为','等方面')):return
    if detail.startswith(('，','等','不包括','下列','所有','指','包括','一种','除','或','和','并且','以及')):return
    if re.search('所称|简称|包括|等各类|，有权|是指|即|是由|，指|，也|，指的|，包含|，其他|，以及其他|[“”]|，特指|，仅|，不含|，称|的，|本规定|本条例|，分别|，主要|统称|，其中|的[一-龥]{1,9}(?:和|及|或者|以及|、|或|与)[一-龥]{1,9}的',detail):return
    if any(detail.count(o)!=detail.count(c) for o,c in [('（','）'),('《','》')]):return
    left=q[:-len(detail)-len(head)-2]
    if not left.endswith(sep):return
    return ('同版术语及简称与属类核对' if alias else '同版术语与属类核对'),left,term,alias,detail,head

def select(text):
    if not ('是指' in text or '，指' in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not ('是指' in s or '，指' in s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]
INTRO='''import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,left,term,alias,detail,head=parse(quote)
    assert kind==typ and head!=detail
    opt=f'some "{alias}"' if alias else 'none'
    result='fits' if alias else 'otherName'
    return f'''def check_{tag} : Rule :=
  ⟨"{tag}", "{term}", {opt}, "{detail}", "{head}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .fits ↔ e.key = check_{tag}.key ∧ validName check_{tag} e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_{tag}.category = .yes ∧
      e.testFact e.objectId check_{tag}.qualifier = .yes :=
  fits_iff check_{tag} e
example : tests check_{tag} =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .{result}] := by rfl'''
