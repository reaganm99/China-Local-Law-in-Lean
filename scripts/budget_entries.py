"""逐句查找经费明确列入的预算。保留所属层级、财政或部门预算之别。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

LABEL={'local':'本级或同级预算列入核对','levels':'各级预算列入核对','office':'部门预算列入核对','named':'明示预算列入核对'}
KINDS=set(LABEL.values())
EXP=re.compile('纳入|列入|计入|编入')
B=re.compile('((?:(?:本级|同级|各级)(?:人民政府|政府)?|本部门|本单位)?(?:的)?(?:年度|每年|当年|本年度|下一年度|次年)?(?:一般公共|公共财政|部门|政府|财政|国有资本经营|财政支出|政府性基金)?预算)')
SKIP_SENTENCE=re.compile('不得|禁止|应否|免于|不纳入|不列入|不应|不再|不予|不适用|严禁|取消|未按|未列|未纳|未将|应予处理|相关责任|禁止性|除.*外|已纳入|已列入|已经|视为|未依法|未按|未依|违反|处罚|处以|责令|改正|延期|例外|拒绝|追究|如果|不符合|非税|可以|另有|另行|根据需要|下列|或者|，但|暂不|优先|逐步|列支|申请列入|报请列入|提出|审议|提交|申报|拟列入|不具备|不得纳入|是否|没有|列入.*的，|纳入.*的，|检查|献血|血站|前款|本条第|审计|审查|未用于|编制情况|：|；|;|:|经批准后|具体办法|执行情况|审批|追加|涉密|保密|医疗|病|生物|药|感染|养殖|毒|爆|军|警|枪|反恐|安全防范|防护|治安|防爆|危险|消防|监控|检疫|安检|动物|应急|武装|攻击|暴力|训练|实验|血液|基因|检验|技术防范|疫|辐射|放射|菌|传染|预警|防卫|国防')
SUBJECT=re.compile('(?:经费|费用|经费支出|必要资金|所需资金|所需的资金|财政补助资金|奖励资金|专项资金|支出|补助费|工作经费|保障经费|经费保障|补贴资金|经费需求|补偿资金|补偿费用|活动资金|运行资金)(?:，)?(?:应当|应|必须|由(?:本级|同级|市|县级以上)?(?:人民政府|财政部门|政府))?(?:依法|按规定|按照规定|全部|统一|分别|足额|全额|予以)?$')
def parse(q):
    if not 9<=len(q)<=176 or not q.endswith('。') or q.count('。')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,SKIP_SENTENCE)):return
    marks=list(EXP.finditer(q))
    if len(marks)!=1 or q.count('预算')!=1:return
    m=marks[0]
    pre=q[:m.start()]
    z=B.match(q,m.end())
    if not z or not SUBJECT.search(pre):return
    name=z.group()
    if name.startswith('的'):return
    suffix=q[z.end():-1]
    if suffix and not suffix.startswith(('，','并','予以','保障','统筹安排','安排','管理')):return
    if '，' in suffix and not suffix.startswith('，'):return
    if suffix.startswith(('，由','，是','，经','，实行','，以外')) or suffix.endswith(('的','后','时','前','之日起','为准')):return
    if '和' in name or any(w.count('（')!=w.count('）') or w.count('《')!=w.count('》') for w in (pre,suffix)):return
    mode='local' if name.startswith(('本级','同级')) else 'levels' if name.startswith('各级') else 'office' if name.startswith(('本部门','本单位')) or '部门' in name else 'named'
    return LABEL[mode],mode,pre,m[0],name,suffix
def select(text):
    if '预算' not in text or not EXP.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '预算' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

EXPENSE_LABEL={k:'指定经费与列支范围之'+v for k,v in LABEL.items()}
EXPENSE_KINDS=set(EXPENSE_LABEL.values())
KINDS.update(EXPENSE_KINDS)
def expense_parse(q):
    from scoped_acts import claim_safe,balanced
    if not claim_safe(q) or re.search('未列入|未纳入|未编入|不予|未按|不得|不再|不纳入|不列入|禁止|，但|除外|有条件|具体办法|是否|或者列入|或者纳入|或者编入|或由|可列入|可以|一般应|所称|另有|建议列入|经审核|申请|报送|提出.*预算|规定的除外|上报审批|提交审议|报请|审议通过|不属于|预算草案|预算报告|批准前|预算调整|不含|原则上|已列入|已经列入|已纳入|已经纳入|除.*外|并报|不安排|不宜|由.*决定|暂不|[，,]未|不符合',q):return
    marks=list(re.finditer('列入|纳入|编入',q))
    if len(marks)!=1:return
    tag=marks[0]
    pre,verb,right=q[:tag.start()],q[tag.start():tag.end()],q[tag.end():-1]
    if not 4<=len(pre)<=161 or not balanced(pre) or not re.search('经费|经费和补贴|费用|工作所需|保障资金|所需资金|专项资金|资金|补助|开支|支出|投入|补贴|奖励金|生活费|津贴|办公费|补偿金|报酬',pre):return
    if re.search('^(?:由.*审批|监督|审查|未|根据有关.*应由|查处|严格|审议|对未)|(?:[不未将的或及和与向无要]|建议|不得|承担的|必须报|审批|需要|计划|以及|准予|无须|并非|尚未|可|属于|决定是否|提议|申请|等|报请|委托|依照|按照|原则上|临时|已|一并报)$|列入.*规定|是否|违反|检查.*情况|年度计划|应当提出',pre):return
    m=re.fullmatch(r'([^，,]{0,61}预算)([，,].*)?',right)
    if not m:return
    name,tail=m.groups('')
    if not balanced(name) or re.search('(?:的|和|及|与|或者|以上|以下|以外|相关规定|列支|执行情况|一般收入|范围|各类|开支|财政部门|组织安排|编制|决算|标准|安排|包括|额度|支出责任|设立|建设计划|范围内|超收|备案|批准|法定|实施|纳入|列入|编入|保证|落实|规定|经费|条件|专项资金|按照|依法|审核|由.*负责|部门.*审查|政府.*编制|按照.*要求|报.*审批|是|审议|财政预算的|年度预算的|财政预算和)',name) and not re.fullmatch('(?:本级|同级|各级|本级人民政府的|同级人民政府的|本级政府的|同级政府的|县级以上人民政府的|县级政府的|本级的|同级的)?(?:年度)?(?:财政|部门|政府|一般公共)?预算',name):return
    if re.search('^，(?:但|或者|如|若|否则|除|未|必要时|不纳入|不得|不能|可以不)',tail):return
    if re.search('本级|同级',name):code='local'
    elif '各级' in name:code='levels'
    elif '部门' in name or '单位' in name:code='office'
    else:code='named'
    return EXPENSE_LABEL[code],code,pre,verb,name,tail
def expense_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if '预算' not in q or x.count(q)!=1:continue
        r=expense_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

'''

def render_clause(tag,kind,quote):
    typ,mode,pre,verb,name,rest=expense_parse(quote) if kind in EXPENSE_KINDS else parse(quote)
    assert kind==typ and pre+verb+name+rest+quote[-1]==quote
    option='set_option maxRecDepth 4096 in\n' if len(pre)>65 else ''
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}", "{name}", .{mode}⟩
theorem rule_{tag} (l : Ledger) :
    covered check_{tag} l = true ↔ l.applies check_{tag}.expense = true ∧
      l.identified check_{tag}.budget .{mode} = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_{tag}.expense) ∈ l.records :=
  covered_iff check_{tag} l
{option}example : tests check_{tag} =
    [true, false, false, false, false, false, false, false, false, true] := by rfl'''
