"""识别一组并列原则，或保留完整的标准、规划、规则等外部要求。"""
import re
from conditional import SKIP, FILTER, STOP, AVOID, BAD_PREFIX
from branches import EXTRA
KINDS={'并列原则核对','标准规范核对','规划方案核对','规定要求核对'}
RULE=re.compile(r'([^。；：！？]{0,96}?)(应当|必须)(遵守|符合|遵循|坚持|满足|执行)([^，；。！？：]{3,106})[，。；]')
BAD=re.compile(r'但|除外|例外|下列|另有|本款|未按|免予|免于|视情|必要时|不适用|或者|除.+外|之一|前条|方可|[;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]|[①②③④⑤⑥⑦⑧⑨⑩]|兵役|警械|侦查|安防|人防工程|人民防空|易燃|爆炸|爆竹|烟花|危险化学|危险物品|生物安全|致病|疾病控制|防护设备|动植物检疫|诊疗|血液制品|危险操作|检测方法|制备|繁育技术|药剂|毒饵|引爆|有害生物|生物制剂|技术操作|疫病|工作秘密|安保设施')
PREF=re.compile(r'^[或的、及与和以应又是将按在并而其]|等$|等有关|等相关|各项规定中|相应的|规定的其他|有以下|中规定的|以外|提出的其他|如下|不同情况')
FRAG=re.compile('^按照|^以|^坚持|^通过|^根据|^依靠|^建立|^加强|^推进|^遵循|^注重|^贯彻|^促进|^遵守|^和|^及|^为|^把|^做到|^从|^并|^积极|^实行|^等|相结合|相统一|相协调|相衔接|相适应|并重|结合起来|为主的|为辅的|并举|为主$|为辅$|为基础|为核心|为重点|[和或与及为等]$|以及|原则|《|》|[()（）]')
SINGLE=re.compile('^(?:相关|有关|相应|规定|前述|上述|本条例|本办法|本规定|现行|其他|此|该)(?:规定|要求|标准|条件|办法|规范|的规定|的要求)?$')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q):
        return
    lead,word,verb,body=m.groups()
    if BAD_PREFIX.match(lead) or STOP.search(lead) or STOP.search(body) or lead.count('，')>2:
        return
    if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in (lead,body)):
        return
    if body.endswith('的原则') and verb in ('遵循','坚持','遵守'):
        parts=body[:-3].split('、')
        if 2<=len(parts)<=9 and len(set(parts))==len(parts) and all(2<=len(s)<=18 and not FRAG.search(s) for s in parts):
            return '并列原则核对',lead,verb,parts
        return
    if verb not in ('遵守','符合','执行','满足','遵循') or PREF.search(body) or SINGLE.fullmatch(body):
        return
    if body.endswith(('标准','技术规范','管理规范','质量规范','规程','技术要求','质量要求','强制性规范','操作规范','建设规范','设计规范')):
        label='标准规范核对'
    elif body.endswith(('规划','专项规划','方案','规划要求','规划的要求','规划确定的要求','规划的规定')):
        label='规划方案核对'
    elif body.endswith(('规定','要求','规范','规章','规章制度','管理制度','章程','法律法规')) and len(body)>=5 and re.search('法律|法规|规章|国家|本省|本市|本自治区|地方|行业|地方性|管理|主管部门|相关部门|政府|本条例|本办法|统一|《|法定|规划|安全|制度|章程',body):
        label='规定要求核对'
    else:
        return
    return label,lead,verb,[body]

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('应当' in x or '必须' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID)):
        return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part):
            continue
        q=m[0]
        data=parse(q)
        if data:
            label,lead,verb,items=data
            return [label,q,[len(lead)]+list(map(len,items))]

INTRO = '''import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

'''
BASES={'并列原则核对':'principles','标准规范核对':'technical','规划方案核对':'planning','规定要求核对':'provisions'}


def render_clause(tag,kind,quote):
    import json
    label,lead,verb,items=parse(quote)
    basis=BASES[label]
    mid='.unmet, .met' if basis=='principles' else '.pending, .pending'
    tail=json.dumps(items[1:],ensure_ascii=False)
    return f'''def check_{tag} : Rule := ⟨.{basis}, "{lead}", "{verb}", "{items[0]}", {tail}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .unmet ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [.met, .unmet, {mid}, .outside, .pending, .pending] := by rfl'''
