"""按条文中的适用范围或有序列举项生成局部模型。"""
import re
import json
from index import ORDERED
from limits import SKIP

AREA = r'本(?:省|市|自治区|自治州|州)行政区域内'
DOC = r'本(?:条例|办法|规定|决定|规则|细则)'
FRONT = re.compile(rf'{DOC}适用于({AREA})(.{{2,112}})。')
BACK = re.compile(rf'在?({AREA})(.{{2,112}}?)，(?:均)?适用{DOC}。')
OVERRIDE = re.compile(r'(?:法律、(?:行政)?法规|法律|国家)(?:和地方性法规)?另有规定的，(?:从其规定|依照其规定执行|按照其规定执行)。')
EXCLUDE = re.compile(r'(?:不适用|除外|但[是，]|除非|不包括|参照执行|不得适用|除[了本法]|以外|区域外|境外|行政区域内|行政区域之外|另有规定|另行规定|有特殊规定|不含|不在|适用于|：|；|。)')
MARK = re.compile(r'[（(]([一二三四五六七八九十]+)[）)]')
DUTY = re.compile(r'(?:应当|必须)(?:依法|分别|按照各自职责)?(?:遵守|履行|执行|符合|做到|满足|提交|提供|采取|包括|载明|具备|落实|遵循)下列(?:规定|职责|条件|措施|要求|义务|材料|文件|制度|程序|内容|事项|行为规范|文明行为规范|标准|规范|原则|责任)：$|(?:依法)?履行下列(?:管理|监督管理|工作)?职责：$')
BAN = re.compile(r'不得(?:有|实施|从事|进行|采取)下列(?:违法|危害[^，：]{1,16}的)?行为：$|禁止(?:实施|从事|进行|有|在[^，：]{1,26})?下列(?:违法|危害[^，：]{1,16}的)?行为：$')
ANY = re.compile(r'^(?:[^，。；：]{0,44}?)有下列(?:情形|行为)之一(?:的)?[，：][^：。；]{0,105}：$|^有下列(?:情形|行为)之一的?：$')
KINDS = {'地域和事项','地域及另有规定','分项义务','分项禁止','列举情形之一'}

def classify_scope(x, p, c):
    body, sep, tail = x.partition('。')
    if not sep:
        return
    first=body+sep
    m=FRONT.fullmatch(first) or BACK.fullmatch(first)
    if not m or EXCLUDE.search(m[2]) or re.search(r'除.{0,35}外|不过|本[市省]外|跨省|跨市|不受|不依|不按|不执行|不属于|[\\"]',m[2]) or len(m[2].strip('的，在'))<2:
        return
    if m[1]=='本省行政区域内' and not (p==c and p.endswith('省')):
        return
    if m[1]=='本自治区行政区域内' and not (p==c and p.endswith('自治区')):
        return
    if m[1]=='本市行政区域内' and not c.endswith('市'):
        return
    if m[1] in ('本州行政区域内','本自治州行政区域内') and not c.endswith('自治州'):
        return
    values=[p, c if p!=c else '', m[2]]
    if tail:
        if OVERRIDE.fullmatch(tail):
            return ['地域及另有规定',x,values]
        if not tail.startswith(('本条例所称','本办法所称','本规定所称','前款所称','本条例下列用语')) or EXCLUDE.search(tail.replace('。','').replace('；','').replace('：','')):
            return
    return ['地域和事项',first,values]


