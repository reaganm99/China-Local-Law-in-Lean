"""提请、报送与审批结果分开登记。按原文截取唯一指定的接收机关和事项类型。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from twin_clauses import BLOCK
LABEL={'filing':'备案报送与收件事实','review':'送交审议或审核与办理记录','approval':'报请批准或通过与结果记录','decision':'提请决定与决定记录','vote':'交付表决与表决记录'}
KINDS=set(LABEL.values())
STEPS={'备案':'filing','审议':'review','审核':'review','审查':'review','审批':'review','讨论':'review','审定':'review',
       '批准':'approval','核准':'approval','同意':'approval','审查批准':'approval','审议通过':'approval','通过':'approval','表决通过':'approval',
       '决定':'decision','研究决定':'decision','审议决定':'decision','表决':'vote'}
OFFICE='人民代表大会常务委员会 人大常委会 常委会 常务委员会 人大 全体会议 会议 主任会议 专门委员会 委员会 主席团 代表大会 人民政府 部门 主管机关 组织 办公室 政府 大会 联席会议 机构 管委会 机关 人民法院 人民检察院 代表团 村民会议 村民代表会议 委员会议'.split()
def choices(words):return '(?:'+'|'.join(sorted(words,key=lambda s:(-len(s),s)))+')'
FORM=re.compile('(提请|提交|报请|报送|呈报|上报|交付|移送|转交|报)([^。；，：]{0,45}?'+choices(OFFICE)+')('+choices(STEPS)+')')
NO=re.compile('申报|图报|报到|谎报|报废|出版|报纸|报刊|电报|年报|时报|日报|报告康|季报|简报|快报|委员会通过|报告由|报案|情报|举报|通报|报告向|返回|授权本|不适用|提出者|自行决定|但是|处以|无须|不履行|不予|不需要|不能|视为|不再|未经|未能|未报|经报|没有|免于|未按|不同意|不通过|未通过|不应|不批准|不可以|不符合|弄虚作假|未|何时|不必|已经|是否|无权|除.*外|否决|禁止|严禁|直接责任|责令|刑事|处罚|程序违法|可以不|拒绝|不得|无需|从其规定|前条|前款|本条规定|原批准|下列|一律不|除外|不属于|安全防范|安防|安检|国防|军|枪|公安|警|暴力|火灾|应急|医药|生物|实验|医疗|毒|技术防范|侦查|养殖|危害|风险防控|药|爆|防空|作战|治安|安全生产|检疫|疫|动物|化学|消防|监控|传染|危害|攻击|安全保卫|安保|危险')
OFFICE_BAD=re.compile('征兵|或|关于|申请|上报|决定|批准|作出|提出|由|包括|审议|通过|行使|提交|制定|提请|和|或者|及|会议的|按照|讨论|任免|相应|听取|报告|表决|审查|对|中|是|经|办公室负责|需要|以前|审定|根据|，|并|在|给|向|依照|权限|各自|上级的|本条|处理|规定|同时|时|或者|接受|召集|、|报送|同意|备案|移交|接受|应当|负责|所指|材料|审批|而|的议案|审核|会议听取|召开的|原提案|后|办结|工作情况|列入|专报|^(?:请|有关情况|送|告|告由|省级以上的|有|经|纸|刊|请由|告经|名|备|告和|送请|告提请|和|交|又|告给|或者|出|所列|机构是|答复|名|呈)')
def parse(q):
    if not 8<=len(q)<=228 or q.count('。')!=1 or not q.endswith('。'):return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,NO)):return
    hits=list(FORM.finditer(q))
    if len(hits)!=1:return
    z=hits[0]
    op,who,act=z.groups()
    pre,rest=q[:z.start()],q[z.end():-1]
    if not 2<=len(pre)<=163 or len(rest)>95 or OFFICE_BAD.search(who):return
    if who in ('机构','政府','部门','机关','会议','组织','代表大会','委员会','人大','专门委员会','各部门'):return
    if op=='报' and who.startswith(('告','名','纸','备','刊','送','审','请','批','道','件','案','知','经')):return
    if pre.startswith(('如果','若','但','未','除','前','另','不','有权','其他','非','在此','议案的','前述','或者','并','其中','应当','当事人不','一是','因故','承办单位不','根据前','已经','是否','此后','经批准')):return
    if pre.endswith(('按照','根据','由','在','提前','并非','已','不','未','无','接受','应当不','需以','不是','如','说','有权不','同意不','对','或者','和','不再','资格','依法不','关于','从','重新考虑','决定是否','告','一旦','有无','以','不得','日','会后再决定','拒绝','需要时','可不','已将','同级人民政府的','之前','工作','批准的','、','的','如要')):return
    if rest and not re.fullmatch('(?:，|并|后|决定|通过后|；|执行|实施|办理|方可|再|时|确认|和|批准后|核准后|发布|公布|同意后|后方可|后实施|生效|施行|或者|组织实施).*',rest):return
    if rest.startswith(('决定','的','时','和','或者','通过后','确认','生效','施行','执行','实施','同意后','批准后','核准后','发布','公布')):return
    if re.search('的，|，由|，但|并由|未|不|自.*之日|日内|前，|，需|，如|如需|如果|后，.*的，|，或者|除.*外|异议|提请|审议后|，须|，提交|，经|，再|应当|或者|还需|，报|，方可|，其|，向.*报告|，并经|，应|，可|，市|，有关|，各|，省|，县|，及时报|，本|，报送|，转|，交',rest):return
    if rest.endswith(('的','时','前','后','之日','期限内','工作日内','情形')):return
    if op in ('提请','报请','交付') and act=='备案':return
    if any(x.count('（')!=x.count('）') or x.count('《')!=x.count('》') for x in (pre,who,rest)):return
    return LABEL[STEPS[act]],STEPS[act],pre,op,who,act,rest
def select(text):
    if not FORM.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not FORM.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,pre,op,who,act,rest=parse(quote)
    assert typ==kind and pre+op+who+act+rest+'。'==quote
    ans=', '.join('.noOutcome' if mode==m else '.confirmed' for m in ('filing','review','approval','decision','vote'))
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}", "{op}", "{who}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .confirmed ↔ e.scope check_{tag}.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_{tag}.send = .yes ∧ e.recipient check_{tag}.office = .yes ∧
      e.purpose check_{tag}.act = .yes ∧ outcome check_{tag} e = .yes :=
  confirmed_iff check_{tag} e
example : tests check_{tag} =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, {ans}, .sentOnly] := by rfl'''
