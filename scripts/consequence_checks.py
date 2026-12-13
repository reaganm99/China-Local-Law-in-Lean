"""从地方条文中抽取第一项明示处置分支。回溯共同前提，保留其余分支的原文。"""
import re
from conditional_routes import SKIP,EXTRA,FILTER,HAZARDS,STOP,UNSAFE,SPECIAL,EXCEPTION
LABEL={'rectify':'责令事项及前提核对','compensate':'赔偿和致损归属核对','discipline':'处分对象及认定核对','refer':'处理依据转引核对','impose':'处罚条件及认定核对','liability':'追责前提及认定核对'}
KINDS=set(LABEL.values())
PROTECTED=re.compile('实战|危险|伤害|枪|刀具|防卫|威胁|化学|防护|专用设备|治安|消防|公安|拘留|反恐|警|军事|侦查|爆|生化|动植物|传染|抗病|药|培养|火灾|病原|疫情|疫|感染|病毒|医疗|自杀|安检|警报|杀伤|暴力|攻击|安防|防盗|作战|试验|动员|狩猎|国防|易燃|事故|军|警务|作业规程|检测|检验|应急|菌|毒|秘密|网络安全|设施安全|安全检查|技术防范|遗传|林业有害|防治技术|消毒|牲畜|生物|野生动物|排爆|窃取|监控|设施防范|危害国家|技术侦察|起爆|武装|侵入|强制隔离')
def source(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return ''
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,EXCEPTION)):return ''
    return x
