"""检查“……的/时/前/后，……”中的明示触发条件和当前阶段，保留整个条件短语。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID,BAD_PREFIX

FORMS={'应当':'duty','必须':'duty','不得':'ban','可以':'option','有权':'right'}
ANCHORS={'的':'condition','时':'during','前':'before','后':'after'}
KINDS={'条件与规范方向核对','事项发生阶段核对'}
RULE=re.compile(r'([^。；：]{2,108}?)(的|时|前|后)，([^。；：，]{0,40}?)(应当|必须|不得|可以|有权)([^。；：]{2,102})[。；]')
BLOCK=re.compile(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff]|应当|必须|不得|可以|有权|严禁|禁止|不予|不必|无需|不再|另有|否则|前项|上述|有关法律另|下列|以下情形|之一|除非|除外|本条第|前款|前条|前述|强制执行|追究|治安|安防|公安|刑事|安检|反恐|武器|爆炸|违禁品|侦查|处罚|执法装备|枪支|非法入侵|暴力|医务|医疗|病原|网络安全|安全检查|消防设施|调查取证|逮捕|军事|防护设施|毒品|药物|开采工艺|（[一二三四五六七八九十0-9]+）')
BAD_WHO=re.compile(r'的$|处于|在此|依法|按照|依照|认为|提出|委托|根据|同意|指派|决定|责令|申请的|建议|依法|对其|不能|办理|批准|报告|通过|征求|确定|听取|组织的|未取得|批准后|监督检查的|无须|承担|工作中|即使|如果|认为|是否|无权|之前|以后|届满|未|^经|^向|^用|^不|^并|^因|^在|^由|^如|^按|^为|^所|^对|则$|尚不$|^的')
WEAK=re.compile(r'^(?:以及|或|的|和|除|、|但|不予|不需要|不再|不受|下列|应|视为|依前|依法由|准予|所规定|所指|参照|按照下列|不适用|有下列|与其|同时由|通过下列|分别由|由下列|具有下列|属于下列)')
END=re.compile(r'(?:方式|的|或者|以及|之前|以内|之日|时间内|以下|以上|下列|情形|情况时|期间|以后|不得|同时|外|作为|列入|以及其他|后|时|前|根据|依据|阶段|收到|按照|范围内|由|以及|之内|为|和|及|、|通过|之一)$')

def parse(q):
    m=RULE.fullmatch(q)
    if not m:return
    ctx,marker,who,mode,act=m.groups()
    if re.search(r'[\[\]{}!?;:|]|军队|战备|征兵|民兵|军用|武装|人民警察|警械|毒物|毒剂|现场处置|强制措施|危险品|危险物品|防卫|边防|情报|危险化学品|易燃易爆|烟花|爆竹|炸药|射击|安防|消防器材|军事|敌情|攻击|监视|突发事件|医疗救治|执法人员|食物中毒|病原体|传染病|传染性|实验室|应急|管制器具|警察|拘留',q):return
    if act.count('，')>2 or re.search('，(?:但|以外|由|另|或者|除非|如|若|如果|若有|逾期|可|也可|无|否则|采用|应|要|需|除|并由|其余|禁止|有关部门|主管部门|人民政府|其他|未|对其|按照本|则|使|双方|属于|其|造成|妨碍|涉|也|必要时|违反|非|不能|同时由|责令|其中|发生|相应的|其余)|的，|后，|时，|前，|之一|形式之一|具体办法|另行|除外|经批准的|情节严重|以下罚款',act):return
    if mode=='有权' and '，' in act:return
    if who.endswith(('机关负责','单位负责','部门负责','主要负责','机构负责','组织负责','法定代表','所有','持有','占有')):return
    if re.search(r'，.{0,21}(?:可向|可由|应予|应在|可在|应按|须向|处以|另有|责成|适用|报请|缴纳罚款)|违者|逾期|造成损失|否则|罚款|依法追究|限期改正',act):return
    if mode=='可以' and re.search('，[^，]{0,28}(由|经|决定|承担|办理|负责|管理|同时|必须|依法)',act):return
    if mode=='不得' and re.search('，|未按|低于|超过|少于|大于|小于|低于|高于|迟于|早于|不低|不足',act):return
    if marker=='的' and ctx.endswith(('本条例规定','构成犯罪','应受','承担责任','依法处理','符合规定','承担法律责任','规定','明示','相同','相当','同样','适用','不同','办法','本章规定','承担','参照执行')):return
    if who in ('如','一般','仍然','尚','则','同时','此时','需要时','必要时','原则上','按规定','依规定','许','已','也','一般情况下','另外','同样','仍','仍可','并且','均','还','就','更','因而','如果','也应','另外','届时'):return
    if re.search('认为|建议|被|不适宜|属于以下|列有|不承担|不能确定是否|适用条件|包括|比如|例如|根据本法|其他情况下|所列|处罚|应予|应当|但有|有必要时|在必要时|之一',ctx):return
    if re.search('不[得准]|应予|视同|视为|否则|属于|自动|限期|不受|可以|免于|本条款|不能|仍不|先行拘留|认定为犯罪|按照下列|采取强制|经批准后由',act):return
    if BLOCK.search(ctx+who+act) or BAD_PREFIX.search(ctx) or WEAK.search(act):return
    if who and (BAD_WHO.search(who) or who.endswith(('有','又','还','才','应','方','也','即','可','或','并','及','不','向','等','以','由','所','得到','为','需要','要求','同意','请求','按照','称','同时'))):return
    if mode=='有权' and (not who or who.endswith(('所','占','使','持','共有','享','使用','具','拥','含','其他','享有')) or act.startswith(('机关','部门','机构','单位','利','人','的','证','属','处理的','权','有','限','依据','享受的','进行处理的'))):return
    if mode=='不得' and act.startswith(('少于','低于','短于','多于','超过','早于','小于','迟于','高于','长于','不足','不','晚于')):return
    if mode in ('应当','必须') and act.startswith(('不','未','由其','分别由')):return
    if mode=='可以' and act.startswith(('不','免于','视同','作为','看作')):return
    if ctx.count('，')>3 or ctx.endswith(('其余','不','相应','和','及','或者','视为','以及','除','以下','关于','应','、','前款','包括','按照','规定如下')):return
    if ctx.startswith(('在下列','由于','无论','此外','下述','总则','上述','例如','但','而','及','除','为此','有以下','属于以下','前者','否则')):return
    if END.search(act) or any(t.count(a)!=t.count(b) for t in (ctx,who,act) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if marker=='前' and ctx.endswith(('门','房','院','楼','以','面','当','眼','提','之','日','年','个工作日','月','小区','摊位','跟','街','车','窗','向','事','目前')):return
    if marker=='后' and ctx.endswith(('身','门','屋','楼','以','先','前','背','之','产','落','随','最','然','日','年','月','而','午','事','当','今')):return
    if marker=='时' and ctx.endswith(('同','不','及','平','临','定','一','按','及其','暂','有','小','当','届','随','适','此','多','是','长','届满之','必要','适当','需要','逾','即时')):return
    if marker=='的' and ctx.endswith(('目','有权','所称','发生期间','包括','可以','存在以下','上述','根据','由','以下','以上','其他','除外','属于以下','规定如下')):return
    if len(ctx)<4 and not ctx.endswith(('申请','改正','通过','争议','批准','同意','登记','审议','签收','收取','召开','退休','损失','搬迁','变更','出让','异议','公布','实施','送达','履行','发现')):return
    if act in ('办理','决定','处理','承担责任','负责','移送','履行','缴纳','执行','提交','采取措施','报送','申请','办理手续','及时处理','依法处理','另行规定','另行制定','采取有效措施','提供','提出','公布','告知','通知'):return
    return ('条件与规范方向核对' if marker=='的' else '事项发生阶段核对'),ctx,marker,who,mode,act

def select(text):
    if not any(v in text for v in ('的，','时，','前，','后，')):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1150 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for s in re.findall('[^。；]+[。；]',x):
        m=RULE.match(s)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

'''

def render_clause(tag,kind,quote):
    label,ctx,marker,who,mode,act=parse(quote)
    assert label==kind
    form=FORMS[mode]
    pos,neg={'duty':('fulfilled','missing'),'ban':('prohibited','clear'),
             'option':('permitted','unused'),'right':('exercised','unexercised')}[form]
    phases=[pos,pos] if marker=='的' else ['wrongPhase','pending']
    phases.extend(pos if marker in ('的',v) else 'wrongPhase' for v in '前时后')
    cases=', '.join('.'+x for x in phases)
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", .{ANCHORS[marker]}, "{who}", .{form}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .missing ∨ review check_{tag} e = .prohibited) ↔
    conflict check_{tag} e := conflict_iff check_{tag} e
example : tests check_{tag} =
    [.{pos}, .{neg}, .pending, .outside, .pending, .inactive, .pending,
     {cases}] := by rfl'''
