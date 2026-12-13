"""明列另有规定、另有约定或已有规定时，分别核对外部依据和适用范围。"""
import re
from alternatives import SKIP,FILTER,EXTRA,HAZARDS
from stated_aims import STOP

KINDS={'另有规定例外核对','另有约定例外核对','另有规定援引核对','另有约定援引核对'}
TYPES={'法律':'law','法规':'regulation','行政法规':'administrative','地方性法规':'localRule',
       '规章':'rules','部门规章':'department','政府规章':'government','国家':'state',
       '国务院':'stateCouncil','国家和省':'stateProvince','国家和本省':'stateProvince',
       '本省':'province','省':'province','本市':'city','本条例':'current','本办法':'current','本规定':'current'}
SOURCES={'国家法律、法规':['法律','法规'],'国家有关法律、法规':['法律','法规'],
    '国家有关法律法规':['法律','法规'],'法律法规':['法律','法规'],'法律、法规':['法律','法规'],
    '法律、法规、规章':['法律','法规','规章'],'法律、法规和规章':['法律','法规','规章'],
    '法律和法规':['法律','法规'],'法律、行政法规':['法律','行政法规'],'法律和行政法规':['法律','行政法规'],
    '法律或者行政法规':['法律','行政法规'],'法律或者法规':['法律','法规'],
    '法律、行政法规、地方性法规':['法律','行政法规','地方性法规'],
    '法律、行政法规和地方性法规':['法律','行政法规','地方性法规'],
    '法律、行政法规、规章':['法律','行政法规','规章'],'有关法律、法规':['法律','法规'],
    '有关法律法规':['法律','法规'],'有关法律、行政法规':['法律','行政法规'],
    '其他法律、法规':['法律','法规'],'法律、法规或者规章':['法律','法规','规章'],
    '法律、法规以及规章':['法律','法规','规章'],'法律、法规、政府规章':['法律','法规','政府规章'],
    '法律、法规和政府规章':['法律','法规','政府规章'],'法律、行政法规和规章':['法律','行政法规','规章'],
    '法律、行政法规、部门规章':['法律','行政法规','部门规章'],**{k:[k] for k in TYPES}}
PARTIES=['当事人','双方当事人','双方','合同','当事人双方','合同双方','双方合同','合同中','当事人之间','当事人在合同中','当事人事先','业主与物业服务人','当事人另行','当事人依法','用人单位与劳动者','当事人书面','当事人有','当事人对费用承担','当事人依法对费用承担']
def options(o):
    return '('+'|'.join(sorted(o,key=len,reverse=True))+')'
BASE=options([*SOURCES,*PARTIES])+r'(对[^，；。：]{2,52}?)?(另有|已有|已经有|已作出|已经作出|另作|有)(明确|具体|特别|相应|处理|处罚|法律责任|赔偿|行政处罚|具体处罚|具体处理|书面|其他)?(规定|约定)'
FOLLOW=re.compile(r'([^。；：]{0,110}?(?:，|,)|)(但|但是，|但是|)'+BASE+r'(的，|的,|的|，)(从其规定|适用其规定|依照其规定|按照其规定|从其约定|按照其约定|依照其约定|按其约定|按其规定|依其规定|依其约定|从其规定执行|按照其规定执行|按其规定执行|依照其规定执行|按照其约定执行|依照其约定执行|按其约定执行|从其约定执行)[。；]')
POST=re.compile(r'([^。；：]{0,110}?(?:，|,)|)(但|但是，|但是|)'+BASE+r'(的)(除外)[。；]')
PRE=re.compile(r'(除)'+BASE+r'(的以外，|的外，|以外，|外，)([^。；：]{3,112})[。；]')
BLOCK=re.compile(r'公安|消防|国防|医疗|烟花|网络安全|民兵|兵役|侦查|爆破|暴力|安防|安全检查|传染|病原|检疫|药品|军队|军事|安检|保卫|军工|防空|生物|疫苗|毒品|危险|监控|毒物|治安|执法装备|刑事|应急|武装|武器|保密|涉密|下列|前项|前款|以下|上述|之一|上款|但是除|特殊情况|适用本款|不适用|没有规定|未有规定|没有约定|无约定|不违反|不得违反|不符合|不包括|除非|[{};:]|（[一二三四五六七八九十0-9]+）')

def parse(q):
    if BLOCK.search(q) or STOP.search(q):return
    for code,pattern in [('follow',FOLLOW),('except',POST),('before',PRE)]:
        m=pattern.fullmatch(q)
        if not m:continue
        if code=='before':
            intro,authority,topic,word,qual,noun,end,tail=m.groups('')
            lead=''
        else:
            lead,intro,authority,topic,word,qual,noun,end,tail=m.groups('')
        if noun=='约定' and (authority not in PARTIES or word not in ('另有','已有','有')):continue
        if noun=='规定' and authority not in SOURCES:continue
        if code=='follow' and noun not in tail:continue
        if code!='follow' and word not in ('另有','另作','已有'):continue
        if '，' in lead and len(lead)>99:continue
        if re.search('另有|但|除|免予|是否|条件下|依据|根据|依法应当|应当适用|无须|排除|未作|如果|尚未|仍然|也可|遵照|不予|未有|下列|除以外',lead+topic):continue
        if topic and re.search('规定|约定|另有|但|除|另作|作出|对于.*对于|[。；、]$',topic):continue
        if code=='before' and ('除' in tail or '另有' in tail or '或者当事人' in tail):continue
        if any(t.count(a)!=t.count(b) for t in (lead,topic,tail) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):continue
        words=['agreement'] if noun=='约定' else [TYPES[s] for s in SOURCES[authority]]
        label='另有'+noun+('援引核对' if code=='follow' else '例外核对')
        return label,code,lead,intro,authority,topic,word,qual,noun,end,tail,words

def select(text):
    if '规定' not in text and '约定' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for q in re.findall('[^。；]+[。；]',x):
        if not any(v in q for v in ('另有','已有','另作','有规定','有约定','作出')):continue
        info=parse(q)
        if info and x.count(q)==1:
            return [info[0],q,list(map(len,info[2:-1]))+[len(info[-1])]]

INTRO='''import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

'''

def render_clause(tag,kind,quote):
    label,code,lead,intro,authority,topic,word,qual,noun,end,tail,kinds=parse(quote)
    assert label==kind
    follow=code=='follow'
    positive='refer' if follow else 'excepted'
    others=', '.join('.'+s for s in kinds[1:])
    probes=', '.join('.'+positive if s in kinds else '.notTriggered' for s in
                    ('law','regulation','administrative','rules','agreement','state','current'))
    return f'''def check_{tag} : Rule :=
  ⟨"{lead+intro}", "{authority+topic+word+qual+noun}", "{end+tail}", .{kinds[0]}, [{others}], {str(follow).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = branch check_{tag} ↔ matched check_{tag} e :=
  branch_iff check_{tag} e
example : tests check_{tag} =
    [.{positive}, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, {probes}] := by rfl'''
