"""提取‘本条例所称……，是指……的……’的限定语和属概念。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP

KINDS={'定义的属类与限定语核对','定义的列明主体择一核对'}
ALTS={'单位和个人':['单位','个人'],'单位或者个人':['单位','个人'],'单位、个人':['单位','个人'],
      '个人和单位':['个人','单位'],'法人和其他组织':['法人','其他组织'],
      '公民、法人和其他组织':['公民','法人','其他组织'],'公民、法人或者其他组织':['公民','法人','其他组织'],
      '自然人、法人和非法人组织':['自然人','法人','非法人组织'],
      '自然人、法人或者非法人组织':['自然人','法人','非法人组织']}
NOUN=re.compile(r'[\u4e00-\u9fff]{0,12}(?:行为|活动|区域|树木|文件|单位|公民|个人|自然人|场所|人员|组织|耕地|企业|机构|人|控制线|服务|土地|团体|公司|建筑物|设施|会议|部门|对象|项目|区域|资源|范围|工程|道路|公园|场地|建筑|用地|房屋|城市|行业|制度|车辆|事项|过程|方式|工作|场馆|住宅|学校|单位|集体|证件|权利|村庄|办法|技术|材料|财产|机动车|水域|文物|设备|机构|规则|行业|水体|管理|作业|经营者|合同|场地|用房|场所|关系|站点|经营活动|服务活动|住宅区|街区|河道|业务|产品|交通工具|风貌区)')
RULE=re.compile(r'(本(?:条例|办法|规定|规则|实施办法|细则)所称的?)([^，。；：]{2,38}?)(，是指|是指|，指)([^。；：]{3,110})的([^。；：，]{1,19})。')
REJECT=re.compile(r'下列|另有|以及其他|不包括|除外|但是|指的是|参照|前款|本条第|前条|下列|不适用|视为|是指|所称|包括|只限|应当|不得|必须|^以上|以下情形|属于|无需|任何一种|第一款|之一|解释为|称为|除非|一是|享有|不属于|应由|认为|按照前|但不|含有下列|包括但不限于|不含|^除|简称|不在此列')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or STOP.search(q):return
    intro,term,sep,qual,kind=m.groups()
    if term.startswith(('的','下列','有关','其他','之')):return
    if re.search('共同犯罪|违法犯罪|恐怖|军用|种业|农作物|繁育|繁殖|技术操作|医学|毒物|传染|疫情|医疗|药物|武装|生物|防范系统|遗体|组织器官|防卫|战备|修理枪械|武器|基因|野生动物|检疫|侦察|安全检查|网络安全|抢险救灾|反恐|爆破|国防|枪械',q):return
    if REJECT.search(term) or REJECT.search(qual) or REJECT.search(kind) or qual.endswith(('是','与','并','为','及','或','除','的','可','而','、','以','和','等','有','中','又','其他','相应','相同','或其他','相关','所需','根据')):return
    if any(t.count(a)!=t.count(b) for t in (term,qual,kind) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if re.search('，(?:不含|是|并非|即|其中|另|但|可|只有)|[.；;:/]|[一二三四五六七八九十]是|[-—]',qual):return
    if kind not in ALTS and (not NOUN.fullmatch(kind) or re.search('以及|和|或者|及|、|^等|^与|^有|^相关|^其他|^全部|^按|^或|^并|^在|^由|^各类|^用于|^称|^为|^其他|^产生|^从事|^经营的|不含|利用|进行|造成|违反',kind)):return
    if kind in ALTS and re.search('共同|同时|分别|双方|互相|相互|协议|一方|联合|合同双方',qual):return
    return ('定义的列明主体择一核对' if kind in ALTS else '定义的属类与限定语核对'),intro,term,sep,qual,kind,ALTS.get(kind,[kind])

def select(text):
    if '所称' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1200 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall('[^。；]+。',x):
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:-1]))+[len(info[-1])]]

INTRO='''import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

'''

def render_clause(tag,kind,quote):
    label,_,term,_,cond,_,names=parse(quote)
    assert label==kind
    extras=', '.join('"'+item+'"' for item in names[1:])
    tail='.matched, .matched, .pending' if len(names)>1 else '.otherCategory, .pending, .otherCategory'
    return f'''def check_{tag} : Rule :=
  ⟨"{term}", "{cond}", "{names[0]}", [{extras}]⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ fits check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, {tail}] := by rfl'''
