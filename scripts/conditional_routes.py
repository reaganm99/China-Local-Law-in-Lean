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


# 只确定本句明示的转引、职责分配或程序分支，前款和本条所列各项均作为外部条件。
PROCEDURAL_LABEL={k:'按条内指引核对'+v for k,v in LABEL.items()}
PROCEDURAL_KINDS=set(PROCEDURAL_LABEL.values())
KINDS.update(PROCEDURAL_KINDS)
PROCEDURAL_AVOID=re.compile('危害设施|军事|安保措施|保卫工作|试剂|设防|技术参数|布控|武警|判定标准|应急处置|报警|生物防治|检验技术|技术处置|技术设备|警力|防范设施|处置技术|技术防范|制毒|种苗|病虫|枪|毒株|检测设施|预警|作业规程|装备配备|用药|患者|送医|手术|育苗|爆竹|警务|手段|救治|种质|临床|操作方法|诊疗|治疗方案|化学品|警卫|防治技术|病媒|防火设施|监测设备|监测装置|现场处置|装置使用|安全设备|呼吸机|采集血|采样|活体|疫病|试验|种植技术|培养方法|生产技术')
def procedural_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced
    if not review_segment(q) or PROCEDURAL_AVOID.search(q) or q[-1] not in '。；' or '，' not in q:return
    if re.search('除外|但书|但是|不在此限|另有约定|处置办法另行|明确除外|免予|不受.*限制|所称|是指|以下情形之一的除外|本条所称|未履行.*的情形|是否.*的情形|之一的行为|不承担|^但|^除.*外|[，、和及]的，',q):return
    for m in reversed(list(re.finditer(r'(?:的|时|以后|以前|之后|之前|完成后|成立后|完毕后|终结后|期间|批准后|通过后|结束后|届满后|公布后|发布后|收到后|施行后|审议后|备案后|送达后|表决前|以前|表决后|申请后|同意后|确认后|审查后|决定后|无效后|期满后|受理后|撤回后|未通过|不一致|另有规定|法律法规已有规定|尚未构成犯罪|未构成犯罪)，',q))):
        left,right=q[:m.end()-1],q[m.end():-1]
        if not 3<=len(left)<=195 or not 3<=len(right)<=165 or not balanced(left) or not balanced(right):continue
        if re.search('的，|后，|时，|[，、的或和与及在后前]$|，(?:其|并可|也可|应当|不得|但|另|未|不再|由|本|如|若|其他|否则|经|逾期|可以|情节|对|方可|并由|有关|造成|应予|仍|发生|依照上|涉及|市|县|省)|之一的|不予以.*除外|应当.*的规定|必须.*方可|除.*以外',right):continue
        if re.search('已经.*的，.*的，|^(?:所称|或者由|以此|即|以及|至于|是|同时还有|前项是|属于|即使|也就是说)|，(?:责令|处以|应当|必须|不得|可以|由.*予以|处以|给予|没收|吊销|免予|仍不|拒不|依法追究).+的，',left):continue
        if re.search('^(?:从其规定|执行其规定|从其约定|依照|按照|参照|适用|根据|按其|依其|依照其|依有关|按规定|按国家|按有关|按本|依本|分别依照|遵照|按照其|依《|依照《|依其|依照国家)',right) and re.search('从其规定|从其约定|规定|办法|条例|规章|法律|法规|有关要求|程序|规定执行|约定|细则|标准|第.+条|》',right):
            mode='referral'
        elif re.search('^由.{2,95}(?:机关|单位|主体|委员会|政府|部门|局|组织|机构|办事处|代表大会|人员|当事人|司法机关|企业|人|个人|主席团|主任会议|会议|法院|检察院|处|会|经营者|主管|市县|有关方面|执法队|团体|其所在单位)',right) and not re.search('^由于|^由此|负责的|^由其.*的规定|^由其.*的行为|^由.*组成$|可以|有权|不得|不予|禁止',right):
            mode='assignment'
        elif re.search('^(?:不予|不再|不适用|不纳入|不列入|不受理|不得列入)',right):mode='exclusion'
        elif len(MARK.findall(right))==1 and not re.search('依法应当|必须的|认为必须|不得不|可以不|可以免|应当.*的情形|应当承担的|不应当|批准.*方可|方可|所有权|禁止性|不可以|履行其应当|明知|法定应当|应当知道|认为应当|认为可以|可以依法决定是否|所禁止|不履行|下列|规定应当|应当的|属于|授权的|未按|机关有权.*的规定|是否应当',right):
            hit=MARK.search(right)
            if hit.start()>60 or len(right)-hit.end()<2 or not balanced(right[:hit.start()]) or re.search('[的不未所为有及与须或将按向]$',right[:hit.start()]):continue
            if hit[0] not in ('应当','必须','可以','不得','有权'):continue
            mode=MODES[hit[0]]
        else:continue
        return PROCEDURAL_LABEL[mode],mode,left,right

