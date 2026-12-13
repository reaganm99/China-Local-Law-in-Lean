"""对单位或个人等并列主体核对资格与行为。共同参与事项不按单个主体拆解。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

CATEGORIES={'单位和个人':['unit','individual'],'单位或者个人':['unit','individual'],
            '单位或个人':['unit','individual'],'个人和单位':['individual','unit'],
            '组织和个人':['organization','individual'],'组织或者个人':['organization','individual'],
            '组织或个人':['organization','individual'],'个人或者组织':['individual','organization'],
            '法人和其他组织':['legalPerson','otherOrganization'],
            '公民、法人和其他组织':['citizen','legalPerson','otherOrganization'],
            '公民、法人或者其他组织':['citizen','legalPerson','otherOrganization'],
            '自然人、法人和非法人组织':['naturalPerson','legalPerson','unincorporated'],
            '自然人、法人或者非法人组织':['naturalPerson','legalPerson','unincorporated']}
OPS={'有权':'right','应当':'duty','必须':'duty','不得':'ban','可以':'option'}
LABEL={'duty':'并列主体的行为义务','ban':'并列主体的禁止行为','right':'并列主体的权利行使','option':'并列主体的可选行为'}
ANS={'duty':('complied','missing'),'ban':('prohibited','notObserved'),'right':('exercised','notExercised'),'option':('chosen','notChosen')}
KINDS=set(LABEL.values())
HEAD=re.compile('((?:(?:对|对于|在|因|为|凡|向|依法|未经|经|发现|涉及|当|从事|参加|获得|取得|使用|有|建设|负责|申请|接受|产生|需要|管理|本市|本省|本区|受|承担|承办|从)[^，。；：;:]{1,70}?[的，])?(?:任何|一切|各类|相关|有关|所有|其他|各|全体)?)('+'|'.join(sorted(CATEGORIES,key=len,reverse=True))+')((?:对[^，。；：;:]{2,58}，|在[^，。；：;:]{2,38}，|，)?)(都|均|依法|均依法|都依法)?(应当|必须|有权|可以|不得)([^。;；：:]{2,183})。')
NEG=re.compile(r'除外|除非|不受|必须|应当|可以|不得|前款|前项|规定的除|本条第|所称|另有|不适用|但|下列|以及其他单位|共同|双方|按各自|联合|相互|对方|必须同时|需要同时|一方|本款|有权利|或者要求|另行|有权(?!人|的|属|证)|特殊规定|不再|免于|，由|，对|，如|，其|，当|，有|，在|，其他|，若|，需|，经|的，|时，|后，|方可|除.*外|战时|国防|军事|种质|检疫|辅警|机场|网络安全|无线电|化学|实验|畜禽|应急|养殖|农业技术|种植技术|侦查|反恐|武装|暴力|病害|军队|军人|警|器材|安检|豢养|虐待|动物|病原|民兵|作战|威胁')
def parse(q):
    h=HEAD.fullmatch(q)
    if not h or any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE)):return
    pre,who,comma,qual,op,act=h.groups()
    if re.search('下列|所称|前款|前项|有关方面|另有|称为|不适用|违反本.*规定的，|行政处罚|但|不在|并非|免于|属于|禁止|共同|查封|刑事|国家安全|承担责任|已经|可以不|权利义务|另行|武装|暴力|防空|军用|保卫|畜禽|动植物|种子|危险|化学品|辅警|应急|侦查|警|传染|病害|安全事故|射击|机场|疫|军分区|军人|国防|有害|公安',q):return
    if re.search('应当|可以|必须|有权|不得|依照前|除.*外|或者是|是指|包括|不属于|下列|享有|支持|责令',pre+comma):return
    if any(t.count(a)!=t.count(b) for t in (pre,comma) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if re.fullmatch('(?:自觉|严格)?遵守本(?:条例|办法|规定|细则)(?:的规定)?',act):return
    if NEG.search(act) or act.startswith(('力','利','机关','人、','主体','属','单位','组织','不','除','，','；','、','由','的','方','部门')):return
    if act.endswith(('的','而','后','时','及','等','有','和','包括','的行为之一','其中','，','依法','另行规定')):return
    if any(act.count(a)!=act.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if act.count('，')>2:return
    return LABEL[OPS[op]],OPS[op],pre or '',who,comma+(qual or ''),op,act
def select(text):
    if '个人' not in text and '法人' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not x.endswith('。') or len(x)>1050 or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    if re.search('除外|不适用|不在此限|不受.*限制|但书|另有规定|可以不|另有约定|免除|免予|不包括|前款规定不',x):return
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

'''

def render_clause(tag,kind,quote):
    typ,mode,pre,who,qual,op,act=parse(quote)
    assert typ==kind and pre+who+qual+op+act+'。'==quote
    roles=', '.join('.'+s for s in CATEGORIES[who])
    yes,no=ANS[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}{who}{qual}", [{roles}], .{mode}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    assess check_{tag} e = judge check_{tag}.mode .yes ↔ e.applied check_{tag}.context = .yes ∧
      (∃ c ∈ check_{tag}.categories, e.identity c = .yes) ∧ e.observed check_{tag}.action = .yes :=
  observed_iff check_{tag} e
example : tests check_{tag} =
    [.{yes}, .{yes}, .{yes}, .otherCase, .unknown, .otherCase, .unknown, .{no}, .unknown] := by rfl'''
