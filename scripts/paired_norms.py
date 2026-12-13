"""同一句中的两处明示规范。按分句核对各自的前提与行为。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
OPS={'必须':'duty','应当':'duty','可以':'option','不得':'ban','有权':'right'}
TYPES={'duty':'义务','ban':'禁止','option':'可选行为','right':'权利'}
ANS={'duty':('performed','absent'),'ban':('breach','notSeen'),'option':('chosen','unused'),'right':('exercised','notExercised')}
def label(x,y):
    return '同句分段核对'+TYPES[x]+'与'+TYPES[y]
KINDS={label(x,y) for x in TYPES for y in TYPES}
TOKEN=re.compile('应当|必须|可以|不得|(?<!所)有权(?!人|单位|机关|证|部门|的|属|利人|利义务|机构|组织|转移|登记|和使用权)')
DROP=re.compile('下列|前款|前项|除外|除非|但|不适用|不应当|另有|或者可以|不得不|不可以|禁止|严禁|未按照|视为|另行规定|不需要|不必|有权利|有权力|不得以|不再|无需|不得超过|不得少于|不得低于|不得高于|不得超出|应当由下|所称|有权属|申诉权|未履行|无需|免于|免除|二者|其中之一|违反|军用|辅警|无线电|机场|导航|战备|种子|应急|生物|畜禽|病害|免予|不具备|反恐|治安|暴力|安检|军事|保密|药物|警|国防|军分区|武装|枪|防空|动物|作战|涉密|疫|细菌|安全防范|消防|伤害|监控|救护|特殊装置|欺诈|攻击|行政强制|危险|刑事|事故|安全检查|侦查|应当承担|[：:;]')
def parse(q):
    if not 13<=len(q)<=230 or not q.endswith('。') or q.count('。')!=1:return
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE,DROP)):return
    marks=list(TOKEN.finditer(q))
    if len(marks)!=2:return
    m,n=marks
    sep=q.rfind('；',m.end(),n.start())
    if sep<0:sep=q.rfind('，',m.end(),n.start())
    if sep<0 or q.count('；')>int(q[sep]=='；'):return
    left,op,x=q[:m.start()],m[0],q[m.end():sep]
    right,op2,y=q[sep+1:n.start()],n[0],q[n.end():-1]
    if not 2<=len(left)<=86 or len(right)>72 or min(len(x),len(y))<2 or max(len(x),len(y))>139:return
    if left==right and x==y:return
    if re.search('除.{1,64}外|规定(?:应当|可以|必须)|国家秘密|我国法律|提请.*审查.*规定应当|依法必须|需要依法|明确授权|不(?:得|能)重复|所有权|收费权|有权批准的|是指|认为(?:可以|应当)|程序性事项|属于.{0,32}(?:应当|可以)由',q):return
    if any(z in ('依法','根据','对','由','按照','属于','有','对于','按','在','向','所','依照','认为','但是','且有','无') or z.endswith(('规定','对应','按照','属于','依法','享','其对','要求','认定','的对','各级人民政府对','委员会对','对','需要','原则上不','属于由政府','由政府','法规','根据','进行','以','确有','为','表明','宣布','如果','解释','国家有关','依法依规','下列','属于','办法','内容','应该','按规定','或者','除','除依法','规定的事项')) for z in (left,right)):return
    if any(re.search('，(?!并|及时|同时|共同|逐步|加强|依法|定期|建立|保障|保护|协调|落实|实行|提高|采取|鼓励|完善|推进|规范|促进|维护|做好|开展|保障|指导|合理|明确|严格|坚持|充分|公开|监督|加强|妥善|确保|积极|不得|向|为|防止|切实|提供|配合|及时|督促|履行)',z) for z in (x,y)):return
    if any(z.endswith(('的事项','的情形','的范围','的船舶','的建设工程','的程序','的货物','的活动','的车辆','的主体','的行为','的档案资料外','的其他事项','的其他组织','之日起','的日期','方可','以便','应由','情形之一','的规范性文件')) for z in (x,y)):return
    if any(opi=='有权' and '权' in action[:2] for opi,action in [(op,x),(op2,y)]):return
    for subject,act in ((left,x),(right,y)):
        if subject.endswith(('或','和','是否','不','非','应','可','、','除','由','为','认为','表示','内容','之','享','决定','仍然不','暂不','未','确有','还有','当事人有','可以','除非','的，或者','被','如果','兼有','系','，即')):return
        if subject.startswith(('但是','或','违反','以外','除','前述','若有','依照前','此外','其中之一','前款','如不','没有','未经','未履行','未按','而非','只有','即使','但','不','既不','无需')):return
        if act.startswith(('，','；','、','或者','由下列','予以免除','不受','不必','无须','是指','不再','的，','不予','不用','禁止','以及','须','而','独立于','除','据此不','由其决定','同时符合下列')):return
        if act.endswith(('的','前','后','时','中','，','及','或','和','以及','或者','情况的','之日起','之日','与','之前','之后','除外','、','下','以外','之内','以便','期间','而','有','且','并','的情形','上述情况','的事项')):return
        if re.search('，(?:经|如果|如有|有下|应|须|由|确需|要求|属于|出现|需要|按照|在|具体|未|按照|对|其|依照|若|则|因|当|从|由|并经|除|已经|受理|市|县|本|其他|有关|发现|并在|再由|确有|达到|符合|，不)|的，|后，|时，|；',act):return
        if any(s.count(a)!=s.count(b) for s in (subject,act) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if re.search('，',x) and not right and q[sep]=='，' and not re.search('，并|，同时|，及时|，依法',x):return
    if any(opi=='有权' and (s.endswith(('享','拥','具','持','全','属','财产','享受')) or a.startswith(('利','属','人','的','部门','机关','单位','机构','一方','组织','要求的'))) for s,opi,a in [(left,op,x),(right,op2,y)]):return
    if any(act.startswith(('不','违反')) for act in (x,y)) and '不得' in (op,op2):return
    a,b=OPS[op],OPS[op2]
    return label(a,b),a,b,left,op,x,q[sep],right,op2,y
def select(text):
    if len(TOKEN.findall(text))<2:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not x.endswith('。') or len(x)>1050 or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    if re.search('除外|不适用|不受.*限制|但书|不在此限|不包括|另有规定|另有约定|免予',x):return
    for s in x[:-1].split('。'):
        if len(TOKEN.findall(s))!=2:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[3:]))]
# 分别核对并列句中的两项行为，所有共同前提和省略主体均按原条补足。
DUAL_KINDS={'并列分句核对'+TYPES[a]+'与'+TYPES[b] for a in TYPES for b in TYPES}
KINDS.update(DUAL_KINDS)
def dual_parse(q):
    from scoped_acts import unit_parse,plain_clause,UNIT_BLOCK,WORD
    if not 13<=len(q)<=265 or q[-1] not in '。；' or not plain_clause(q):return
    if UNIT_BLOCK.search(q) or re.search('但|除外|方可|才可|所有权|是否|不可以|有权利|，或者|，或|，直至|之一|否则|是指|所称|视为|应当承担|列入.*目录的|免除|不适用|转为|不予|应当予以.*的，|禁止性|不应当|不必|未按|拒绝|违反|标本|遗体|尸体|消毒|处置流程|传染|高危|安防|防暴|枪|弹药|危险品|武器|防控|灾害处置|军|法定情形|下列|[：:;；。]',q[:-1]):return
    marks=list(WORD.finditer(q))
    if len(marks)!=2 or any(x[0] not in OPS for x in marks):return
    m,n=marks
    sep=q.rfind('，',m.end(),n.start())
    if sep<0:return
    l,r=q[:sep],q[sep+1:]
    if not unit_parse(l+'。') or not unit_parse(r):return
    left,op,x=l[:m.start()],m[0],l[m.end():]
    right,op2,y=q[sep+1:n.start()],n[0],q[n.end():-1]
    if not left or left==right and x==y:return
    if any(zz.endswith(('用于','依法','之前','之后','产生','认为','中的','注明','声称','明确','要求','认定','表明','关于','决定','遵守','包括','经','属于','规定','下','体现','按照','受到','符合','与','等','内的')) for zz in (left,right)):return
    if right.startswith(('并','同时','以及','且','还','与','和','有关的','不得','才','或','可以','又','也','以','将','由','在','对')):return
    if right and not re.search(r'(?:局|处|部|厅|政府|部门|单位|组织|人|机构|主体|代表|委员会|成员|大会|企业|机关|会议|中心|公司|学校|居民|业主|用户|管理者|有关各方|经营者|代表团|主席团|街道办事处|组织者|村民|个人|公民|劳动者|群众|经营户|承办方|双方|一方|行使者|社区|公众|社会团体)$',right):return
    if any(re.search('^(?:在|向|对|针对|按照|根据|依照|自|从|以|经|由|除|因|于)[^，]{1,40}(?:内|外|中|后|前|时|上|下|规定|要求|同意|批准|情况|方式|手续)$|，(?:按照|在|由|向|自|从|经|依照|根据|以|如|若|受|因|对|并非|造成|承办|且|接受|提出|有关|不再|其他|其|未|该|属|为|非|将)|(?:内|外|的|等|如|起|以前|以后|期间|和|及|或者|时限|按照规定|，|与|、|依法|有关规定|要求的|符合条件|义务的|规定的|有权)$',act) for act in (x,y)):return
    a,b=OPS[op],OPS[op2]
    return '并列分句核对'+TYPES[a]+'与'+TYPES[b],a,b,left,op,x,'，',right,op2,y

def dual_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；。]',body):
        if len(TOKEN.findall(q))!=2 or body.count(q)!=1:continue
        r=dual_parse(q)
        if r:return [r[0],q,list(map(len,r[3:]))]


LINK_KINDS={'相邻行为分别核对'+TYPES[a]+'与'+TYPES[b] for a in TYPES for b in TYPES}
KINDS.update(LINK_KINDS)
LINK_IGNORE=re.compile(
    '保护装置|配备.*器材|采集|警务|应急处置|危险作业|弹|暴恐|出警|防范措施|危险源|警报|警示装置|技术标准|防御|防治技术|火灾现场|救护技术|处置技术|生物防|隐蔽|操作技术|操作流程|人工繁育|救治|饲养技术|疾病诊治|治安防|处方|医疗技术|抢险救援|高危|预警|治疗方案|应急演练|射线|菌种|'
    '从轻|判决|刑事|行政处罚|罚款|予以处罚|免除|免于|免予|下列|例外|不予|不必|无须|不应当|不得不|不可以|不再|是否|除外|不受.*限制|另有|本条第|所称|是指|视为|不适用|认为应当|认为必须|觉得|依法必须|允许必须|也可以不|依法应当.*的，|必须且|禁止性|属于.*范围的|依法享有|有权利|不得已|未按|拒不|称为|应当具有的|应当履行的|足以|应当知道|构成犯罪|不能|规定必须|有下列|应当承担的|未经.*批准的除外|下述|含义|未依|不履行|其中之一|的定义|方可|否则|是否|不宜|没有履行|不允许')
def linked_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced,WORD
    if not review_segment(q) or LINK_IGNORE.search(q):return
    marks=list(WORD.finditer(q))
    if len(marks)!=2 or any(m[0] not in OPS for m in marks):return
    m,n=marks
    sep=q.rfind('，',m.end(),n.start())
    if sep<0:return
    left,op,x=q[:m.start()],m[0],q[m.end():sep]
    right,op2,y=q[sep+1:n.start()],n[0],q[n.end():-1]
    if len(left)>145 or len(right)>77 or min(len(x),len(y))<3 or not any((left,right,x!=y)):return
    if not all(balanced(z) for z in (left,right,x,y)):return
    if not left and op not in ('不得','应当','必须'):return
    if '但' in q and not (q.count('但')==1 and right.startswith('但')):return
    for subj,w,s in ((left,op,x),(right,op2,y)):
        if re.search(r'^(?:除|未经|以及|未|或|其他.*除外|若|为使|即使|若有|对其未|无|既不|不按|如果|不再|受委托的|为了|包括|申请人认为)|'
                     r'未履行|明确要求|通知.*人|所称|说明|不履行|符合.*要求的|确定为|应该|规定应|要求其|认为|'
                     r'(?:所有|明确|所|依据|向|委托|要求|自|从|规定|涉及|即|是否|属于|提请|告知|确认|督促|认定|准许|准予|的|未经|按|认为|根据|声明|应|为|其内容|通过|依照|经|未|无|非|与|或|、|和|不|因|有|以|责令|拒绝|包含|及|在|被|其对|对|享|具|持|拥|指|须|依法|由|公布|制止|禁止|必须|实行|要求|采用)$',subj):return
        if re.search(r'^(?:[，。；、的或及且和]|是指|人|证|性|属|利人|事先经|由其决定|或者|无须|不再|不予|豁免|例外|除|于此|指出|不必|生效的)|'
                     r'(?:[的和及或与、，]|时|后|前|期间|起|情况下|以外|之一|必须|之前|之后|内的|的范围|提出的|以上的|下列|从其|的情形|以上|等|期限内|为止|而|且|并|以后|之日起|除外|时候|的要求)$|'
                     r'的，|时，|后，|前，|，(?:如|若|则|由|其|其他|除|另|但|其余|需|具体|还需|可以|相关部门|当事人|应|不再|未|经|属于|该|有关机关|市人民)|例外|不受|免除|但是|除外|尚未|的条件|已经具备|未经.*同意的',s):return
        if w=='有权' and s.startswith(('利','人','证','机关','单位','组织','企业','属','使用权','有')):return
        if w=='不得' and s.startswith('不'):return
    if re.search('^(?:并经|在|通过|经其|或由|以|按照|依据|依照|如|若|自|对|报|适用|联合|向|凡|由|将|从|及|会同|除|对其|未经)',right):return
    if right and len(right)>3 and not re.search('局$|处$|厅$|政府$|法院$|代表$|部门$|主人$|机构$|单位$|公司$|人$|机关$|使用者$|经营者$|组织$|会议$|委员会$|企业$|学校$|居民$|业主$|工作人员$|代表团$|主席团$|乡镇$|街道$|中心$|委员会$|双方$|一方$|其他组织$|用户$|主体$|本人$|家长$|银行$|机构$|村民$|公民$|劳动者$|办事处$|全体成员$',right):return
    a,b=OPS[op],OPS[op2]
    return '相邻行为分别核对'+TYPES[a]+'与'+TYPES[b],a,b,left,op,x,'，',right,op2,y

def linked_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',x):
        if len(TOKEN.findall(q))!=2 or x.count(q)!=1:continue
        r=linked_parse(q)
        if r:return [r[0],q,list(map(len,r[3:]))]


INTRO='''import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

'''
def render_clause(tag,kind,quote):
    typ,a,b,left,op,x,sep,right,op2,y=linked_parse(quote) if kind in LINK_KINDS else dual_parse(quote) if kind in DUAL_KINDS else parse(quote)
    assert typ==kind and quote==left+op+x+sep+right+op2+y+quote[-1]
    u,v=ANS[a];w,z=ANS[b]
    return f'''def check_{tag} : Rule :=
  ⟨⟨"{left}", .{a}, "{x}"⟩, ⟨"{right}", .{b}, "{y}"⟩⟩
theorem rule_{tag} (a b : Evidence) :
    review check_{tag} a b =
      (interpret check_{tag}.first.mode .yes, interpret check_{tag}.second.mode .yes) ↔
      (a.applies check_{tag}.first = .yes ∧ a.occurrence check_{tag}.first = .yes) ∧
      (b.applies check_{tag}.second = .yes ∧ b.occurrence check_{tag}.second = .yes) :=
  review_iff check_{tag} a b
example : tests check_{tag} =
    [.{u}, .{z}, .{v}, .{w}, .pending, .pending, .outside, .outside,
     .pending, .pending, .{w}, .{u}] := by rfl'''