def procedural_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；。]',x):
        if '，' not in q or x.count(q)!=1:continue
        r=procedural_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

# 按明写“由”的事项及指定主体分开核对，包含分工、共同主体和后续步骤的右侧保留整段。
ALLOCATION_KIND='事项与原文指定办理方'
ALLOCATION_KINDS={ALLOCATION_KIND}
KINDS.update(ALLOCATION_KINDS)
ASSIGNED_TO=re.compile('部门|机关|委员会|政府|单位|组织|机构|检察院|法院|执法局|代表大会|办事处|建设者|经营者|管理者|使用者|负责人|用人单位|总工会|工会|法制委|主席团|代表团|会议|权利人|选民|各级|代表|管理局|村民|居民|个人|市长|县长|行政主管|人民团体|公民|社会团体|社区|公司|管理人|企业|业主|银行|当事人|学校|机关|投资人|经办人|双方|所有者|产权人|承包人|承租人|监护人|利害关系人|执法人员|当事各方|职工|本级财政|同级财政|主管人员|服务中心|管理处|管理所|收费站|管理办公室')
ASSIGNED_ACTION=re.compile('签[署发订]|办[理结]|决定|裁决|行使|负责|报[送告批]|指定|审[议查核批定]|表决|组织|提出|主持|进行|批准|选举|受理|设[立置]|推[选荐]|实[行施]|监[督管]|管[理辖]|制定|编制|公布|发布|解释|提供|承担|负担|确[定认]|划定|委托|考核|保障|撤销|作出|支付|安排|保管|处理|发[放布给]|执行|追究|给予|给付|出具|处理|登记|制发|任免|核[定准发]|收取|计算|负担|征收|收回|出资|列入|通知|退还|收缴|检查|验收|予以|责令|查处|处罚|处以|没收|纠正|补偿|赔偿|实施|表彰|奖励|聘任|颁发|授权|拨付|支出|编入|选派|负责|召集|推举|提请|命名|解决|协调|协商|认定|作出|调查|备案|主持|依法|会同|统一|分别|具体|按照|依照|根据')
def allocation_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced
    if not review_segment(q) or PROCEDURAL_AVOID.search(q) or q[-1] not in '。；':return
    if re.search('所称|是指|可以|有权|应当|必须|或者由|另由|也由|可由|不得|不应|不由|应由|禁止|严禁|不予|除外|另有规定|免于|例外|且由|须由|但|方可|取决于|是否|自由|理由|案由|事由|由于|经由|原因由|由此|所在单位的同意|免予|，可由|有下列|下列|交由|以便|享有|不再|无权|适用范围|名额由.*组成|无须|非经|不得已|当且仅当',q):return
    if q.count('由')!=1:return
    left,tail=q[:-1].split('由')
    if not 2<=len(left)<=155 or not 4<=len(tail)<=189 or not balanced(left) or not balanced(tail):return
    if left.endswith(('，并','，再','，且','或','或者','的内容为','须','应','可','仍','要','不','除','并','原','委托','规定由','授权','批准','决定','确定','要求','指定','规定的','之一是','指','以','改','为','是','同意','经','委派','许可','需','因','所','责成','按','支持','允许','依法','安排','经，','通过','由','受','享','及','与','和','的权利','将','认为','涉及','鼓励','，也','只有','必须','选择','对','委任','负责','从','通知','、','允许','适用','属','擅自','依照','按照')):return
    if left.startswith(('未经','但是','除','所称','被','对于未','经由','规定由','依照前','经批准可','施行前已','前款是','确认','违法所得，')):return
    if re.search('，(?:并|及|连同|不服|仍不|当事人可以|拒不|逾期|依法通过)|应予|方能|免除|^(?:授权|负责|允许|禁止|决定|提请|要求|鼓励|规定|督促)',left):return
    if re.search(r'^(?:于|此|其自|原来|以上|下列|此项|[，、]|一人以上的|其他法律)|(?:的|后|前|时|组成|构成|之一|，|、|情形|条件|内|劳动者|情况下|人员|所需|负责人|期限|规定的范围|其中|以上|以下|除外|为止|等)$|的，|后，|时，|前，|，(?:另|其他|除|若|未|县|经|如|逾期|仍|本|并由|拒|情节|对|构成|依法追究|其|发生|以上|属于)|必须|组成的|改为|取得的|经.*批准方',tail):return
    start=tail.split('，',1)[0]
    who=ASSIGNED_TO.search(start)
    if not who or who.start()>69 or not ASSIGNED_ACTION.search(start[who.end():]):return
    return ALLOCATION_KIND,'assignment',left,'由'+tail

