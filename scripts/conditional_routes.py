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
# 在分句内按“的，”分开前提和办理分支，不把同条的其他分支一并套用。
CASE_LABEL={m:'分句明示条件·'+v for m,v in LABEL.items()}
CASE_KINDS=set(CASE_LABEL.values())
KINDS.update(CASE_KINDS)
def case_parse(q):
    from scoped_acts import plain_clause, balanced
    if q[-1] not in '。；' or not plain_clause(q) or q.count('的，')!=1:return
    cond,_,ans=q[:-1].partition('的，')
    cond+='的'
    if not 3<=len(cond)<=196 or not 3<=len(ans)<=185 or not balanced(cond) or not balanced(ans):return
    if re.search('但书|本条所称|前条|依照前|上述|前项|本款|前款|事项之一|其中之一|是否|除外|其中的|另有规定的除外|依据前|依照本项|称为|前两款|'
                 '警用|警械|部队|设防|预警|疏散|装备|防护|消防器材|施救|突发事件处置|危害国家|危险物品|化工|技术措施|现场查验|设施安装|急救|生命体征|'
                 '繁殖|品种选育|检验方法|试剂|化验|培养物|采集血|血小板|医学检查|血站|采集样|有害物种|养殖技术|采血|检验操作|医疗操作|病媒|'
                 '工作秘密|依照本条第|所称的|所指的|是指|比照上述|不是指|规定的，.*规定的，',q):return
    if re.search('应当|必须|不得|有权(?!人|属|利)|可以|严禁|不一定|不同意的|决定是否|依照前|不符合本项|^(?:除|但|以及|并且|又|有的|其中|属于前)',cond):return
    if re.search('(?:的|时|前|后|为止|期间|或|和|应当|其中|为准的|情形之一)$|未履行|是否|但|除外|并可|，由|，如|，若|，则|，应|，当事人|'
                 '，其他|，还|，不|，再|，另|，各|，可以|，以外|，且由|另有|不应当|不得不|可以不|免予|未按照|不可以|不承担|犯罪|刑事|逾期|'
                 '责令.*不改正|逾期未|有权利|，造成|，责任|，因|，按照前|，否则|无需|不必|不需要|免除|应当.*前，|但是|未经.*批准，|，其|，有权',ans):return
    if re.search('^除|^且|^并|^或|^的|^要求|^认为|^对其.{1,15}的|^经.*同意的',ans):return
    ms=list(re.finditer(r'应当|必须|不得|可以|有权(?!利|人|属|机关|单位|部门|组织)|严禁|不予|不再|不适用|不纳入|不列入|不受理',ans))
    if len(ms)==1:
        op=ms[0]
        who,act=ans[:op.start()],ans[op.end():]
        if len(who)>65 or not balanced(who) or not balanced(act) or re.search('要求|是否|规定|决定|认为|表明|建议|涉及|依据|属于|说明|按照|依照|通过|批准|告知|适用|是指|以.*为由|[，、]$|[不未无所且在为并能或将受由应的]$',who):return
        if len(act)<2 and op[0]!='不受理':return
        if re.match(r'[的，、或和及]|^(人|部门|机构|机关|利|证书)',act):return
        mode=MODES[op[0]]
    elif ms:return
    elif re.match('(?:可依法|可向|可由|可采取|可申请|可按|可给予|可处以|可依照|可参照|可予以|可分别|可要求|可通过)',ans):
        mode='option'
    elif re.match('(?:应依法|应及时|应予以|应按照|应由|应在|应予|应当|应向|应依照|应办理|应承担)',ans):
        mode='duty'
    elif re.match('^(?:由|交由|依法由|分别由|统一由|委托).{1,120}(?:部门|政府|单位|组织|机关|机构|委员会|法院|当事人|企业|权利人|责任人|经营者|申请人|主管机关|基金|所有人|代表大会|主席团|办事处|街道|乡镇|所有权人|本人|管理人|负责人|业主|权利人|公安|学校|公司|当事人|工会|承包人|代表团|管理者|办事机构|鉴定人|所有者|负责人|使用人|经营人|建设方|家庭|所在组织).{2,}',ans):
        mode='assignment'
    elif re.search('^(?:从其规定|从其约定|依其规定|依其约定|适用|比照|参照|依照|按照|根据|遵照|按|执行|依据|依).*(?:其规定|规定|标准|法律|条例|规则|规章|办法|要求|条|约定|执行|章程|》)',ans):
        mode='referral'
    elif re.match('^享有.{1,45}(?:权利|权|待遇|权益)',ans):mode='right'
    else:return
    return CASE_LABEL[mode],mode,cond,ans

def case_select(text):
    from scoped_acts import lead_pieces
    for q in lead_pieces(text):
        r=case_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]