def classify_items(x):
    marks = list(MARK.finditer(x))
    n = len(marks)
    if not 2<=n<=16 or [ORDERED.get(m[1]) for m in marks]!=list(range(1,n+1)):
        return
    head=x[:marks[0].start()].split('。')[-1]
    if not (head.endswith('：') and head.count('：')==1 and 5<=len(head)<=156):
        return
    if re.search('除外|另有规定|可以不|无需|不必|免于|不适用|不具有|没有下列|不得有下列情形之一|不再|无需履行|不履行|未履行|不遵守|未遵守|不按照|未按照|未符合|不符合|(?:任意|任选|选择|至少一|之一|可以|鼓励).{0,16}下列',head):
        return
    if DUTY.search(head):
        kind='分项义务'
    elif BAN.search(head):
        kind='分项禁止'
    elif ANY.fullmatch(head) and not re.search('未|没有|无下列|不具有|不得有|除下列|不存在|不属于|不包括',head.split('有下列')[0]):
        kind='列举情形之一'
    else:
        return
    for i,m in enumerate(marks):
        end=marks[i+1].start() if i+1<n else len(x)
        item=x[m.end():end]
        if i+1==n:
            item=item.partition('。')[0]+'。'
        if len(item)<3 or item[-1] not in '；。' or '。' in item[:-1] or '：' in item:
            return
        if i+1!=n and item[-1]!='；':
            return
    return [kind,head,[n]]


def select(text,p,c):
    x=re.sub(r'[\s\u200b\ufeff]', '', text.split('　',1)[1])
    if len(x)>1150 or not x.endswith('。') or SKIP.search(x) or any(w in x for w in ('/-','-/','http','```','\ufffd')):
        return
    if '行政区域内' in x and '适用' in x:
        scope=classify_scope(x,p,c)
        if scope:
            return scope
    if '下列' in x and not re.search(r'制毒|爆破|危化品|毒品制备|菌种|炭疽|培养基|安检|传染病病原|炸药|手榴弹|爆炸装置|战斗|作战|军用设施|军事设施|导弹|炮弹|弹头|枪械|射击|毒素|实验动物|基因工程|生物制品|实验操作|特种设备操作|核材料',x):
        return classify_items(x)


INTRO = '''import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

'''


def render(tag,kind,vals):
    f, th = 'check_'+tag, 'rule_'+tag
    if kind in ('地域和事项','地域及另有规定'):
        p,c,subject = [json.dumps(x,ensure_ascii=False) for x in vals]
        ref = 'true' if kind=='地域及另有规定' else 'false'
        d = 'domain_'+tag
        off = '"" '+c if not vals[1] else p+' ""'
        extra = ''
        if ref=='true':
            extra = f'''
example : {f} {p} {c} (fun _ => .yes) .yes = .refer := by decide
example : {f} {p} {c} (fun _ => .yes) .unknown = .unconfirmed := by decide'''
        return f'''def {d} : Domain := ⟨{p}, {c}, {subject}, {ref}⟩
def {f} := route {d}
theorem {th} (p c : String) (fact : String → Evidence) (other : Evidence) :
    {f} p c fact other = .included ↔ territory {d} p c ∧
    fact {d}.subject = .yes ∧ ({d}.hasReferral = false ∨ other = .no) :=
  included_iff {d} p c fact other
example : {f} {p} {c} (fun _ => .yes) .no = .included := by decide
example : {f} {off} (fun _ => .yes) .no = .outsideClause := by decide
example : {f} {p} {c} (fun _ => .unknown) .no = .unconfirmed := by decide{extra}'''
    n, = vals
    mode,hit,miss,result = {
        '分项义务': ('obligation','no','yes','unmet'),
        '分项禁止': ('prohibition','yes','no','prohibited'),
        '列举情形之一': ('alternative','yes','no','matched')
    }[kind]
    return f'''def {f} := review .{mode} {n}
theorem {th} (xs : List Item) :
    {f} xs = .{result} ↔ xs.length = {n} ∧ Item.{hit} ∈ xs :=
  finding_iff .{mode} {n} xs
example : {f} (.{hit} :: List.replicate {n-1} .unknown) = .{result} := by decide
example : {f} (List.replicate {n} .{miss}) = .clear := by decide
example : {f} (List.replicate {n} .unknown) = .pending := by decide
example : {f} (List.replicate {n-1} .{hit}) = .wrongCount := by decide'''
