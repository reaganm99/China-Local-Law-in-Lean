"""只保留明列主体、同一义务词下连续列出二至六项动作的完整句段。"""
import re
from conditional import (SKIP, FILTER, AVOID, STOP, ACTOR, BAD_ACTOR, BAD_PREFIX)
from branches import EXTRA
from permissions import ROLE_STOP

COUNTS={2:'并列两项任务',3:'并列三项任务',4:'并列四项任务',5:'并列五项任务',6:'并列六项任务'}
KINDS=set(COUNTS.values())
RULE=re.compile(r'([^，；。！？：]{2,55}?)(应当|必须)([^；。！？：]{8,160})[。；]')
VERB=re.compile(r'^(?:加强|建立|健全|制定|完善|组织|开展|采取|设立|落实|编制|公布|推进|支持|引导|鼓励|明确|实施|建设|维护|规范|保障|保护|提供|履行|遵守|配合|协助|指导|督促|统筹|协调|加大|推广|宣传|执行|监督|检查|查处|公开|报告|设置|保存|记录|收集|登记|办理|报送|提交|标明|配备|安排|培训|实行|做好|参与|受理|参加|听取|征求|划定|修订|调整|管理|审核|审查|发布|清理|调查|处理|公示|签订|缴纳|修复|普及|改进|评估|选派|扶持|培育|开设|优化|推动|拓宽|巩固|改造|增加|扩大|提升|发展|促进|改善|清除|积极开展|告知|接受|研究|及时制止|调解|统计|引进|运用|协商|筹集|整合|妥善保管|定期组织|增设|确定|探索|倡导|汇总|修建|制止|发挥|构建|拓展|审议|传承|提高|编写|印发|强化|加快|创新|深化|帮助|教育|细化|整治|吸引|依法查处|积极参与|充实|防范|认定|依法保护|合理安排|逐步完善|定期开展|有效保护|科学编制|及时公布|及时处理|依法履行|妥善处理|充分发挥|免费提供|定期公布|依法维护|定期检查|充分听取|优先保障|依法办理|重点支持|及时更新|及时公开|依法制定|合理配置|及时纠正|统筹安排|持续推进|全面落实)')
BLOCK=re.compile(r'但|另有|下列|前条|以及其他情形|不适用|原则上|除非|免予|有权|也可|或者|视情况|如有|必要时|符合条件的|需要时|特殊情况|根据需要|以便|以免|以防|除.+外|情形之一|或者由|依照前|有条件的|予以免|兵役|侦查|警械|安防|强制传唤|[;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]|[①②③④⑤⑥⑦⑧⑨⑩]|以此|旨在|以期|其中|下列|[的时前后则者外]，|期间，|过程中，')
SUBJECT=re.compile(r'由|于|经由|向|协助|配合|帮助|接受|提请|转交|委托|所属的|承担|办理|选举|应予|报经|通过|组织的|处理|报告|督促|督察|其他有关规定|以外|共同|分别|在|作出|中标的|同意|报请|报送|负责|委派|有关方面|进行|依照|申请办理|为本|获得|取得')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BLOCK.search(q):
        return
    actor,word,body=m.groups()
    if not ACTOR.fullmatch(actor) or any(r.search(actor) for r in (STOP,BAD_ACTOR,BAD_PREFIX,ROLE_STOP,SUBJECT)):
        return
    items=body.split('，')
    if len(items) not in COUNTS or len(set(items))!=len(items) or STOP.search(body):
        return
    if not all(4<=len(t)<=75 and VERB.match(t[1:] if i and t.startswith('并') else t) for i,t in enumerate(items)):
        return
    if any(re.match('建设单位|建设工程|管理部门|管理机构|施工单位|管理单位|审计机关|工作人员|监督管理部门|实施单位|检查人员|管理人员|调查人员|监督机构|登记机关|管理机关|组织者|建设项目|建设行政|指导单位|服务机构|建设主管|经营者|服务人员|行政主管', t) for t in items):
        return
    if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in [actor]+items):
        return
    return actor,word,items

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '，' not in x or not ('应当' in x or '必须' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID)):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        m=parse(q)
        if m and x.count(q)==1:
            a,word,items=m
            return [COUNTS[len(items)],q,[len(a)]+[len(t) for t in items]]

INTRO = '''import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

'''


def render_clause(tag,kind,quote):
    import json
    actor,word,items=parse(quote)
    tail=json.dumps(items[2:],ensure_ascii=False)
    return f'''def check_{tag} : Rule := ⟨"{actor}", "{items[0]}", "{items[1]}", {tail}⟩
theorem rule_{tag} (x : Record) :
    review check_{tag} x = .missing ↔ gap check_{tag} x :=
  missing_iff check_{tag} x
example : tests check_{tag} =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl'''
