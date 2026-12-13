"""从带完整前件的条件句判断应走的后件分支。不在此推演后件内部的法律效果。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
LABEL={'duty':'完整前件与应办分支','option':'完整前件与可选分支','ban':'完整前件与禁止分支','right':'完整前件与行权分支','assignment':'完整前件与指定办理分支','referral':'完整前件与适用依据分支','exclusion':'完整前件与排除分支'}
KINDS=set(LABEL.values())
OUT={'duty':'required','option':'possible','ban':'prohibited','right':'available','assignment':'assigned','referral':'referred','exclusion':'excluded'}
SPECIAL=re.compile('辅警|机场|导航|军用|国防|作战|安检|军事|军分区|保密|武装|警|应急|防空|危化|化学|种子|动植物|动物|药|监控|无线电|威胁|暴力|畜禽|生物|种质|技术防范|传染|救护|防范措施|安全设施|涉密|治安|公安|人体|危险|伤害|医疗|检验|网络安全|病害|菌|疫|检测|防护|信号干扰|战备|爆|毒|军人|战时|反恐|遗传|狩猎|防卫|导弹|枪|民兵|急救|技术侦查|武器|培养基')
EXCEPTION=re.compile('除外|不受.*限制|另有约定|不在此限|另有特殊规定|除[^。；]{0,55}外|另作规定|免除|除非|可以免予|另有规定的除外|但是|但有|例外|免予')
DROP=re.compile('下列|前款|前项|前条|前两款|前述|上款|上述|其中之一|但|本款|依照前|本条第|所称|指的是|是指|符合下列|下列各项|以下情形|[：:;；]|第[一二三四五六七八九十]+项.*第[一二三四五六七八九十]+项|情形之一|特指|以下简称|所谓|也就是说')
MARK=re.compile('应当|必须|可以|不得|有权(?!人|利|属|单位|机关|部门|组织|证|的|方|机构)|禁止|严禁|不予|不再|不适用|不纳入|不列入|不受理')
MODES={'应当':'duty','必须':'duty','可以':'option','不得':'ban','有权':'right','禁止':'ban','严禁':'ban','不予':'exclusion','不再':'exclusion','不适用':'exclusion','不纳入':'exclusion','不列入':'exclusion','不受理':'exclusion'}
ORIGIN=re.compile('^(?:依照|按照|依据|根据|适用|参照|执行|依|按|从其|从|遵照|遵循)(?:[^，。]{0,110})(?:规定|办法|规则|细则|条例|条|法规|规章|标准|法律|约定|决定|章程|程序|制度|政策|要求|法律法规|办法|规范|》)')
def safe(q):
    if not q.endswith('。') or q.count('。')!=1 or len(q)>320:return False
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE,SPECIAL)):return False
    return all(q.count(a)==q.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')])
def clean(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return ''
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,EXCEPTION)):return ''
    return x
def parse(q):
    if q.count('的，')!=1 or not safe(q) or DROP.search(q) or EXCEPTION.search(q):return
    i=q.index('的，')+1
    left,right=q[:i],q[i+1:-1]
    if not 4<=len(left)<=158 or not 3<=len(right)<=154:return
    if left.startswith(('其中','各项','其余','但','或者','且','并且','并','或','和','各款','即','本条','其他','分别','上述','以及','另','（一）','一是','前','同时','对于有','法律另有规定，')):return
    if left.endswith(('为目的','目的','形成的','如下的','本条规定的','其他规定的','另有约定的除外的')) or left.count('，')>3:return
    if re.search('应当|必须|不得|严禁|可以|享有|有权(?!人|证|属|机关|部门|机构)|禁止|指的是|另有.*另有',left):return
    if any(s.count(a)!=s.count(b) for s in (left,right) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if re.search('或者由|，由|，经|，如|，在|，若|，对|，应|，依|，可|，须|，其|，未|，并由|，其他|，同|，除|，县|，市|，省|，当|，需|，有|，按|，还|另有|可以不|不应当|不得不|不可以|无需|不必|可以免|未依法|是否|不承担|不属于|责令|根据需要可不|另行处理|而且|不得以|不再适用',right):return
    if right.startswith(('并','或者','和','以及','其中','由此','从事','因','如','除','未','但','其他情形','其余','又','也有','以上','对此','有的','再','则由其所在的')):return
    if right.endswith(('的','后','前','时','处理的','等','其中','期间','以外','除','或','并','中','同时','以上','以下','内的','之日','之日起','之一','的情况','的行为','的情形')):return
    if right.count('，')>1:return
    ms=list(MARK.finditer(right))
    if len(ms)>1:return
    if ms:
        m=ms[0]
        if m.start()>59 or '，' in right[:m.start()] or right[:m.start()].endswith(('对','按照','根据','规定','依法必须','应该','认定','享','属于','有','或','且','的','不','认为','为','所','所有','依照','国家规定','法律法规','以及','受','由')):return
        if m[0] not in ('不受理',) and len(right[m.end():])<2:return
        if right.startswith('由') and m.start()>0:return
        if right[m.end():].startswith(('，','的','而','与','以及','或者','和','、')):return
        mode=MODES[m[0]]
    elif ORIGIN.match(right):
        if right.startswith(('按时','从事','按照下','依申请','从未','从本','从轻','从重','从严','从宽','从其职','从中','按需','依职权')):return
        if not re.search('执行|办理|处理|审查|确定|计算|进行|适用|规定|支付|缴纳|补偿|实施|赔付|结算|管理|落实|标准|程序|办法|条例|》|规章|法规|约定|批准|登记|收取|补足|核定|补办|报批|标准|申请|给予|参照|遵守|遵循',right):return
        mode='referral'
    elif right.startswith('由') and re.search('政府|委员会|部门|单位|机关|组织|机构|企业|公司|当事人|权人|负责人|经营者|代表|村民|业主|职工|法院|人民团体|管理人|办事处|会议|主席团|工会|代表团|人大|建设者|申请人|管理者',right):
        if len(right)<7 or re.search('由此|由于|由此产生|由.*决定是否|由其自行|由此引起|由来|由[^，]{0,12}的相关',right):return
        mode='assignment'
    elif re.fullmatch('不(?:予以|得|再|予|享受|适用|列入|纳入|受理|备案|批准|计入|具备|作为|办理|参与|参加|参加评选|予受理|予通过|批准|收取|计算|收费|作出|包括|给予)[^，。]*',right):mode='exclusion'
    else:return
    return LABEL[mode],mode,left,right
def select(text):
    if '的，' not in text:return
    x=clean(text)
    for sentence in x[:-1].split('。'):
        if '的，' not in sentence:continue
        q=sentence+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

'''
def render_clause(tag,kind,quote):
    typ,mode,left,right=parse(quote)
    assert typ==kind and quote==left+'，'+right+'。'
    ans=OUT[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{left}", "{right}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    applyRule check_{tag} e = result check_{tag}.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_{tag}.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_{tag}.response = .yes :=
  triggered_iff check_{tag} e
example : tests check_{tag} =
    [.{ans}, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl'''