def allocation_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；。]',x):
        if '由' not in q or x.count(q)!=1:continue
        r=allocation_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

# 前置事实与后续事项。只核对该分支何时进入处理、明示的例外和另有许可的前提。
STEP_TYPES={'的':'事实前提','时':'同时办理','后':'事后办理','前':'事前办理','期间':'期间办理'}
STEP_KINDS={'前件和对应事项之'+s for s in STEP_TYPES.values()}
KINDS.update(STEP_KINDS)
STEP_INTRO='''import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

'''
STEP_BLOCK=re.compile('剧毒|技术措施|危化|警务|安保|制毒|药品|杀虫|捕杀|射击|技术防范|警力|危害国家|警械|紧急处置|现场处置|危害物|安检|泄密|抢险|打击|攻击|应急救援|设备操作|试剂|种子|血液|急救|逃生|爆|防护|抢救|防治方法|操作规程|技术规程|治疗|处方|标本|诊断|医疗技术|安防|安全设施|活体|病毒|检疫|有害生物|药剂|免疫|生物安全|生物制|疾病防|采供血|临床|应急处置|医疗机构.*手术|样本|养殖技术|实验|预防接种|故意破坏|侦查|监控|攻击|避险|灭火|为害|消防设备|消防设施|危险物品|易燃|配备.*装备')
STEP_ACTION=re.compile('应当|不得|可以|有权|负责|须|准予|具有|应由|安排|决定|上缴|给[予付]|设立|提出|批准|通过|允许|保障|享有|予以|办理|视为|列[入出]|提交|提请|减免|免[收除征]|作出|支付|依法|归.*所有|作为|纳入|服从|接受|通知|报告|标准|实行|分配|收回|登记|收取|承担|确定|交[付由]|维持|实施|按照|组织|举行|报送|审[议理核查批定]|参照|适用|依照|取得|收缴|负担|撤[销回]|任[职免]|审计|公告|公布|提供|告知|送达|给予|采取|负责|处理|保护|执行|责令|处以|罚款|没收|处[警罚]|赔偿|补偿|提出|终止|报告|受理|记录|备案|执行|享受|暂停|出具|签[署发订]|成立|无效|生效|解除|不予|不再|注销|吊销|征收|退还|调[查解整]|收[入到]|征求|限定|转交|追究|申报|进行|遵守|签订|听取|研究|监督|检查|指定|延长|聘任|选举|当选|废止|办理|结算|印发|协商|协调|落实|核定|撤职|表决|认定|移送|提出|允许|交纳|确定|计[入算]|发[布给放]|改正|告知|补正|出席|列席|提名|发布|推[荐选]|报告|合法|有效|办理|由.+(?:政府|机关|人|单位|部门|委员会|会议)|赔付|批评|准许|保存|复查|执行|命令|咨询|安排|补贴|领取|作废|退回|核查|查处|追缴|否决')
def step_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced
    if not review_segment(q) or PROCEDURAL_AVOID.search(q) or STEP_BLOCK.search(q):return
    if re.search(r'是指|所称|属于下列|前提是|以.*为前提|明确规定|视同.*的，|原则上|[，,](?:否则|如若|如果|但|否则|不服|或者由|若|特殊情况|另有|根据需要由)|[，,](?:在|按|根据|依照|对于|经|涉及|自|可以)[^，,]{0,52}(?:的|时|后|前)[，,].*(?:另|其余|其他情况)|方可|才可|才准|才能|以便|除外|不在此限|除.*外|仅指|又称|简称|例外|另有规定|但书|需经.*方|以下情形除外|无需|不必|定义|不属.*范围|条所指|依照.*认定为|依法应当.*的，.*不',q):return
    tags=list(re.finditer(r'(期间|的|时|前|后)[，,]',q))
    if not tags:return
    tag=tags[-1]
    left,mark,right=q[:tag.start()],tag[1],q[tag.end():-1]
    if not 3<=len(left)<=200 or not 3<=len(right)<=210 or not balanced(left) or not balanced(right):return
    if not STEP_ACTION.search(right):return
    if re.search(r'^(?:虽然|但是|除|但|本条所称|其中包括|本款所列|即使|是指|[，、，]|[0-9]+\.)|(?:[、和及与或每各的，,]|依照|按照|根据|及其|基本|当事人依法|享有|明显|自愿|予以|符合以下)$|[，,](?:处以|并处|责令|依法追究|决定给予|给予行政|处.*罚款|不服|处.*警告|没收|吊销|情节严重的，|经责令|拒不|逾期未|仍不|处罚后|可以处|已被处罚)|(?:知道|或者应当知道).*权利被|要求.*决定是否|无论是否',left):return
    if mark=='时' and left.endswith(('及','平','临','同','有','随','准','当','按','即','适','届','小','限','暂','到','及其','计','准','实')):return
    if mark in ('前','后') and left.endswith(('以','以外','的最','目','之','现','以往','最','方','过','前','落','随','先','今','战','优','以往','以外','届满以','午','达','然','起','曾')):return
    if mark=='的' and re.search('包括|[、或和及]$|所称|是指|定义|[，,](?:按照|依照).*办理过|职权是|包含|本款所列|具体内容|主要有|本条规定的范围|有关问题是|^(?:为了|作为|仅指|按照规定作出|本条例的适用)|有下列[^，,]*的，[^，,]*$|为目的$',left):return
    if re.search(r'^(?:[、及和或与了的]|以及|下列|但|属于本条|是指|等|有下列|而未|无论|必要时|其中|如|若|否则|连同|以上|以下|也就是说|即使)|[，,](?:除|若|否则|即|但|不服|尚未|拒不|情节|并处以.*的|涉及|构成犯罪|造成损失|涉嫌|未按|逾期|仍不|依法追究|如|当事人可以|另行|另有|按照前款|对方|属于|其中|超过.*的)|(?:[、或和与的及，,]|内的|情形|之后|之前|以前|之一|期间|包括|规定的范围|情形之一|的案件|前提下|适用范围|的条件|时间内|实施后|决定后|规定的事项|情况下|以外)$',right):return
    return '前件和对应事项之'+STEP_TYPES[mark],left,mark,right

