"""仅识别依据单列于逗号前、逗号后有明确动作的义务分句。"""
import re
from conditional import SKIP, FILTER, STOP, AVOID, BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK
from measures import BAD

MODES={'依明示要求办理':'instruction','根据实际情况办理':'circumstance','结合特定情况办理':'consider'}
KINDS=set(MODES)
RULE=re.compile(r'([^。；：！？]{0,85}?)(应当|必须)(按照|根据|依照|依据|结合|按)([^。；：，！？]{2,72})，([^，。；：！？]{3,90})[，。；]')
NORM=re.compile('(?:规定|程序|权限|标准|要求|办法|原则|职责|分工|规范|法律法规|政策|规划|计划|方案|制度|条例|规则|期限)$')
FACT=re.compile('(?:情况|实际|需要|需求|状况|特点|水平|变化|条件|布局|结果|数量|规模|能力|目标|特征|进度|意见|建议)$')
VERB=re.compile(r'^(?:(?:及时|依法|免费|合理|科学|定期|共同|严格|优先|积极|逐步|同步|配套|综合|全面|按时|认真|无偿|统一|分别|及时向|及时对|适时|有效|有序|统筹|适当|集中|尽快|向社会公众|向社会|向公众)){0,2}(?:举办公益|予以|优化|作出|使用|依法办理|依法处理|促进|保存|保护|保留|保管|保证|保障|修复|修建|修改|修编|修缮|修订|做好|健全|公告|公布|公开|公示|减免|出具|分级|分解|分配|划定|划拨|制发|制定|制订|办理|加以|加大|加强|加快|协助|协同|协商|协调|印发|参加|发出|发布|发挥|发放|发行|受理|召开|向社会公布|听取|告知|坚持|培训|增加|增设|处理|备案|安排|安装|完善|完成|定期开展|实施|实行|审定|审查|审核|审计|审议|宣传|履行|帮助|废止|建立|建设|开展|开放|开设|开通|引导|征求|成立|执行|扩大|扶持|批准|承担|投入|报告|报备|报批|报经|报请|报送|拟订|指定|指导|按照本条例规定办理|排查|接受|推动|推广|推行|推进|提交|提供|提出|提取|提示|支付|支持|收取|收集|改善|改进|改造|教育|整合|整改|明确|服务|构建|查处|查验|标明|核定|核实|检查|汇总|派人|测算|清理|申报|申请|申领|登记|监督|督促|研究|确定|移交|答复|筹备|筹措|筹集|签订|管理|纳入|组织|给予|统筹|统筹安排|统筹规划|统计|维护|编写|编制|编报|缴付|缴存|缴纳|考核|落实|补偿|补充|补助|补贴|规划建设|规定|规范|解决|认定|记录|设定|设立|设置|评估|评定|调动|调处|调整|调节|调配|负责|进行|适用|选举|选定|选择|通报|通知|遵循|配合|配备|配套建设|配建|配置|采取|采购|颁发|验收|鼓励).+')

def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q):
        return
    lead,word,prep,basis,act=m.groups()
    if STOP.search(lead+basis+act) or BAD_PREFIX.match(lead) or lead.count('，')>2:
        return
    if any(t.count(a)!=t.count(b) for t in (lead,basis,act) for a,b in [('（','）'),('《','》'),('(',')')]):
        return
    if not VERB.match(act) or act.endswith(('后','之日起','并','且','或者','之前','期间','的','时','的情况下','以来','以及','为','与','的基础上','前','方式','为主','同时')):
        return
    if re.search('^(的|和|及|或者|与|、|其|此)|组织编制|另行|编制规划|编制计划|统一规划|制定规划|制定计划|分别制定|制定方案|按规定|规定的其他|并将|提请|确定的时间|办理手续|履行职责|指定的|具体实施|采取措施',basis):
        return
    if prep=='结合' and FACT.search(basis):
        typ='结合特定情况办理'
    elif prep in ('按照','根据','依据','依照','按') and NORM.search(basis):
        typ='依明示要求办理'
    elif prep in ('根据','依据') and FACT.search(basis):
        typ='根据实际情况办理'
    else:
        return
    return typ,lead,prep,basis,act

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not re.search('(?:应当|必须)(?:按|根据|依照|依据|结合)',x) or not x.endswith('。') or len(x)>1050:
        return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,AVOID,BLOCK,EXTRA)):
        return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part):
            continue
        data=parse(m[0])
        if data:
            typ,lead,prep,basis,act=data
            return [typ,m[0],[len(lead),len(prep),len(basis),len(act)]]

INTRO = '''import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

'''

def render_clause(tag,kind,quote):
    typ,lead,prep,basis,act=parse(quote)
    mode=MODES[typ]
    values=', '.join('.missing' if mode==v else '.met' for v in ('instruction','circumstance','consider'))
    return f'''def check_{tag} : Rule := ⟨"{lead}", .{mode}, "{prep}{basis}", "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .missing ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [.met, .missing, {values}, .pending, .missing, .pending, .outside] := by rfl'''
