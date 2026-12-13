"""节选同一义务或选择中明确以“并”连接的行为和后续事项，核对两项记录。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
LABEL={'option':'选项中的两项关联记录','duty':'义务中的两项关联记录'}
KINDS=set(LABEL.values())
OP=re.compile('应当|必须|可以|有权|应予|不得|严禁|禁止')
JOIN=re.compile('，并且|，并|并且|并')
BAN=re.compile('拒绝|拒不|擅自|违法|违纪|违反|行政处罚|罚款|责任人|追究|处分|追责|职务犯罪|免除|不予|没收|处以|刑事|犯罪|所称|没有|未依法|未按|未在|未经|对照前款|所列|不符合|处罚|责令|不履行|前款|前条|下列|除外|免于|免予|情形之一|依法不|择一|可以不|禁止|是否|另有|另行规定|但|其中|或|同时具备|不适用|除.+外|终止|否则|可以免|并联|并行|并重|合并|兼并|吞并|并列|并非|并入|并举|并存|一并|并不|并用|并处|并罚|并无|并须|并有|并没有|并未|并给以|并发症|并轨|并案|并报时|并称|并排|并网|并将其作为|药|血|医疗|生物|病|环境风险|物种|种子|农药|危险|临床|公安|鉴定|感染|防疫|检验|疫情|疫病|实验|医务|防护|监测|应急|安防|检测|消防|治安|暴力|防范|防爆|枪|爆|安全检查|菌|战|武装|泄露|病毒|攻击|预警|监控|设施安全|警|养殖|军|侦查|放射|隐患|技术防范|刑事|动物|追捕|毒|：|；|;|:')
def parse(q):
    if not 11<=len(q)<=196 or q.count('。')!=1 or not q.endswith('。') or q.count('并')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BAN)):return
    ops=list(OP.finditer(q))
    z=JOIN.search(q)
    if len(ops)!=1 or not z:return
    m=ops[0];op=m[0]
    if op not in ('应当','必须','可以') or z.start()<m.end()+2:return
    head,left,sep,right=q[:m.start()],q[m.end():z.start()],z[0],q[z.end():-1]
    if not 2<=len(head)<=102 or not 2<=len(left)<=94 or not 2<=len(right)<=80:return
    if head.endswith(('、','不','未','非','应','能','无','包括','告知','鼓励','认为','经','由','依法不','可以不','申请','明确','规定','违背','关于','表明','强调','标明','显示','人认为','事项','提出','禁止','了','附有')):return
    if left==right or head.startswith(('或者','另','不得','前款','及','并','还','除','对其','其中','但','依照前')):return
    if any(w.startswith(('的','无','不','以及','、','其余','其他','和','及','应','须','得','另由','由','是','还应','前款','后','方可','在此基础上','及时向其','经其','未','且','，','但','也')) or w.endswith(('的','、','，','和','以及','及','与','以','等','中','为','应','除','情形','之前','所需','时','前','以后','内','起','同时','之日','期间','处理的','依据','不')) for w in (left,right)):return
    if re.search('后，|，其|，由|人，|时，|的，|，按照|，向|，对|，再|，有|，经|规定的程序，|，以|，要求|，承担|，可|，并|，有关|，在|，不得|，各|，还|，及时|后及时|、并',left):return
    if '，' in right or right.endswith('后') or re.search('同意后|核准后|批准后|有下列|要求.*的|申请.*的|，|,|向.*申请的|承担.*责任',right):return
    if any(v.count('（')!=v.count('）') or v.count('《')!=v.count('》') for v in (head,left,right)):return
    if left.endswith(('之后','后','阶段','时','前')) or right.startswith(('自行','其他','人员','其他组织','以外','后','配套','行使','且','依照其','自此','其他有关','要','取得同意后')):return
    if re.search('属于|按照.*(，|、)$|条件之一|符合.*条件|认为|情形|，未|，无|，必要|，仅|，须|，其|，需要|，若|，依照.*的|提交下列|确认.*的|以.*为条件',left):return
    if sep[0]!='，' and not right.startswith(tuple('向 及时 依法 提交 书面 取得 办理 通知 告知 报 按 在 经 将 听取 提供 接受 履行 通过 出示 签订 进行 采取 遵守 符合 登记 说明 公布 公开 予以 提出 督促 组织 负责 制定 建立 纳入 征求 做好 收集 设置 依照'.split())):return
    if op=='可以' and '再' in right:return
    mode='option' if op=='可以' else 'duty'
    return LABEL[mode],mode,head,op,left,sep,right
def select(text):
    if '并' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '并' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,h,op,a,sep,b=parse(quote)
    assert kind==typ and a!=b and h+op+a+sep+b+'。'==quote
    full,missingB,missingA,no=('both','secondMissing','firstMissing','neither') if mode=='duty' else ('optionTaken','partialOption','partialOption','notTaken')
    return f'''def check_{tag} : Rule :=
  ⟨"{quote}", .{mode}, "{a}", "{b}"⟩
theorem rule_{tag} (e : Evidence)
    (hs : e.scope check_{tag}.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_{tag} e = .{full} ↔
      e.recorded check_{tag}.first = .yes ∧ e.recorded check_{tag}.second = .yes :=
  complete_iff check_{tag} e hs hm
example : tests check_{tag} =
    [.{full}, .{missingB}, .{missingA}, .{no}, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl'''
