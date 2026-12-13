"""识别明确写在主句前后、对本句适用范围或单一规范词分支作出限制的除外语。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
WORDS={'应当':'duty','必须':'duty','不得':'ban','禁止':'ban','严禁':'ban','可以':'option','适用于':'scope'}
LABEL={'duty':'义务分支的明文例外','ban':'禁止分支的明文例外','option':'选择分支的明文例外','scope':'适用范围的明文例外'}
KINDS=set(LABEL.values())
OP=re.compile('|'.join(WORDS))
DENY=re.compile('不适用|不能|不得不|未按照|法律责任|处罚|罚款|赔偿|责令|未依法|未履行|犯罪|不得免|不履行|免除|不受|不要求|不可以|可以不|不得依|不应当|禁止性|处分|追究|不符合|不属于|有下列|下列|前款|前条|上一款|不予|无效|参照|所称|视为|违反|不包括|禁止的|是否|不按|；|：|[\\#*"<>{}]|枪|军|战时|公安|警察|治安|反恐|安全检查|安全防范|生物|检疫|医药|化学|火器|武器|试验|疫|毒|保密|安检|安防|医疗|涉密|袭击|网络安全|信息安全|事故|炸|火灾|传染|养殖|捕杀|狩猎|手术|防卫|刀具|动物|防御|消防|技术防范|暴力|管制|攻击|枪|侦查|执勤|刑事|处方|警卫|自杀|应急|安全生产|危险|药物|防治技术|监控')
PRE=re.compile(r'((?:[^。；：]{2,82}，)?)除([^，。；：]{2,78})外，([^。；：]{4,170})。')
SUF=re.compile(r'([^。；：]{5,183}?)(，但是|，但|。但是|。但|，)([^。；：，]{2,84})除外。')
def parse(q):
    if not q.endswith('。') or not 11<=len(q)<=262 or q.count('除')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,DENY)):return
    z=PRE.fullmatch(q)
    if z:
        lead,excepted,main=z.groups()
        if OP.search(lead) or '但' in lead or '并' in lead:return
        if re.search('另|必须|可以|已经|不得|有权|禁止|应当|同时|其他义务|还|之外.*又',excepted.replace('另有规定','').replace('另有约定','').replace('另有明确规定','')):return
        if re.search('还要|还须|还应|还可|还需|还包括|另需|同时|并应|并须|并且|且应|另行|还得|另设|还向|还依法|也应|还将|也可|还必须|此外|另外|尚须|再予|还由|以外|要另|还应当|仍应|依然|继续|并可|还应|仍需',main):return
        if main.startswith(('还','另','同时','也','要','尚','且','需','并','除','应另','再','均还','仍','依法还','更','又')):return
        if not (re.search('另有规定|另有约定|另有明确规定|特殊规定|特别规定|约定|规定的情形|规定的其他|经.*批准|依法.*同意|法律|法规|规章|规定的|指定的|特殊情况|特殊情形',excepted) or re.search('不得|禁止|严禁',main)):return
        if '之外' in excepted or excepted.startswith(('了','去','依法必须','必须','需要','应当','本条第','本款','本条规定的其他')):return
        if not lead and not q.startswith('除'):return
        where='prefix'
    else:
        z=SUF.fullmatch(q)
        if not z:return
        main,where,excepted=z.groups()
        lead=''
        if where=='，' and not excepted.endswith(('的','情况','情形','规定','以外','部分','事项','许可','区域','期间')):return
        if '但' in excepted or '外，' in main or excepted.startswith(('其余','之','或者','和','应当','不适用','由此','除此','同时','并','如下','外','以上','上述','其中')):return
    if main.startswith(('但','不','无','非','或','以上','前','关于','以及','如果','如有','尚未','未','其中','同时','所谓','另','且','也','以外','所称','有权','其他','而','除','按照前','所列','上述')):return
    if re.search('但|另有|另行|规定应当|规定必须|不应|而且|不可|前项|告知.*不得|免予|禁止区|禁止吸烟场所|即使|可以免|有权|本款|不宜|任何.*以外|不需|或者可以|是否|不在|拒绝|无须|条件之一',main):return
    if any(v.count('（')!=v.count('）') or v.count('《')!=v.count('》') for v in [lead,excepted,main]):return
    if not 2<=len(excepted)<=84 or OP.search(excepted) or re.search('无条件|从其规定|的，|除外|免于|且应|不得|视为|另行|不承担|还应',excepted):return
    ops=OP.findall(main)
    if len(ops)!=1:return
    word=ops[0];mode=WORDS[word]
    pre,body=main.split(word)
    if len(body)<2 or body.endswith(('的','以后','或者','时','之前','后','不得','《','并','的情形','以上','进行的','输入的','未经')):return
    if pre.endswith(('是否','需要','不','还','记载','尚','也','即','另外','规定','不得','另','仍','依法还','可','必须','应','及','并','不再','表示','鼓励','明示','要求','关于','明确','提示','告知')):return
    if mode=='scope' and not pre.startswith(('本条例','本规定','本办法','本细则','本规则')):return
    if mode=='duty' and not z.re==SUF and not re.search('另有规定|另有约定|另有明确规定|特别规定|特殊情况|特殊情形',excepted):return
    if '还' in pre or '并且' in body or '，其' in body or '的，' in body or '，另' in body:return
    if re.search('，由|，可|，或者|，有|，不得|，如|，则|，对|，市|，省|，县|，其他|，应|，凡|，需要|，以上|，另|，还|，也|，不|，并由',body):return
    return LABEL[mode],mode,lead,main,excepted,where,word
def select(text):
    if '除' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    ss=x[:-1].split('。')
    for j,s in enumerate(ss):
        q=s+'。'
        if j+1<len(ss) and ss[j+1].startswith('但'):
            if ss[j+1].endswith('除外'):q+=ss[j+1]+'。'
            else:continue
        if '除' not in q:continue
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[len(r[2]),len(r[3]),len(r[4]),int(r[5]=='prefix'),len(r[6])]]
INTRO='''import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,lead,main,exc,where,word=parse(quote)
    assert typ==kind
    a,b,c={'duty':('fulfilled','missing','pending'),'ban':('prohibitedObserved','notObserved','pending'),
           'option':('chosen','notChosen','pending'),'scope':('withinScope',)*3}[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{quote}", "{main}", "{exc}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .setAside ↔ e.generalCase check_{tag}.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_{tag}.exception = .yes) ∧
    (e.generalCase check_{tag}.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_{tag}.exception = .no → review check_{tag} e = active check_{tag} e) :=
  ⟨exception_iff check_{tag} e, ordinary check_{tag} e⟩
example : tests check_{tag} =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .{a}, .{b}, .{c}] := by rfl'''