def balanced(q):
    return all(q.count(a)==q.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')])
def ordinary(q):
    return (q.endswith('。') and q.count('。')==1 and 8<=len(q)<=320 and balanced(q)
            and not any(p.search(q) for p in (HAZARDS,STOP,UNSAFE,SPECIAL,PROTECTED,EXCEPTION)))
BAD=re.compile('但|例外|不予|免予|不再|不适用|不承担|无需|不需要|不能|不得|免于|不追究|不处罚|不予以|减轻|从轻|从重|免除|除外|免罚|可以不|不作为|构成犯罪的除外|不受|另有约定|未依法处理|不服|情形之一|下列|[：:]|（一）|以上行为|前款|前项|上款|上述|前条|前两款|视为|定义|所称|按照本款|本条第')
MATCH=re.compile('赔偿|处分|处罚|责令|罚款|追究|法律责任|处理|改正|赔付')
REFERENCE=re.compile('^(?:应当|依法)?(?:依照|按照|按|依据|根据|适用|从其|执行|参照|遵照).*(?:规定|处罚|处理|法律|条例|规章|条|》|执行)')
def parse(q):
    if not ordinary(q) or BAD.search(q) or not MATCH.search(q):return
    first,_,tail=q[:-1].partition('；')
    if ';' in first or first.count('的，')>1:return
    if '的，' in first:
        i=first.index('的，')+1
    elif '，' in first:
        i=first.index('，')
        if not re.search('违反|违法|擅自|侵害|侵占|未按照|未依法|拒绝|拒不|不履行|损害|违反.*规定',first[:i]):return
    else:return
    left,right=first[:i],first[i+1:]
    if not (4<=len(left)<=165 and 3<=len(right)<=160 and balanced(left) and balanced(right)):return
    if left.startswith(('或者','并','另','其中','对于其他','以及','同时','可以','应当','由','但','以上','依照前','本条','各项','因而','对上述','据此')):return
    if re.search('可处|应当|可以|责令.*(?:并处|并可)|不得|有权|应由|并处|给予处分|决定是否|以.*为目的|按照下列|应处|为主的',left):return
    if right.startswith(('或者','并且','的','再','并','及','或','同时','且','尚未','应予以减轻','除','如','对其违法','未进行','是否')):return
    if right.endswith(('的','等','时','后','以上','以下','除','为止','期间','之日起','规定的期限','不履行','不能','的情形')):return
    if not re.search('违反|侵害|损害|损失|违背|构成|造成|拒绝|拒不|不履行|滥用|徇私|违法|擅自|逾期|玩忽|情节|违法行为|冒用|未按|未依|非法|过错|侵占|损坏|未能|违纪|有.*处罚规定|未实施|不按|违反.*规定|不符合|妨碍|规定.*责任|故意|骗取|禁止|妨害|未予|未取得|给予.*处罚|未.*义务|利用.*便利|有.*规定|失职|越权|未.*办理|延误|未.*履行|未.*执行|违规|责令|造成.*后果',left):return
    if re.search('不履行|尚未构成|造成损失的|已经处理|不承担|应当依法予以赔偿的|不改正的|拒不|经责令|逾期|受到|的，|未按|未依|不依法|拒绝|不符合|擅自|违反本|仍未|如果|未.*履行|尚不构成|构成犯罪|情节|再次|给予.*后|或者由|从其规定，|不予|是否|不足以',right):return
    if REFERENCE.match(right) and re.search('处罚|处分|赔偿|法律责任|追究|处理',first):
        mode='refer'
    elif re.search('责令(?:其|限期|立即|当场|停止|改正|退还|赔偿|恢复|整改|纠正|办理|返还|拆除|补偿|关闭|消除|暂停|清除|退回|赔付|缴纳|退赔|更正|提供|补办|撤销|撤回|重新|履行|改正|限时|有关|限令|退|清理|补缴|限日|予以|承担|支付|补交)',right):
        mode='rectify'
    elif re.search('赔偿|赔付',right) and re.search('致使|造成|损失|损坏|损害|毁损|侵害',left):
        mode='compensate'
    elif re.search('给予[^。；，]{0,22}处分|予以[^。；，]{0,20}处分|依法处分|处以行政处分|受到行政处分|给予相应的行政处分|行政处分|纪律处分|政务处分',right):mode='discipline'
    elif re.search('追究.{0,19}责任|依法承担.{0,12}责任',right):mode='liability'
    elif re.search('给予[^，]{0,20}处罚|依法处罚|予以处罚|处以|罚款|给予行政处罚|依法予以行政处罚|依法进行处罚|依法予以处罚|行政处罚|规定处罚|实施处罚|作出处罚|依法作出处理',right):mode='impose'
    else:return
    if not re.match('由|依法|按照|依照|根据|依据|给予|处以|按|予以|责令|应当|其|处|并处|赔偿|可以|应|追究|承担|对|参照|执行|适用|从|相关|依|视|要|报|县|市|省|区|设区|乡|街道|有权|主管|劳动|有关|当事|本级|作出|所在|直接|各级|行政|原|负责|国家|财政|交通|人民|民政|城市|建设|教育|行业|自然资源|工商|执法|生态|环境|水行政|城管|林业|物业|价格|规划|房屋|市场|单位|组织|经营|该|赔付|属',right):return
    return LABEL[mode],mode,left,right,tail
def select(text):
    if not MATCH.search(text):return
    x=source(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
# 只处理有独立条件和明确后件的分句，保留原文的句号或分号。
BRANCH_LABEL={mode:'明示条件分句·'+label for mode,label in LABEL.items()}
BRANCH_KINDS=set(BRANCH_LABEL.values())
KINDS.update(BRANCH_KINDS)
def response_parse(q):
    from scoped_acts import plain_clause
    if not plain_clause(q) or q[-1] not in '。；' or BAD.search(q) or q.count('的，')!=1:return
    left,_,right=q[:-1].partition('的，')
    left+='的'
    if not 4<=len(left)<=233 or not 3<=len(right)<=211 or not balanced(left) or not balanced(right):return
    if re.search('刑事|犯罪|拘留|强制隔离|查缉|技术防范|行为人死亡|避免|逃避|其他违法行为的|处理方法|防治技术|不再|酌情|制裁|场所设置|违反前|尚不构成|并无|警械|防暴|治疗方案|有害物种|繁殖|消杀|制造工艺|危险作业|防治方法',q):return
    if re.search('^(?:应当|可以|除|但是|给予|由|依照前|按照前)|是否|责令.{0,15}并处|决定是否|从重|未构成|免除|不负|其余|给予处分|行政处罚的决定|对.*处罚.*不服',left):return
    if re.search('^并|^或者|^且|^其余|^再|^同时|逾期|拒不|不履行|未按|不改正|不执行|不服|未改|再次|不符合|尚不|造成损失的|构成|不接受|未取得|情节|经责令|经.*仍|不依法|不承担|不予|不罚|未能|免于|未在|不按照|违法行为的|有.*行为的|前项|不一致|尚未|依照前|未履行|不及时|其后|发生.*后|不赔偿|未缴纳',right):return
    if not re.search(r'违反|违法|非法|未依|未按|未在|未履行|逾期|不依法|不按|不符合|未取得|不履行|不遵守|拒不|不配合|拒绝|伪造|违规|'
                     r'乱收费|超标|侵害|不执行|滥用|玩忽|徇私|失职|渎职|侵占|骗取|冒领|损坏|损失|造成|损害|过错|擅自|不改正|不缴纳|'
                     r'妨碍|违纪|超越|不办理|收取.*费用|没有.*依据|妨害|未办理|未提供|越权|隐瞒|弄虚作假|破坏|欺诈|涂改|超出|违反.*规定|'
                     r'谋取|出具虚假|不合格|无正当理由|挪用|截留|情节严重|侵权|触犯|处置不当|骗取|玩忽职守|擅改|没有履行|未执行',left):return
    if re.search('罚款|处以|处罚|给予警告|没收|处警告|吊销|予以警告|处以警告',right) and not re.search('机关.*处理.*结果|撤销.*处罚|取消.*处罚|申请|提起|对.*不服|减免|办理.*罚款|行使.*处罚权',right):
        mode='refer' if REFERENCE.match(right) and not re.search('罚款|警告|吊销|没收|责令',right) else 'impose'
    elif re.search('给予.{0,32}处分|依法处分|行政处分|政务处分|纪律处分|予以处分',right):mode='discipline'
    elif re.search('赔偿|赔付',right) and re.search('损失|损坏|侵权|造成|影响|损害|侵害',left):mode='compensate'
    elif re.search('追究.{0,22}责任|承担.{0,16}责任',right):mode='liability'
    elif re.search('责令.{0,43}(?:停止|改正|改进|整改|纠正|退还|拆除|消除|补办|限期|恢复|返还|缴纳|退回|补交|关闭|退赔|更正|撤销|补缴|履行|清除|清理|改建|补偿|办理|退出|暂停|退回|重新|补发|撤除|退缴)',right):mode='rectify'
    elif re.search('依照|按照|适用|依据|根据|参照|从其规定',right) and re.search('规定.*处理|规定.*执行|从其规定|依照.*处理|规定办理|依照.*执行',right):mode='refer'
    else:return
    return BRANCH_LABEL[mode],mode,left,right,''

def response_select(text):
    from scoped_acts import lead_pieces
    for q in lead_pieces(text):
        r=response_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

# 仅取段首的处置分支，完整保留前置事实及明示的责任主体。记录不代替裁量或数额计算。
RESULT_LABEL={m:'明列前提下的'+v for m,v in LABEL.items()}
RESULT_KINDS=set(RESULT_LABEL.values())
KINDS.update(RESULT_KINDS)
def result_parse(q):
    if not 12<=len(q)<=340 or q[-1] not in '。；' or q.count('的，')!=1:return
    if any(p.search(q) for p in (SKIP,EXTRA,FILTER)):return
    if re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff“”]|\.mark|PAGE|http|�|[：:;。；]|[（(][一二三四五六七八九十0-9]+[)）]|'
                 '武装|枪|武器|护具|刀具|猎具|狩猎|射击|管制器具|弹药|火药|烟花|爆炸|爆破|弹弓|民兵|军事|防空|军|作战|民防|警械|袭击|伤害|警|反恐|暴力|破坏.*设施|安全检查|安防|安检|防范系统|技术防范|预警|防护|监控|治安|防盗|安保|侦查|涉密|机密|网络安全|攻击|'
                 '有害生物|消杀|病毒|实验|样本|标本|试剂|诊疗|临床|血液|感染|基因|病原|采集|繁育|防疫|传染|疫情|免疫|生物制品|病虫|药品|毒品|消防|火灾|危险物品|疫病|疫苗|试验|病毒|畜禽|病害|物种入侵|血站|消毒|杀菌|生物技术|遗传|菌种|检疫|野生动物|危化|危险化学品|病媒|'
                 '所称|本款|前款|前条|前项|以上行为|上述|有下列|之一|下列|后款|以下情形|除外|但是|不再|不应当|免于|暂缓|不适用|尚未履行|除.*外|免予|不予|不追究|免除|不承担|减轻|从轻|从重|不处罚|可以不|不得|是否|另有|例外|不服|须经|异议|拒绝接受|未依法处理|不受.*限制|否则',q[:-1]):return
    left,_,right=q[:-1].partition('的，')
    left+='的'
    if len(left)<6 or len(right)<5 or not all(balanced(p) for p in (left,right)):return
    if re.search('^[并又但或也]|^(?:尚不构成犯罪|构成犯罪|情节严重|造成损失|逾期不改正|造成严重后果|拒不改正|逾期未改正|应当|经查证属实|对于|按照前|依照前)|以上的罚款|免于|予以|责令|给予处分|应当由|处罚决定|决定书|依法处理|给予处罚|有下列|经许可|可以由|有权|，并处|另行处理',left):return
    if re.search('^([，的或及并]|可以不)|^(?:应当报告|经|在|报|自|以|除|申请|如|其他|因|其有|有人|建议|涉嫌)|方可|依法申请|，(?:若|除|情节|有|但|由|责令|可以|应当|造成|给|对于|对|并|逾期|处|未|不|依法|经|拒|构成|没收|从|同时|仍|视)|后，|前，|时，|的，|给予.*处分.*罚款|[的后前和及或与、，]$',right):return
    if re.search('赔偿',right) and '损失' in q:mode='compensate'
    elif re.search('给予.*处分|予以.*处分|依法处分',right):mode='discipline'
    elif re.search('责令.{0,49}(?:改正|限期|整改|停止|退回|返还|恢复|拆除|补办|清除|退还|纠正|改进|补偿|退赔|履行)',right):mode='rectify'
    elif re.search('罚款|依法处罚|予以处罚|给予.*处罚|给予.*行政处罚|没收违法所得',right):mode='impose'
    elif re.search('承担.{0,9}责任|追究.{0,10}责任',right):mode='liability'
    elif re.search('(?:按照|依照|依据|根据|适用).*(?:规定|办法|条例|法》).*(?:办理|处理|执行|实施|追究|处罚|处置)$',right):mode='refer'
    else:return
    return RESULT_LABEL[mode],mode,left,right,''

def result_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for s in body.split('。')[:-1]:
        q=s.split('；',1)[0]+('；' if '；' in s else '。')
        if body.count(q)!=1:continue
        r=result_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

'''
def render_clause(tag,kind,quote):
    typ,mode,left,right,tail=result_parse(quote) if kind in RESULT_KINDS else response_parse(quote) if kind in BRANCH_KINDS else parse(quote)
    assert typ==kind and quote==left+'，'+right+('；'+tail if tail else '')+quote[-1] and quote[-1] in '。；'
    rest=', '.join('.pending' if mode in modes else '.documented' for modes in (('refer',),('compensate',),('discipline','impose','liability')))
    return f'''def check_{tag} : Rule :=
  ⟨"{left}", "{right}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    inspectCase check_{tag} e = .documented ↔ e.sameMatter = true ∧
    e.facts check_{tag}.situation = .yes ∧ e.responseScope check_{tag}.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_{tag}.branch e = .yes ∧
    e.record check_{tag}.branch check_{tag}.response = .yes :=
  documented_iff check_{tag} e
example : tests check_{tag} =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, {rest}] := by rfl'''
