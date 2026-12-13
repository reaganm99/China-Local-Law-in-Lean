"""核对明列的行动依据和行动记录，分别处理依据未经确认和行动偏离。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP

ENDS={'规定':'rule','标准':'standard','要求':'requirement','程序':'process','规划':'plan','计划':'plan','需要':'need','实际情况':'circumstance','职责分工':'division','各自职责':'division','职责权限':'division','实际':'circumstance','条件':'condition'}
KINDS={'明列依据与办理记录核对','实际情况和需要核对','明列依据与可选行为核对'}
MODES={'':'record','应当':'duty','必须':'duty','可以':'option','有权':'right'}
PATTERN=re.compile(r'([^。；：]{0,93}?)(应当|必须|可以|有权)?(按照|依据|依照|根据|按(?!照)|结合)([^，。；：]{0,65}?)('+'|'.join(ENDS)+r')(，?)([^，。；：]{2,94})[。，；]')
SKIP_WORDS=re.compile(r'必须|应当|不得|禁止|可以|有权|无权|批准后|严禁|否则|免于|不适用|不受|不予|不得|除非|除外|但书|前条|前款|上述|下列|首款|情形之一|应予|负有|不符合|不按照|尚未|不按|未按|未经|违反|不依|不根据|超出|超过|未能|不足|未履行|另有|另行|要求其|照本|情节|犯罪|追究|民兵|军人|边防|医用|检疫|毒品|防疫|毒物|治安|刑事|药品|血液|生物|危险品|执法设备|病菌|安检|安全措施|检验检测|安全管理系统|安全防范|安防|防护系统|侦查|国防|武装|逮捕|拘留|罚款|处罚|行政强制|应急|监控|监测装置|取证|[\[\];{}?]|（[一二三四五六七八九十0-9]+）')
BAD_LEAD=re.compile('^(?:但|或者|如有|是否|关于|所指|有关法律|另|根据|按|依据|依照|除|由于|为了|为贯彻|对违反|由其|是|现将|有下列|适用)|撤销|监管责任|未|监督|鼓励|根据|确保|按照|依据|结合|依照|督促|对其|号令|所称|支持|引导|建议|同意|允许|同级|应由|属于|不能|负责组织|命令|督查|提倡|参照|见到|视为|认定为|[和及与或可应须等的对按由不为在以是将需经未已让请于向并才也又其无、]$')
BAD_REF=re.compile('，|所称|根据|按照|依照|结合|涉及|列入|通知|委托|违反|认定|备案|给予|履行|报送|收到|责令|，|或者按照|提出|其所|行为|保护的|执行|办理|调查|制定|情况的|必须|规定|下列|未按|按照|预案的|罚则|获得|具有|作出|处理|法定代表人|各项|予以|进行|^[、和及或与将在以其本条第]|[或与及和、]$')
BAD_ACT=re.compile('^(?:的|和|及|违反|处罚|执行的|没有|不|不得|通过下列|由下列|另|否则|未|以及|及其|同时由|应|除|与|或者|规定|标准|要求|条件|进行以下|计划|情形|需要|适用|即|还|有权|是|、|所|应予|按|决定是否|根据|在此|对其|可以|免|须|进行处理的|用以|处理的|视为|作出以下|了|准予|后|前|违法)|(?:的|时|后|前|中|限期|内|上述|以下|以上|以前|之后|情况|时间|方式|下列|按照|规定|要求|或者|申请的|包括|之日|情形|以及|之一|其|应|决定的|逾期|有关|对于|由|根据|提出的|和|在|与|等|予以|为|外|按|及|、|方可)$')
def parse(q):
    m=PATTERN.fullmatch(q)
    if not m or STOP.search(q):return
    lead,mode,word,ref,end,sep,act=m.groups('')
    if SKIP_WORDS.search(lead+ref+act) or BAD_LEAD.search(lead) or BAD_ACT.search(act) or BAD_REF.search(ref):return
    if mode=='有权' and (not lead or lead.endswith(('具','拥','占','持','享','使','使其','还','共有','所'))):return
    if end in ('规定','标准','要求') and ref in ('其','本','该','相关法律的有关','下列','按','有关法律、法规另有'):return
    if end in ('实际','需要','实际情况','条件') and not sep and not mode:return
    if word=='结合' and end not in ('实际情况','实际','需要','条件','规划','要求'):return
    if end in ('规划','计划','标准') and not ref:return
    if end=='规定' and (ref.endswith(('没有','具体','有关的')) or act.startswith(('时间','期限','比例','幅度','内容','方式','原则','条件','期限内','编制的','标准','数量','程序','颁布','有效期','权限','范围','执行情况','时限','支付标准','形式','执法','和程序','办法','办理的'))):return
    if not mode and not ref and not lead:return
    if not lead and mode in ('有权','可以') and not ref:return
    if not mode and lead.endswith(('逐步','可先','责任','的部门应','的机关应','会','一般','才','则','为此','并未','仍','提醒','按照','应予','违法','有必要','要求','方可')):return
    if re.search('，(?:依据|结合|根据|按照|依照|应|须|未|经|已|但是|但|本条|有|其中|并|为|有权|对其|由|将|或者|另)|，.*[，]',lead):return
    if re.search('予以处罚|根据|依照|责令|按照|也可|另行|赔偿责任|行政责任|追究|限期改正|给予处分|不再|罚款|违反|个人信息|公告之日|天内|日内|个月内|法律责任|有关规定|行为之一|下列|无效|刑事|构成|依法处理的|有下列|应在|经营的|承担责任的|另有',act):return
    if any(t.count(a)!=t.count(b) for t in (lead,ref,act) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if re.search('警察|刑罚|国家秘密|警务|公安|消防|武器|治安|国防|防卫|医疗|医师|疾病|传染|防护|处方|动物防疫|军队|网络安全|刑事|涉密|军工|疫苗|侦查|武装|技术防范|生物|反恐|监控|民兵|危险化学品|采供血|安保|行政强制|烟花|爆竹|危险品',q):return
    if re.search('具体负责|职责负责|负责|组织实施|开展|提交|公开|依法实施|组织编制|其后|需要|批复|供水|对其|主要|职责做好|实施的|控制区内|市政建设|执行的|技术方案|本条的|履行',ref):return
    if act.startswith(('结合','经','由','负责','关于','主管','要求','调整后','工作','用水','区内','具有','方案','实施的','有关','管理部门','自行决定是否','按照','本条例','本办法','本规定','发展需要','需求','公示后','其','统一领导','设置的','条件','方式','应当','有关部门','本级','市人民政府','程序','个','已经','本市','本省','为主','依法由','等','另有')):return
    if act in ('进行','支持','指导','组织','补助','协助','合理','加强','设立','执行后','处理后'):return
    if end in ('规划','计划','实际','条件') and not sep:return
    if end in ('各自职责','职责分工','职责权限') and re.search('^范围|^分工|^负责|^及|^权限|^管理|^分级|^内|^中|^所',act):return
    if end in ('实际','实际情况','需要') and re.search('^情况|^而|^特|^不同|^程度|^增加|^标准|^需要|^研究决定是否|^指定的|^申请的|^情况|^与',act):return
    if not sep and not re.match('执行|办理|给予|享受|处理|进行|予以|确定|实行|实施|开展|做好|建立|依法|履行|制定|报送|落实|组织|管理|安排|办理|采取|申请|支付|参加|征收|补偿|缴纳|报批|核定|发放|收取|实施|加强|配备|建设|编制|设置|提供|提出|公布|承担|审批|报请|报经|审查|报备|服从|备案|规范|及时|登记|报销|向|从事|对|作出|完善|办理|推进|使用|保障|纳入|履行|予以|配合|听取|举行|调整|分配|上报|公开|认定|推动|列入|支付|评定|分别|协助|签订|审议|核发|配套|划定|做好|测算|决定|报告|提取|履约|核算|履行|核定|设计|落实|解决|组织实施|编报|开设|指导|记入|换发|加强|审理|核收|妥善|扶持|报[省市县]|直接|及时|安装|补办|保障|取得|接收|补贴|计入|报[批送请]|依法',act):return
    if len(act)<4 and act not in ('执行','办理','实施','处理','确定','办理手续','管理','支付','实施','落实','组织实施','审查','予以公布','公开','履行','报批','申报','备案','审批','赔偿','公开','进行','处理','处罚','核定'):return
    label='明列依据与可选行为核对' if mode in ('可以','有权') else '实际情况和需要核对' if end in ('实际情况','需要','实际') else '明列依据与办理记录核对'
    return label,lead,mode,word,ref,end,sep,act

def select(text):
    if '制定本' in text or '制定了本' in text or '结合我省实际' in text:return
    if not any(w in text for w in ('按','根据','依据','依照','结合')):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=PATTERN.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

'''

def render_clause(tag,kind,quote):
    label,lead,mode,word,ref,end,_,act=parse(quote)
    assert label==kind
    category=ENDS[end]
    absent={'record':'noRecord','duty':'missing','option':'unused','right':'notExercised'}[MODES[mode]]
    tests=', '.join('.matched' if category==v else '.wrongBasis' for v in
                    ('rule','standard','requirement','process','plan','need','circumstance','division','condition'))
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", .{MODES[mode]}, .{category}, "{word+ref+end}", "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .pending, .{absent}, .pending, .pending, .deviation, .pending,
     {tests}] := by rfl'''
