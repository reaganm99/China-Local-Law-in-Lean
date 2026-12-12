"""按原句的主体范围和规范方向核对记录。"""
import re
from limits import SKIP
from conditional import FILTER,AVOID,STOP
from branches import EXTRA

KINDS={'乡镇和街道职责','村居委员会职责','县级以上职责','市级以上职责','各级职责','普遍禁止','普遍义务'}
PUBLIC=r'任何(?:单位|组织)(?:和|或者|、|或)个人'
TOWN=r'(?:乡镇|乡（镇）|乡、镇|乡\(镇\)|镇、乡|乡、民族乡、镇)人民政府(?:和|、|以及)街道办事处'
COMMITTEE=r'(?:村民委员会(?:和|、|以及)居民委员会|居民委员会(?:和|、|以及)村民委员会|村（居）民委员会|居（村）民委员会|村民委员会、社区居民委员会|社区居民委员会、村民委员会)'
GOV=r'(?:本(?:省|市|自治区|州))?(?:县级以上(?:地方)?(?:各级)?|设区的市级以上|各级|地方各级)人民政府'
RULE=re.compile(rf'((?:{PUBLIC})(?:都|均)?|{TOWN}|{COMMITTEE}|(?:{GOV})[^，；：。]{{0,34}}?)(应当|必须|不得)([^；：。]{{2,138}})[；。]')
OFFICE=re.compile(r'(?:人民政府|委员会|机关|政府|部门|机构|主管单位|办公室|管理局|行政管理局|人民法院|人民检察院)$')
OTHER=re.compile(r'但|[：；;：“”"\\*#<>!?！？]|另有|除.+外|前款|不适用|可以|或者由|下列|未按|不需要|免于|依法追究|有权|严禁|禁止|[（(][一二三四五六七八九十0-9]+[）)]')
SUBJECT_STOP=re.compile(r'任命|指定|聘用|对其|乡、|街道|办事处|受委托|行政区域|确定的|部门的|人民政府的|组成的|建立的|委托的|以外|考核|所属|出资|报经|辖区|报告|作出|本级|适用|办理|申请|提请|提出|监督检查|受理|派出|从事|企业|个人|公司|人员|组织和|负责|涉及|依照|依法|要求|应当|不得|必须|对于|可以|配合|所属|鼓励|支持|指导|组织开展|乡镇|乡（镇）|街道|和县|有关规定|向|根据|按照|会同|批准|报送|督促|指导|等单位|学校|职能范围|各自|责成|分别')
BODY_STOP=re.compile(r'，(?:对|其|也应|可|否则|但是|未|不|由|确需|按照本|有下|应|符合|视情况|违反|经|其他|因|必要|没有|需要|或者|任何)|(?:的|时|后|前)，|应当|不得|必须|如有|必要时|另行规定|以下情形|其中|该规定|除非|依法处理$|所列|按照前')
def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http','```','\ufffd')):
        return
    if SKIP.search(x) or FILTER.search(x) or EXTRA.search(x) or AVOID.search(x):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        m=RULE.fullmatch(q)
        if not m or x.count(q)!=1 or OTHER.search(q):
            continue
        who,word,act=m.groups()
        if STOP.search(act) or BODY_STOP.search(act) or act.count('，')>4:
            continue
        if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in (who,act)):
            continue
        if who.startswith('任何'):
            kind='普遍禁止' if word=='不得' else '普遍义务'
        elif re.fullmatch(TOWN,who) or re.fullmatch(COMMITTEE,who):
            if word=='不得':
                continue
            kind='乡镇和街道职责' if re.fullmatch(TOWN,who) else '村居委员会职责'
        else:
            if SUBJECT_STOP.search(who) or not OFFICE.search(who) or word=='不得':
                continue
            if '县级以上' in who:
                kind='县级以上职责'
            elif '设区的市级以上' in who:
                kind='市级以上职责'
            else:
                kind='各级职责'
        return [kind,q,[len(who),len(act)]]

INTRO = '''import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

'''
ROLES={
    '县级以上职责': ('countyUp','county','province','township'),
    '市级以上职责': ('prefectureUp','prefecture','province','county'),
    '各级职责': ('localLevels','township','province','street'),
    '乡镇和街道职责': ('townAndStreet','township','street','county'),
    '村居委员会职责': ('committees','village','residents','township'),
    '普遍禁止': ('publicActors','unit','person','other'),
    '普遍义务': ('publicActors','unit','person','other')
}


def render_clause(tag,kind,quote):
    who,word,act=RULE.fullmatch(quote).groups()
    group,a,b,outside=ROLES[kind]
    ban='true' if word=='不得' else 'false'
    start='.conflict, .clear' if word=='不得' else '.clear, .conflict'
    if any('"' in t or '\\' in t for t in (who,act)):
        raise ValueError(quote)
    return f'''def check_{tag} : Rule := ⟨.{group}, "{who}", "{act}", {ban}⟩
theorem rule_{tag} (xs : List Entry) :
    review check_{tag} xs = .conflict ↔ ∃ x ∈ xs, contrary check_{tag} x :=
  witness _ _
example : tests check_{tag} .{a} .{b} .{outside} =
    [{start}, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl'''
