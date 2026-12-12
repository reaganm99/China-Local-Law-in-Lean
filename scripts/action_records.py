"""以同一份办理记录核对主体、事项与明示的行动，不拼接不同案件。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

VERBS={'制定':'make','制订':'make','编制':'prepare','建立健全':'buildAndImprove','建立':'build',
       '健全':'strengthen','完善':'improve','设置':'setUp','设立':'create','开展':'carryOut',
       '履行':'fulfill','落实':'implement','执行':'execute','实施':'apply','组织实施':'organizeExecution',
       '组织开展':'organizeWork','公布':'publish','公开':'disclose','发布':'issue','公示':'post',
       '申报':'declare','报送':'reportTo','提交':'submit','受理':'accept','审查':'examine','审核':'check',
       '审议':'deliberate','批准':'approve','核准':'authorize','表决':'vote','备案':'file','登记':'register',
       '监督':'oversee','检查':'inspect','评估':'evaluate','考核':'assess','记录':'record','保存':'save',
       '保管':'keep','移交':'transfer','归档':'archive','通知':'notify','告知':'inform','答复':'answer',
       '出具':'provide','发放':'distribute','颁发':'grant','听取':'hear','征求':'seek',
       '报告':'report','调查':'investigate','处理':'handle','作出':'render','签订':'sign',
       '提供':'supply','缴纳':'pay','参加':'attend','接收':'receive','报请':'request','办理':'process',
       '召开':'convene','公布实施':'publishAndApply','签署':'signOff','提出':'propose','安排':'arrange',
       '明确':'specify','划定':'demarcate','邀请':'invite','配备':'equip','申请':'applyFor',
       '组织':'organize','报批':'submitApproval','公示并公布':'postAndPublish','支付':'remit',
       '采取':'take','遵守':'observe','遵循':'follow','配合':'assist','接受':'undergo','完成':'complete'}
RULE=re.compile(r'([^。；：]{1,108}?)(应当|必须|可以)('+'|'.join(sorted(VERBS,key=len,reverse=True))+r')([^。；：，]{2,90})[，。；]')
KINDS={'同一记录办理事项核对','同一记录可选事项核对'}
BLOCK=re.compile(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff]|其他情形|下列|以下[各规]|应当|必须|可以|不得|不予|不能|严禁|另行规定|不必|无须|无需|不应|是否|另有|未能|违反|否则|不再|不具备|不符合|责令|拒不|逾期不|未按|危险品|武器|安检|应急处置|刑事|监控|治安|强制执行|医疗|病原|枪支|公安|安全检查|暴力|（[一二三四五六七八九十0-9]+）')
WEAK=re.compile(r'^(?:规定的|规定要求|有关规定$|的|应|前款|上款|以下|相应措施$|必要措施$|有效措施$|其他措施$|有关措施$|其|与|及|和|并|或者|、|等|为|相关规定$|执行的|人员的|前|在内|方式|情况|自行|措施|必要的措施$|有效的措施$|有关工作$)')
def parse(q):
    m=RULE.fullmatch(q)
    if not m:return
    ctx,mode,verb,what=m.groups()
    if BLOCK.search(ctx+what) or WEAK.search(what):return
    if ctx.endswith(('不','可不','未','尚未','并不','能否','其','不再','以','认为','可以','没有','不应','关于','所','被','不必','无需','国家规定','需要','要求','不得','不宜','规定','严重的除外')):return
    if any(t.count(a)!=t.count(b) for t in [ctx,what] for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if what.endswith(('的','之前','时','后','以前','前','为','方式','情况下','或者','和','以及','日内','期间','工作日内','以内','达到','分别','以上的','以下的','等','、','而','后方可','之一','为主','依法','如下','有关规定的','为准','有下列')):return
    if ctx.count('，')>4 or re.search('对未|未依法|不需要|未经|有下列|前项|本条|存在下列|下述|追究|拒绝|不予|不适用|关于|认为|要求.*的|未履行|除非',ctx):return
    if verb in ('公开','公示') and what.startswith(('透明','竞争','公平','公正','公开','选拔','招标','拍卖','场所')):return
    if verb=='采取' and (len(what)<5 or '等方式' in what or what.endswith(('形式','措施的','等措施的'))):return
    if '或者' in what or what.startswith(('由','各自','并且','选择','或','且','具体、','清楚','适用的','必要措施','采取措施','也可','方法','有下列')):return
    if what in ('要求','必要措施','明确','具体','清晰','便利','方便','力量','相应的措施','适当措施','法律','法律法规','法律、法规','法定职责','相应的职责','义务','本法','工作','事宜','情况','其职责','责任','人员','意见','有效措施','内容','责任制'):return
    if verb=='明确' and len(what)<4:return
    if verb=='采取' and (what.startswith(('下列','措施','必要的','以下','有效的','相应的')) or what in ('适当的方式','多种形式','多种途径','适当的形式')):return
    if verb=='提供' and what.startswith(('者','的','和','方','、')):return
    if verb=='接受' and what in ('审查','处理','调查','管理','监督','意见'):return
    if verb in ('建立','健全','完善') and '、'==what[0]:return
    if re.search('^[^，。]{0,5}等(?:[类形式方式]|工作)|[或者]其|之日|须经|具体实施办法由|申请人的|提请.*的规定|形成.*以后|会议召开前',what):return
    if verb=='组织' and what.startswith(('者','的','和','机构','形式','人员','领导','或者','体系','审批','工作','管理','实施','开展')):return
    if verb=='建立' and what.startswith(('、','并','和')):return
    if verb in ('申请','报请') and what.startswith(('人','主体')):return
    if verb=='履行' and what in ('职责','义务','有关职责','法定职责'):return
    if verb=='作出' and what in ('处理','决定','规定'):return
    if what in ('审批','报备','提交','手续','有关规定','规定','登记','手续的','监督','处理','措施','报告','赔偿','活动','决定','本规定','本条例','本办法'):return
    if any(y in what for y in ('在规定时间内','以下几项','为条件','为依据','列明的','以下措施','视为','之日起','中规定的','之内','不得','否则','时应')):return
    return ('同一记录可选事项核对' if mode=='可以' else '同一记录办理事项核对'),ctx,mode,verb,what

def select(text):
    if not any(x in text for x in ('应当','可以','必须')):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for s in re.findall('[^。；]+[。；]',x):
        m=RULE.match(s)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

'''

def render_clause(tag,kind,quote):
    label,pre,mode,verb,target=parse(quote)
    assert label==kind
    v=VERBS[verb]
    constructor='act'+v[0].upper()+v[1:]
    miss='.unused' if mode=='可以' else '.noRecord'
    stages=', '.join('.matched' if v==x else miss for x in ['make','submit','approve','publish','implement'])
    return f'''def check_{tag} : Rule :=
  ⟨"{pre+mode}", {str(mode=='可以').lower()}, .{constructor}, "{target}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ backed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, {miss}, {miss}, {miss}, {miss}, {miss},
     .matched, .pending, .pending, .matched, .outside, .pending,
     {stages}] := by rfl'''
