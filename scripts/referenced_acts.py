"""核对同一办理事项中的援引依据、版本及行为记录。无从推断被援引文件的内容。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
LABELS={'direct':'按明文援引核对办理','analogous':'按参照援引核对办理'}
KINDS=set(LABELS.values())
JOIN=re.compile('按照|依照|依据|根据|参照')
REF=re.compile(r'(?:^|的|有关|相关|国家|本市|本省|本自治区|本区|市|县|法律|法规|规章|政策|前款|前项|本条|本款|本章|本节|条例|条|项|款|条文|办法|细则|规定|部门|政府|文件|标准|程序|权限|制度|行政区|人民代表大会|委员会|要求|主管机关|主管部门|协议|章程|合同|约定|》|规则|地方|上级|行业|专项|财政|财务|税收|法律法规|自治区|现行|管理)规定$')
BADREF=re.compile(r'除外|另有|其他.*规定的，|法律责任|有下列|第[（(]|以下|下列|不适用|不再|不受|不应|不用|不得|可以不|禁止|严禁|例外|未按|违反|未依|未参照|未根据|未按照|没有规定|尚未|不符合|不按|不依|不执行|不予|为此|对前|处罚|责令|赔偿|罚|处分|刑事|处理的，|承担|退还|追究|依法查处|违法|代履行|有权拒绝|从其|另行规定|没有|不属于|不参照|补植|动物诊疗|兽医|兽药|防疫|未履行|追偿|不按照|不依照|制定本|不适宜|免除|督促.{0,15}依照|审批权限由|[“”‘’"：:；;()/\\（）!?？！]|但[是，]|不适合|不具备|不履行|不履[行约]|尚无|没有|未作|未规定|未能')
ACT=re.compile('^(?:执行|实施|实行|处理|确定|进行|核定|制定|采取|征收|发放|管理|履行|给予|予以|作出|作好|做好|完成|开展|建立|办理|组织|负责|提供|申请|修改|登记|变更|交纳|缴纳|提交|转让|支付|享受|纳入|及时|重新|行使|编制|收取|发布|报送|报请|公布|公示|奖励|使用|签订|参加|取得|保护|报|审查|安排|审定|调整|批准|持有|划定|补偿|补助|评价|代收|向|为|在|从|与|将|对|由|经|通过|统一|上报|考核|申报|备案|审议|选举|提请|转交|答复|评估|出具|设置|配备|调查|分配|选定|接受|购买|解决|计算|列入|拨付|保管|规划|监管|落实|保障|提取|补办|报批|建设|监督|退回|公告|享有|获得|减免|收缴|保存|公开|完善|组织实施|划拨|移交|核发|核准|补发|检查|申领|适用|核实|修订|告知|编报|颁发|上缴|保留|送交|增加|征求|说明|听取|出资|报经|考察|报备|记入|聘任|推选|选聘|评定|设立|给付|提出|设定|签署|改正|收集|认定|记录|通知|换发|聘用|同步|补充|提起)')
def parse(q):
    if not q.endswith('。') or len(q)>202 or any(p.search(q) for p in (STOP,BAD,UNSAFE,BADREF)):return
    ms=list(JOIN.finditer(q))
    if len(ms)!=1:return
    m=ms[0]
    before,word,tail=q[:m.start()],m[0],q[m.end():-1]
    if len(before)<2 or before.endswith(('未','不','没有','否','无','拒绝','能否','是否','尚未','未能')):return
    r=re.match('([^，,。]{0,49}?规定)([，,]?)(.+)$',tail)
    if not r:return
    ref,sep,act=r.groups()
    if '规定' in act or not REF.search(ref) or not ACT.match(act):return
    if ref.startswith(('其','原','该','有关部门对','下','上述','其他有关部门对','时','在','第一个','约定的')):return
    if re.search('按照|依照|参照|根据|制定的标准|事项，|属地原则|时间|期限|有关人民政府要求|条件|履行|依法办理|义务|或是|[。；;]',ref):return
    if ref.count('《')!=ref.count('》') or act.count('《')!=act.count('》'):return
    if not 2<=len(act)<=85 or re.search('的[，,。]|的$|时[，,]|后[，,]|[，,].{0,15}(?:必须|应当|可以|享有|方可|有权|方能)|前[，,]|按照|应当|必须|可以|例外|但是|确定的|有关的|有权|属于|视为|作为|享有的|事项的|如果|不予|可以不',act):return
    key='analogous' if word=='参照' else 'direct'
    return LABELS[key],key,before,word,ref,sep,act
def select(text):
    if '规定' not in text or not JOIN.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1100 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '规定' not in s or '（' in s:continue
        q=s+'。'
        r=parse(q)
        if not r or x.count(q)!=1:continue
        return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,mode,before,word,ref,sep,act=parse(quote)
    assert label==kind and '"' not in quote
    ok,a,b=('directMatch',)*3 if mode=='direct' else ('analogyMatch','wrongAdaptation','pending')
    return f'''def check_{tag} : Rule :=
  ⟨"{before}", "{word}", "{ref}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = success check_{tag}.mode ↔
    e.scope check_{tag}.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_{tag}.authority = .yes ∧ e.version check_{tag}.authority = .yes ∧
    route check_{tag} e = .yes ∧ e.performed check_{tag}.act = .yes ∧
    e.conformity check_{tag}.authority check_{tag}.act = .yes :=
  success_iff check_{tag} e
example : tests check_{tag} =
    [.{ok}, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .{a}, .{b}, .actAbsent, .pending, .inconsistent, .pending] := by rfl'''
