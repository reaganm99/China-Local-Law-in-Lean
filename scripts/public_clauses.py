"""单位、组织与个人并列时，逐一核对主体、适用条件和规范方向。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
WORDS={'应当':'duty','必须':'duty','有义务':'duty','负有':'duty','有':'duty','不得':'ban','不准':'ban','有权':'right','可以':'permission'}
LABEL={'duty':'并列主体义务核对','ban':'并列主体禁令核对','right':'并列主体权利核对','permission':'并列主体许可核对'}
KINDS=set(LABEL.values())
RULE=re.compile(r'((?:任何|一切|所有|各类)?(单位|组织)(?:和|或者|及|、|或)个人)(都|均|也)?(应当|必须|有义务|负有|不得|不准|有权|可以|有)([^。；，：]{2,122})[，。；]')
REJECT=re.compile('不应当|不可以|不得不|不准不|不再|拒绝履行|免除|前款|本条|下列|以下情形|没有|无需|无须|其他情形|但|从其|追究|前述|前项|上述|条例规定的除外|[,;:!?]|防卫|秘密|保密|涉密|监控|毒|传染|警察|爆炸|刑事|侦查|侵袭|警务|防范|恐怖|军事|执法设备|海防|侦察|危害公共安全|攻击|强制隔离|抢夺|劫持|安全检查')
FRAG=re.compile(r'^(?:，|、|和|或|及|再|均|就其|通过下述|委托其|不得|要求其)|的$|时$|后$|期间$|前$|行为的$|内$|之日起$|[与向和及于在从或、]$|认为|依照前|拒绝的|免于|可以|有权|不得|应当|必须|受到|除外|或者由|同时符合|但书|尚未|前款|本款|本规定的|对其.+?事项$')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or REJECT.search(q):return
    lead,who,adverb,modal,task=m.groups('')
    if modal in ('有','负有'):
        if not task.endswith('的义务') or len(task)<5:return
        task=task[:-3]
    elif modal=='有义务' and task.endswith('的义务'):return
    if q.endswith('，') and modal not in ('有','负有'):return
    if FRAG.search(task) or re.fullmatch(r'在.{2,60}(?:场所|区域|范围|地点|管辖区|地段|地带|活动中|区域内)|(?:依法|及时|按照有关规定|遵照有关规定|依照法律规定|根据有关规定|擅自|未经批准|按规定|按照规定|依法依规)',task):return
    if any(task.count(a)!=task.count(b) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return LABEL[WORDS[modal]],lead,who,adverb,modal,task

def select(text):
    if '个人' not in text or ('组织' not in text and '单位' not in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD,REJECT)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

'''

def render_clause(tag,kind,quote):
    label,lead,who,adv,word,task=parse(quote)
    assert label==kind
    party='unit' if who=='单位' else 'organization'
    form=WORDS[word]
    yes,no,unknown={'duty':('performed','missing','pending'),'ban':('forbidden','avoided','pending'),
                    'right':('right',)*3,'permission':('permission',)*3}[form]
    probes=[yes]+[no if p==party else 'differentParty' for p in ['unit','organization']]+[unknown,no]
    first=', '.join('.'+v for v in probes)
    return f'''def check_{tag} : Rule := ⟨"{lead+adv+word}", .{party}, .{form}, "{task}"⟩
theorem rule_{tag} (e : Evidence) (p : Party) :
    review check_{tag} e p = .excepted ↔ named check_{tag} p ∧
      (e check_{tag}).scope = .yes ∧ (e check_{tag}).exception p = .yes :=
  exception_iff check_{tag} e p
example : tests check_{tag} =
    [{first}, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl'''
