"""限定联名这一条路径，计算固定人数或明确分数门槛。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from index import cn
from check_amounts import number
LABEL={'fixed':'联名路径人数下限','ratio':'联名路径比例下限'}
KINDS=set(LABEL.values())
DENY=re.compile('下列情形|下列条件|另有规定|不适用|不包括|不计算|法律责任|视为|不满|拒绝|未达到|不得|少于|未满|免除|不超过|不应|不足|未达|未按|非经|超过.*联名|刑事|军事|生物|枪|安防|武器|卫队|公安|警察|消防|安保|保密|部队|恐怖|战时|犯罪|行政强制|伤害|监控|安全防范|涉密|炸|暴力|违禁|警卫|侦查|国家安全|军事设施|安全检查|投票无效|无效票')
NUM=r'[一二三四五六七八九十百0-9]{1,5}'
FIXED=re.compile('('+NUM+')(?:人|名)以上(?:的)?(?:市人大代表|代表|委员|常委会组成人员|常务委员会组成人员|选民|村民|业主|组成人员|职工|居民)?(?:书面)?联名')
RATIO=re.compile('('+NUM+')分之('+NUM+')以上(?:的)?(?:本级|全体|本选区|原选区|本村|市|县|乡|全村|本组|本小组|村民小组|本届|本次会议)?(?:人大代表|代表|委员|选民|村民|居民|业主|职工|组成人员|村民代表|常委会组成人员|常务委员会组成人员|村民小组成员|有选举权的村民|村民会议成员|户的代表|户代表|年满十八周岁的村民)?(?:书面)?联名')
SIGNER=re.compile('代表|委员|组成人员|选民|村民|居民|业主|职工|理事')
def value(s):
    if s.isdigit():return int(s) if str(int(s))==s else 0
    try:n=number(s)
    except (IndexError,ValueError,KeyError,TypeError):return 0
    return n if n and n<=500 and cn(n)==s else 0
def parse(q):
    if not 10<=len(q)<=390 or q.count('。')!=1 or not q.endswith('。') or q.count('联名')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,DENY)):return
    a=RATIO.search(q)
    if a:
        mode='ratio'
        den,num=map(value,a.groups())
        if not 1<=num<den<=100:return
    else:
        mode='fixed';a=FIXED.search(q)
        if not a:return
        den,num=0,value(a[1])
        if not 2<=num<=500:return
    pre,phrase,after=q[:a.start()],a[0],q[a.end():-1]
    if pre.endswith(('不','未','或不','至少','以上','超过','不足','需要超过','最多','少于','不多于','达到','分之','百','千','万','十','两')):return
    if re.search('[一二三四五六七八九0-9]$',pre):return
    if not SIGNER.search(pre[-47:]+phrase):return
    if not re.search('建议|质询|提案|提出|请求|提议|推荐|罢免|申请|动议|提名|提请|议案|撤职|书面|委托|表决|要求|推选|提名|议题|推荐|提案人|候选人|召开|联名的|会议|名单|审议|决议|报送|推举|异议|法规案',q):return
    return LABEL[mode],mode,pre,phrase,after,num,den
def select(text):
    if '联名' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '联名' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[len(r[2]),len(r[3]),len(r[4]),r[5],r[6]]]
INTRO='''import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,pre,phrase,after,num,den=parse(quote)
    assert typ==kind
    written='书面' in phrase
    a,b=('wrongForm','pending') if written else ('met','met')
    limit=f'.ratio {num} {den}' if den else f'.count {num}'
    total=den if den else num+1
    boundary='below' if den else 'met'
    return f'''def check_{tag} : Rule :=
  ⟨"{quote}", {limit}, {str(written).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ e.scope check_{tag}.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_{tag} e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_{tag}.minimum e.total e.uniqueSigners = true :=
  met_iff check_{tag} e
example : tests check_{tag} {total} {num} =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .{boundary}, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .{a}, .{b}] := by rfl'''