def step_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if not re.search(r'(?:期间|的|前|后|时)[，,]',q) or x.count(q)!=1:continue
        z=step_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]

def step_render(tag,kind,quote):
    label,left,mark,right=step_parse(quote)
    assert label==kind
    anchor={'的':0,'前':1,'时':2,'期间':2,'后':3}[mark]
    stage='true' if anchor==0 else f'(stage == {anchor})'
    claim='' if not anchor else f' ∧ stage = {anchor}'
    var='_stage' if not anchor else 'stage'
    bad=0 if anchor else 1
    return f'''-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_{tag} (scope : Bool) (confirmed : String → Bool) (excepted : Bool) ({var} : Nat) : Option String :=
  if scope && confirmed "{left}{mark}" && !excepted && {stage} then some "{right}" else none
theorem rule_{tag} (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_{tag} s c e stage).isSome = true ↔
    s = true ∧ c "{left}{mark}" = true ∧ e = false{claim} := by
  simp [check_{tag}, and_assoc, apply_ite Option.isSome]
example : check_{tag} true (fun _ => true) false {anchor} = some "{right}" := rfl
example : check_{tag} true (fun _ => false) false {anchor} = none := rfl
example : check_{tag} true (fun _ => true) true {anchor} = none := rfl
example : check_{tag} {str(bool(anchor)).lower()} (fun _ => true) false {bad} = none := rfl'''