FRAME_ROUTE={m:'条件或办理时点对应的'+v for m,v in LABEL.items()}
FRAME_ROUTE_KINDS=set(FRAME_ROUTE.values())
KINDS.update(FRAME_ROUTE_KINDS)
FRAME_BOUNDARY=re.compile('(?:的|时|后|前|期间|以内|之内|之后|以前|之前|以后|之日起|完成后|情形下|情况下|过程中|届满后|范围内|以内|期限内|届满前|时限内|情形之一的)，')
def frame_route_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced
    if not review_segment(q) or q[-1] not in '。；':return
    if re.search('武警|公安.*装备|控制技术|民用爆|弹|防御设施|发射|疫（菌）|转移毒|设备操作|制备|重大事故应急|医疗救治|安装.*设备|布设|武力|侦察|检验技术|报警|防护|治安防范|行政强制措施|防暴|恐怖|防范措施|搜查|警务|前款|前项|前条|本条第|上款|后款|前述|上述|本款|后项|以上行为|第一款|下列|其中之一|，如有|是否|另有约定的除外|除外|不在此限|免于|所称|是指|又称|视为|或者可以|否则|应否|随后|为防止|有关条款的除外|法律另有规定的除外|特殊约定|但书|应当承担的|前两款|应当.*的，|不能.*的除外|免予|拒绝接受|另行通知|免除|不宜|并非|无须',q):return
    marks=list(FRAME_BOUNDARY.finditer(q))
    if not marks or len(marks)>2:return
    i=marks[-1].end()-1
    left,right=q[:i],q[i+1:-1]
    if len(left)<4 or not 3<=len(right)<=220 or not balanced(left) or not balanced(right):return
    if re.search('^(?:但|或|以及|其中|因此|另|有关规定|其|除非|同时|上款|除此|前述|上述|此外|对于以上|并且|并有|并由|本款|并|从而)|(?:所称|下列|本条例所指|不适用|责令|处罚决定|处以|没收|认定为|追究刑事|承担赔偿|按照前|免予|不追究|必须|应当|不得|可以|禁止|有权|不予|予以|严禁|，由|，依法|，另|，拒不|规定如下|说明为|等于|不追责|依法处理|解释为|负责解释|罚款)|除.{1,62}外',left):return
    if re.search('^(?:并|且|则|也|，|、|或|另|从重|依据前款|依法不|不能|未经|但)|(?:者的|的，|时，|前，|后，|除.*外|例外|不在此限|再次.*的|不起诉|方可|才可|否则|如果|，予以|，有下|，具体|，可以|，应|，则|，另|，其余|，但|，由|，如|，依照|，拒|，其他|，责令|，有权|，不再|，不得|，构成|，经|，市人民)|(?:的|所|以后|以前|采取|，|或|及|与|和|、|前|后|时|根据|期间|除外)$',right):return
    marks=list(MARK.finditer(right))
    if right.startswith(('由','仍由','分别由','交由','改由','统一由','依法由','另由')) and len(right)>=6:
        if re.search('^(由|仍由|分别由|交由|改由|统一由|依法由)(?:此|于|原|来|其原因|本条第)',right) or re.search('是否|不由|委托的除外|处理的规定',right):return
        mode='assignment'
    elif len(marks)==1:
        mark=marks[0]
        lead,op,act=right[:mark.start()],mark[0],right[mark.end():]
        if len(lead)>76 or not 2<=len(act) or not balanced(lead) or not balanced(act):return
        if lead and re.search('认为|未|要求|禁止|视为|规定|^对|将|允许|向|属于|^由|通知|拒绝|应否|，|按照|申请|提供|接受|必须|要|依据|知道|所|是否|经批准|指出|决定|应予|确认|有必要|不$|的$|应$|及$|责令|编制',lead):return
        if op=='有权' and (lead.endswith(('享','具','拥','持','所')) or act.startswith(('属','人','证','利','单位','机关','机构','组织'))):return
        if op in ('不再','不受理','不列入','不予','不纳入','不适用') and not right.startswith(('不受理','不列入','不予','不纳入','不适用')):return
        if re.search('^(?:[，、和的]|不予|不再|非|是指|免予|无须)|的情形|中的|可以不|不应当|不得不|不可以|不必|未依法|不适用的|后再|的范围|禁止的|不符合.*规定的',act):return
        mode=MODES[op]
    elif ORIGIN.search(right) and re.search('规定|办法|法》|条例|标准|细则|制度|规则|要求|程序|法规|政策|规范|约定|文件',right):
        mode='referral'
    elif right.startswith(('从其规定','依其规定','按其规定','适用其规定','从其约定')) and '另有' in left:mode='referral'
    else:return
    return FRAME_ROUTE[mode],mode,left,right

def frame_route_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；。]',x):
        if not FRAME_BOUNDARY.search(q) or x.count(q)!=1:continue
        r=frame_route_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]


INTRO='''import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

'''
def render_clause(tag,kind,quote):
    typ,mode,left,right=frame_route_parse(quote) if kind in FRAME_ROUTE_KINDS else case_parse(quote) if kind in CASE_KINDS else parse(quote)
    assert typ==kind and quote==left+'，'+right+quote[-1] and quote[-1] in '。；'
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
