"""核对肯定要求的支持与反向记录。前件、例外以及记录的对应关系另核。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from twin_clauses import BLOCK,MODAL
LABEL={'event':'办理场合与履行记录','condition':'前件与履行记录','subject':'主语或事项与履行记录'}
KINDS=set(LABEL.values())
EXCL=re.compile(r'；|：|应否|不得|是否|以下|本规定所|本条例中|非经|不履行|按规定应当|法律责任|责任追究|法律另|视为|拒不|拒绝|例外|应当的|原则上|有下列|造成|未能|没有|能够|可不|不必|实施细则另|享有|承担.*责任|为由|依法应当|仍未|履行其应当|不排除|应当予以认定|应当是|应当为准|之日起|期满|日内|个月内|小时内|时限|期限|应当不|禁止|或应|方可|为应当|须经.*方|也应|还应|本应|本款|应当依照前|违反|所列|之规定|应当遵守的|可由|确需|答复是否|决定是否|或者按照|如需|并应|应当根据本条|以及其他应当|征得.*同意后|应当.*情形|或者必须|既应|有权|建议|否则|相反|如有|应当符合下|不得不|违约|应当依前|不适用|依法必须|规定应当|规定必须|需要.*必须|必要时|依法采取强制|不应|不能|款规定|不予|援引|未取得|未及时|未按照|未获|未达到|未.*应当|不.*必须|不再|免于|应当承担|属于.*应当|前条|应当知道|应当知悉|不按|应当.*而未|应当.*未|行为之一|重新.*除|违反.*规定|或是|下款|应当具有下|出现下|不影响|未建|处罚|责令|警示|保安|公安|执法设备|消防|辅警|警务|治安|受伤|着火|易燃|人身安全|枪|医学|安全检查|生物|养殖|武器|武装|鉴定技术|安全防护|战时|打击|军|袭击|监视|侦查|安检|防盗|传染|防御|技术防范|安全设施|导弹|突发事件|应急|监控|侦测|爆|火警|捕捞|火灾|安全生产|交通事故|信息安全|刑事|危害国家安全')
def parse(q):
    if not 8<=len(q)<=244 or not q.endswith('。') or q.count('。')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,EXCL)):return
    ops=MODAL.findall(q)
    if len(ops)!=1 or ops[0] not in ('应当','必须'):return
    op=ops[0]
    pre,body=q[:-1].split(op)
    if not 2<=len(pre)<=106 or not 3<=len(body)<=166:return
    if pre.startswith(('除','但','未','上述','前述','凡未','均','不','由','及','是否','非','其他','另','或','另有','并','还','也','无','其余','其中','不论','依前','有权','即','同时','如果','和','若','以及','任何违反','如','这些','其所','受理后，','以及','一是','二是','在此','所谓','（','需要有','已','对其','具体','所称')):return
    if pre.endswith(('应','不','有','并','与','是','规定','的规定','也','中有','和','及','或','及其','且','又','即','需','、','等','要','认为','包括','如','其他','对','予以','已经','可以','能','中','依法','其中','因','人员未','安排','关于','已','尚','知道','所有','下列','其他的','明确','由','也','或者','除','若','接受','要求','符合','无','也应','不履行','确认','不再','仍','，并','并且','进行','于','按','按照','或者，','以及，','、，','和，')):return
    if body.startswith(('不','未','无','或者','另','及','于','由此','并','在下列','的','以上','如下','以外','依法承担','且','知道','知晓','知悉','有下','予以认定','是','，','、','除','其','否则','负责的','负法律','视为','追究','可以','仅','不得','也','承担相应','认定为','享有的','知道的','免','全部或者','属于','依法负','依法由')):return
    if body.endswith(('除外','的','后','前','时','期间','以内','或者','和','从其规定','要求的','条件的','法定职责的','，','并','、','相同的','情形','行为的','年内','工作日内','对待的','规定除外','完成后','以上的','等','依法','其他','时限内','前提下','均','，等','，且','义务的')):return
    if pre.count('，')>3 or body.count('，')>6 or any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') for t in (pre,body)):return
    if re.search('，或|，与|，则|，可|，另|，本|，其|，同级|，市|，县|，省|，由|，经|，依法由|，依照本|，经由|，主管|，有关部门|，必要|，向其|，对其|，并由|，报经|，各|，并在.*后|时，|后，|前，|的，|，如|，在.*时|，对.*的|，若|期限届满|，同时由|，确需|，未经|方能|应予|之日|除.*外',body):return
    if re.search('（[一二三四五六七八九十百]+）|.*除.*外|属.*的范围|称为|有义务|［|］|义务是|有.*之一|法律规定的|列明|规定需要|之.*，其|依法应|都应|，依照法律|，依照法规|，而|，或|，则',pre):return
    if pre.count('的，')>1 or pre.count('时，')>1:return
    if '时，' in pre or '期间，' in pre or pre.endswith(('时','期间')):mode='event'
    elif '的，' in pre:mode='condition'
    else:mode='subject'
    return LABEL[mode],mode,pre,op,body

def select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    if re.search('但书|除外|另有规定|不适用|免除|前款规定的除|但有|但因|但不|但经|但在|但是|例外',x):return
    for s in x[:-1].split('。'):
        if '应当' not in s and '必须' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
# 仅处理可独立复查的民事、行政和公共事务分句，技术性细节另由人工甄别。
REVIEW_ONLY=re.compile(
    r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff\[\]{}]|\.mark|PAGE|http|�|[：:;。；]|[（(][一二三四五六七八九十0-9]+[)）]|'
    r'武器|刀具|枪|弹药|火药|爆炸|爆破|武装|弩|射击|持刀|武力|军|战时|军用|防空|民兵|战备|警用|装备使用|狩猎|猎捕|猎具|警械|杀伤|暴力|袭击|制暴|烟花|治安防范|保卫|警戒|反恐|安检|防护|安防|安全防范|安全检查|防盗|预警系统|报警|监视|监控|消防设施|涉密|侦查|凭证|密码|侵入|破解|漏洞|网络安全|窃取|技术防范|检测系统|危化品|危险化学品|事故处置|危险物品|'
    r'疫情|疫（菌）|药品生产|防疫|防控操作|采供血|动物诊疗|免疫接种|制备|医疗救治|繁育|养殖场|培育技术|处置流程|工艺流程|疫苗|无害化处理|人工增殖|生物实验|处方|微生物|病原|生物制品|基因|病毒|采血|试验室|细胞|毒株|菌种|防疫|检疫|感染|疫情|检验方法|麻醉|有害生物|饲养实验|育种|病虫|传染|细菌|血液|血浆|血站|医疗操作|动物诊疗|病害|繁殖|临床|制剂|样本|实验|技术规范|动物疫|标本|毒品|制毒|繁育|消杀|消毒|免疫|采样|生物技术|采集血|医疗技术|养殖技术|试剂|兽医|种质|药剂|采集样|防治技术|遗传|防控技术|动植物检|生产工艺')
def review_segment(q):
    from scoped_acts import balanced
    from consequence_checks import SKIP,FILTER,EXTRA
    return (q[-1] in '。；;' and 8<=len(q)<=342 and balanced(q)
            and not any(p.search(q[:-1]) for p in (SKIP,FILTER,EXTRA,REVIEW_ONLY)))

FRAME_LABEL={m:'明确要求的'+v for m,v in LABEL.items()}
FRAME_KINDS=set(FRAME_LABEL.values())
KINDS.update(FRAME_KINDS)
FRAME_TOKEN=re.compile(r'应当|必须')
def frame_parse(q):
    from scoped_acts import balanced
    if not review_segment(q) or len(FRAME_TOKEN.findall(q))!=1:return
    if re.search('允许必须|必须且|必须的|必须具备的|仍需|如必须|认为必须|如应当|可以预见|必须经.*批准的|不属于|符合.*必须的|不需要|未经批准|必须经过.*方|认为.*应当|有权|可以|不得|禁止|严禁|例外|但|所称|是指|视为|另有|不适用|除外|不受.*限制|免予|不予|不应当|未经|无需|未按|违反|违法|责任追究|不履行|未履行|减轻|刑事|免于|不需要|不必|拒绝|不按|不遵守|是否|下列|前款|前条|前项|前述|上述|本条第|本款|本项|裁定|情形之一|免除|才能|方可|所谓|以下简称|除.*外|批准的除外|应当.*的情形|认为应当|须由|未依法|未依照|未依|拒不|应当知道|应当具有的|应当履行的|所列|否则|不符合|，则|违者|以后可以|的除外|法律责任|责令|罚款|处罚',q):return
    m=FRAME_TOKEN.search(q)
    pre,op,body=q[:m.start()],m[0],q[m.end():-1]
    if not 2<=len(pre)<=210 or not 3<=len(body)<=226 or not balanced(pre) or not balanced(body):return
    if re.search(r'^(?:除|但|上述|未|对未|并|既|另|仅|同样|或|即使|仍|其中|其他.*规定的，|已按|是|也|同时，|另有|不按|非经|因不|不依|凡未|以免|没有|前|如未)|'
                 r'(?:不|认定|认为|同意|说明|确定|属于|要求|决定|表示|规定|应|未|已|的|提供|按照|根据|以|通过|当|即|被|所|依|在|或者|内容|依据|有|向|对|规定的|由|据|为|处理|各|从|依法|及|与|和|于|指|是|规定为|知道|包括|无须|非|是否|，并|确认|其|因|建议|准予|提出|督促|需要|解释|委托|交由|依照|明知|系|及其|只|且|或|若|有关|个|经|办理|告知|明确|妨碍|担任|拒不|称|，或|，又)$|'
                 r'强令|应否|条件之一|明知|要求.*机关|自愿|是指|表示.*意愿|解释为|，其内容|决定是否|纳入.*范围的|有下列|作出.*决定的|经审查认为|为防止|申请人认为|拟订.*草案时.*认为|依法必须|所载|法律规定|经核实认为|相当于|不作为|规定必须',pre):return
    if re.search(r'^(?:的|，|、|和|或|以及|由其决定|予以免除|同时符合|其中|性|不得|另|下列|以下|是指|由下|具备的|提交的|依前|在前|予以认定为|履行的|需要|予以.*的，)|'
                 r'(?:的|，|和|及|或者|与|等|或|、|为|日期之前|情形下|之内|范围内|时|情况时|前|后|期间|以后|之前|情形|的期限|的事项|的情形|的行为|的内容|的标准|的要求|的条件|的职责|各项规定的|的范围|的项目|的材料)$|'
                 r'的，|时，|后，|前，|，(?:由|否则|应|但|未|或者|如|其余|还需|另|有权|视为|所需|也可|报经|则|对拒|市人民|省人民|县级|具体|前款|不得|可|同级|任何|本|以上|除|其他|该|相关部门|当事人|申请人|若|其所|其有|对于|并由|其主|不再|其他|有下|有关部门)|履行.*义务的|不免除|不再|适用本|的责任由|的单位和个人|的人员|的除外',body):return
    if pre.count('的，')>1 or pre.count('时，')>1:return
    if '的，' in pre:mode='condition'
    elif re.search('时，|之前，|以后，|后，|前，|期间，|期限内，|过程中，|时$|期间$',pre):mode='event'
    else:mode='subject'
    return FRAME_LABEL[mode],mode,pre,op,body

def frame_select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',x):
        if not FRAME_TOKEN.search(q) or x.count(q)!=1:continue
        r=frame_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

# 单字“应”“须”只认明确的谓语。按整句取主体和场合，保持包括方式在内的全部原词。
SHORT_LABEL={m:'单字义务词与'+v for m,v in LABEL.items()}
SHORT_KINDS=set(SHORT_LABEL.values())
KINDS.update(SHORT_KINDS)
SHORT_MARK=re.compile(r'(?<![供响反适相对接呼感答顺效照策支迎报关配理允需必无不毋尽])(?:应(?![急用届聘邀诉征试付对变景答当允约该声运采者])|须(?!知|要))')
SHORT_ACT=re.compile('依法|经|按|依|依照|由|遵守|遵循|接受|提[供交出请高]|报告|设|遵照|及时|在|于|向|为|对|于|与|以|从|到|办理|报|将|予以|采取|符合|征得|做好|建立|负|加强|参加|保证|保障|实行|协助|配合|明确|定期|组织|履行|进行|具[备有]|公开|给予|发[布给]|公布|告知|缴纳|交纳|承担|纳入|制[订定]|依据|根据|采[用取]|出[具示]|持[有证]|签[订署]|落[实户]|列[入为]|安排|保护|充分|通过|积极|尽[快力]|确保|纳[入税]|同[时步]|保[持管留]|编制|事先|先行|先经|立即|自[行收接]|尊重|听取|注明|说明|确定|结合|本着|坚持|改正|赔偿|补偿|如实|尽到|避[免让]|加[以大]|委托|送[交达]|经[过由]|审查|严格|主动|提[前请]|登记|直接|宣传|落实|通知|包括|上报|履行|准[时备]|载[明入]|附[有具]|把|同意|合理|写明|达到|调查|优先|考虑|保[密证]|参照|执行|参加|列席|妥善|尊重|开展|分别|尽量|规定|共同|视|同时|根据|准予|推[进行]|及时|清理|负担|公告|设立|标[明示]|按照')
def short_parse(q):
    from scoped_acts import balanced
    if not review_segment(q) or len(SHORT_MARK.findall(q))!=1:return
    m=SHORT_MARK.search(q)
    pre,op,body=q[:m.start()],m[0],q[m.end():-1]
    if not 2<=len(pre)<=160 or not 3<=len(body)<=176 or not balanced(pre) or not balanced(body):return
    if not SHORT_ACT.match(body):return
    if re.search(r'应当|必须|有权|可以|不得|禁止|严禁|无须|是否|所称|是指|知悉|下列|另有|拒不|不应|不须|未按|免于|免予|除外|例外|违反|责令|罚款|处罚|予以认定|不承担|才可|才能|方可|未履行|未依|追究|不履行|应缴|应交|应付|未能|属于|但|审批的|不符合|规定应|认为应|未经|如果|标本|培育|接种|火灾|试验|安保|警务|警戒|防范设施|技术操作|病虫|设备操作|应急处置|治安防范|作业规程|临床|生物防治|危险品|安全设备|预警',q):return
    if re.search(r'^(?:其他|明知|除|未|所谓|涉及|判断|是|属于|凡未|所谓)|(?:[是的和且未或不按能其及并与为所指知有应、]|规定|告知|约定|知道|明确|要求|判断|决定|可预见|否则|认定|属于|认同|负责|审查|审定|办理|必须|需要|享有|尤其|同意|知道|关于|是否|已|必须|符合|所谓|提出|包括|认为)$',pre):return
    if re.search(r'的，|，(?:其|但|由|区|市|省|县|未|本|视为|否则|并由|乡|政府|他人|可以|还应|各|当事人|如|若|有关|应当|对方|不再|经|均|任何|同时由)|(?:后|才|前|时|的|中|如下|期间|之一|包括|以上的|之内|时限内|条件下|批准后|为准的|例外|的事项|的范围|的内容|的责任)$',body):return
    mode='condition' if '的，' in pre else 'event' if re.search('时，|后，|前，|期间|过程中|之日|时$',pre) else 'subject'
    return SHORT_LABEL[mode],mode,pre,op,body

def short_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',x):
        if not SHORT_MARK.search(q) or x.count(q)!=1:continue
        r=short_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,pre,op,body=short_parse(quote) if kind in SHORT_KINDS else frame_parse(quote) if kind in FRAME_KINDS else parse(quote)
    assert pre+op+body+quote[-1]==quote
    assert kind==typ
    a,b=('frameAbsent','pending') if mode=='event' else ('supports','supports')
    c,d=('frameAbsent','pending') if mode=='condition' else ('supports','supports')
    option='set_option maxRecDepth 4096 in\n' if len(body)>=105 else ''
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}", .{mode}, "{op}{body}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .supports ↔ e.scope check_{tag}.lead = .yes ∧
      e.subject check_{tag}.lead = .yes ∧ frameMatches check_{tag} e = .yes ∧ e.excepted = .no ∧
      found check_{tag} e true = true ∧ found check_{tag} e false = false :=
  support_iff check_{tag} e
{option}example : tests check_{tag} =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .{a}, .{b}, .{c}, .{d}] := by rfl'''