PREREQ_KINDS={'明示必要前提与行为顺序','未经许可的禁止事项','但书及除外情形与一般规则'}
KINDS.update(PREREQ_KINDS)
PREREQ_INTRO='''import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

'''
def prereq_parse(q):
    from scoped_acts import claim_safe,balanced
    if not claim_safe(q) or re.search('是否|尚未|有下列|所称|应否|下列|不同意|本条例所指|另有约定除外的|不再|不予|不必|无须|从其规定|不符合|如有|违反.*规定|未按|除非|不在此限|之一的|另行规定的除外|未履行|拒不|依法追究|任何.*或.*另|没收|未能|之一，|处罚|处以|罚款|除.*外.*除.*外',q):return
    if q.endswith(('除外。','除外；','除外;')):
        m=re.fullmatch(r'(.{5,210})，但(?:是)?，?([^，]{2,128})除外[。；;]',q)
        if not m:return
        ordinary,ex=m.groups()
        if not re.search('不得|禁止|不受|严禁|不能|免予|不适用|不得|不属于|不溯及|不计算|不再|不超过|应当|必须|应由|不设|不包括|方可|一律|不高于|不低于|不承担|由.*承担|可以|不得超过|不予|不准|限制|免费|不计入',ordinary):return
        if re.search('^但|但是|除.*外|另有|，由|，未|，但|另行决定|经.*同意.*的.*的，|有下列|，或者|；',ordinary) or re.search('^除|除.*外|以下|但|上述|前款|不属|另有.*另有',ex):return
        if not balanced(ordinary) or not balanced(ex):return
        return '但书及除外情形与一般规则','outside',ex,ordinary
    if '但' in q or '除' in q or '另有' in q or '不经' in q:return
    if '未经' in q and '不得' in q:
        m=re.fullmatch(r'([^；;。]{0,88}?)未经([^，；;。]{2,110}(?:许可|批准|同意|审核|审查|授权|核准|登记|认可|评估|签字|核实|审定|确认|备案|验收|认证|书面同意|检验合格))，?([^，；;。]{0,42})不得([^。；;]{2,157})[。；;]',q)
        if not m:return
        before,proof,subject,act=m.groups()
        if q.count('不得')!=1 or re.search('或者经|或者未|以及未|未取得|未履行|经.*后|，.*(可以|严禁|不得|方可|应当|必须|由|但|另|未|需要|涉及|法律)|[，、的和或与前后时]$|，若|，如|行为的|下列|未经|方可|办理.*手续的|尚未|不能|应当|许可的|，经',act) or re.search('未经|应当|可以|不得|同意或未经|不能|，但|违反|未|不需|不经|方可|经.*的，|没有',before+proof+subject):return
        if not all(balanced(w) for w in (before,proof,subject,act)):return
        return '未经许可的禁止事项','permission',proof,before+'未经'+proof+('，' if '未经'+proof+'，' in q else '')+subject+'不得'+act
    if q.count('方可')+q.count('才能')+q.count('始得')+q.count('方能')!=1:return
    m=re.fullmatch(r'(.{4,205}?)(?:，?)(方可|才能|始得|方能)([^。；;]{2,158})[。；;]',q)
    if not m:return
    left,op,act=m.groups()
    if not all(balanced(w) for w in (left,act)):return
    if re.search('未经|否则|^(?:下列|需要报|违反|但|为|对于未|若)|未按|未取得|应否|不得|不经|或者由|不应|不符合|视为|以外|不再|无须|无需|没有|拒绝|有权|不予|需要.*的，.*可以|不具备|应当.*不得',left):return
    if not re.search('经|取得|获得|完成|登记|批准|同意|审查|确认|认定|核实|公示|审议|表决|履行|培训|合格|备案|通过|符合|具备|申请|签订|授予|期满|决定|评估|考核|办理|满足|选举|报请|达到|出具|颁发|报送|出示|许可|验收|缴纳',left):return
    if re.search('^(?:[与、和或及的]|或者|属于|在.*时，)|[和或与，、的及前后时]$|之一|不得|应当|必须|否则|，由|，若|，如|，并|，经|，依|，不|，在|，对|，可以|，未|，其|，报|，具体|，属|，须|，需要|，可|经批准后|除外|，当事人|，法律|，未按|，.*才能|条件下|之日起',act):return
    return '明示必要前提与行为顺序','required',left,act
def prereq_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if not re.search('除外|方可|才能|始得|方能|未经',q) or x.count(q)!=1:continue
        z=prereq_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]
def prereq_render(tag,kind,quote):
    label,mode,key,topic=prereq_parse(quote)
    assert label==kind and key in quote and topic in quote
    value='yes' if mode=='required' else 'no'
    wrong='no' if value=='yes' else 'yes'
    return f'''def check_{tag} (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "{topic}" && (condition "{key}" == .{value})
theorem rule_{tag} (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_{tag} s f linked = true ↔ linked = true ∧ s "{topic}" = true ∧ f "{key}" = .{value} := by
  simp [check_{tag}, and_assoc]
example : check_{tag} (fun _ => true) (fun _ => .{value}) true = true := rfl
example : check_{tag} (fun _ => true) (fun _ => .{wrong}) true = false := rfl
example : check_{tag} (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_{tag} (fun _ => true) (fun _ => .{value}) false = false := rfl'''

INTRO='''import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

'''
def render_clause(tag,kind,quote):
    if kind in PREREQ_KINDS:return prereq_render(tag,kind,quote)
    if kind in STEP_KINDS:return step_render(tag,kind,quote)
    typ,mode,left,right=allocation_parse(quote) if kind in ALLOCATION_KINDS else procedural_parse(quote) if kind in PROCEDURAL_KINDS else frame_route_parse(quote) if kind in FRAME_ROUTE_KINDS else case_parse(quote) if kind in CASE_KINDS else parse(quote)
    assert typ==kind and quote==left+('' if kind in ALLOCATION_KINDS else '，')+right+quote[-1] and quote[-1] in '。；'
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
