"""按国家库版本、条号读取原文，生成可复核的补录模型。"""
import csv
import hashlib
import json
import re
from datetime import date, timedelta
from pathlib import Path
from functools import lru_cache

from index import LABEL, ORDERED, cn, ROOT
from texts import dest, id_of
from numeric import FINE, DAYS, ANCHOR, value
import limits
import owners
import criteria
import conditional
import branches
import reach
import mandates
import permissions
import referrals
import joint_tasks
import procedure
import restrictions
import standards
import directions
import measures
import activities
import guidance
import policy_scope
import catalogues
import authorizations
import designations
import linked
import communications
import qualifiers
import rectifications
import benchmarks
import participation
import recipients
import documentary
import discretion
import advance_notices
import cross_references
import accountability
import clearances
import majorities
import circumstances
import conformity
import withdrawals
import report_rights
import deliberation
import alternatives
import numbered_items
import coordination
import after_approval
import meeting_terms
import government_levels
import commendations
import separate_clauses
import territorial_branches
import agenda_entry
import cited_requirements
import choice_routes
import public_clauses
import express_basis
import parallel_works
import minimum_frequency
import written_steps
import guiding_principles
import joint_steps
import first_two_items
import action_qualifiers
import stated_procedure
import policy_terms
import assigned_offices
import office_options
import action_records
import district_remit
import no_unilateral
import event_clauses
import stated_aims
import local_regimes
import defined_subjects
import action_basis
import joint_offices
import qualified_events
import paired_principles
import filing_routes
import numbered_reviews
import external_choices
import case_roles
import occasion_rules
import drafting_context
import office_mandates
import application_routes
import express_exceptions
import disciplinary_roles
import linked_duties
import correction_orders
import listed_methods
import record_sets
import term_cases
import item_reviews
import referenced_acts
import mixed_conduct
import action_rows
import concordance
import mandate_checks
import option_routes
import qualified_conduct
import ban_records
import cited_triggers
import twin_clauses
import policy_measures
import fallback_routes
import handling_stages
import duty_evidence
import version_terms
import basis_actions
import joint_signatures
import principle_records
import record_order
import annual_events
import open_sessions
import stated_exceptions
import referral_steps
import measure_limits
import paired_choices
import linked_acts
import creation_records
import budget_entries
import enactment_purpose
import event_criteria
import acting_authority
import conditional_pairs
import distributed_roles
import local_definitions
import enumerated_tests
import scope_boundaries
import paired_norms
import public_actors
import conditional_routes
import action_checklist
import office_remits
import local_referrals
import event_windows
import consequence_checks
import scoped_acts
import named_offices

PREFIX = '条文补录'
MARKER = re.compile(r'[（(]([一二三四五六七八九十]+)[）)]')
OPEN = re.compile(r'^(?:本条例|本办法|本规定|本规则)自(\d{4})年(\d{1,2})月(\d{1,2})日起施行。$')
ANY = re.compile(r'(?:有下列情形之一|有下列行为之一)[^。；：]{0,80}：$')
BAN = re.compile(r'(?:禁止[^。；：]{0,32}下列行为|不得有下列行为|禁止下列[^。；：]{1,20}行为)：$')
ALL = re.compile(r'(?:应当|必须)(?:同时)?(?:具备|符合|满足)下列条件：$')


# 以下自治区本级档案题头用“人大常务委员会”简称。逐件比对了题录、正文会议说明、
# 同版本已登记的机关全称和原文摘要。仅对核对过的这一份档案展开简称。
CHECKED_OFFICE_ABBREVIATIONS = {
    '2c90e5b96c128b4c016d71edddb02e2d': '066e0d8429825eb3fa2e513794f1b8d10500b77d9ef9a8528d9496f0721e8a8c',
    '2c90e5ba6a291d8f016d7ae9246862d2': '831fc23279f1b9446a0cff63e64ba93d39587774d72bff4aab61b90888478c12',
    '4028abcc61277793016127d63af51537': '6317fdf7708d5ee1bed6fa397a413bf4b95e57b720bfbaf04c47cd21d9f43494',
    'ff8080816eb1afb8016ec9ccb2ec3514': '65b8aeb5c0dcad930f3ea1928d41fecce2fb394e09b79f82ea9e29045f31f2a6',
    'ff80808174bf92f1017511c4f97e2b32': '8380613c34f45f9fb8caf62d1e361fa624c4f80fd6f8c5a6d06074eb86928992',
    'ff80808175265dd40175ffbf9d3828fa': '816734edb4f43364c29585645863f8eadcab5b9b3a7caf0a03ef6c65d15080f5',
    'ff8081817b38af50017b39bb2a9f0345': '68f8432500a16fb561c74fa041e6f0f8ea40673a82e0c089ceed95e87113e7d1',
    'ff8081818225750b0182a092458479e0': '18f8461720ba3a16c19c0c5477b9e0638d06cbb6ab70251a3f5c748d14ed42a4',
    'ff8081818e750bc6018ec1c33f350c0d': '3ee2b53d06a767562912ec3add35932ee43953f940cb856ed846a387b3353bec',
}


# 题录中的批准机关与正文通过机关不一致。保留原档路径和 ID，按正文把条号列入自治州。
PARKING_ID = 'ff8081818c0fb653018c13e9f7b70da7'
PARKING_CITY = '博尔塔拉蒙古自治州'


def registry_city(province, city, title, uid):
    if uid != PARKING_ID:
        return city
    if (province != '新疆维吾尔自治区' or city != province or
            title != '博尔塔拉蒙古自治州城市机动车停车场管理条例'):
        raise ValueError((uid, '停车场条例题录变化，请重新核对制定地区'))
    return PARKING_CITY



@lru_cache(maxsize=64)
def read_law(p, c, title, uid, total):
    location = p if uid == PARKING_ID and c == PARKING_CITY else c
    data = dest(p, location, title).read_bytes()
    if id_of(data) != uid:
        raise ValueError((title, '国家库版本不一致'))
    raw = data.decode()
    header = re.search(r'^office: "([^"]+)"', raw, re.M)
    if not header:
        raise ValueError(title)
    office = header[1].strip().replace('人大常委会', '人民代表大会常务委员会')
    # 部分档案将“人民代表大会常务委员会”写为“人大常务委员会”。
    # 只对照该地的题录、原文标题及同一地区会议通过说明，不改档案和制定地区。
    if office == c+'人大常务委员会':
        head = re.sub(r'[\s*#>\u200b\ufeff]', '', raw.split('---', 2)[-1]).split('第一条')[0][:1800]
        meeting = re.escape(c) + (r'第?[一二三四五六七八九十]+届(?:人民代表大会常务委员会|人民代表大会常委会|人大常委会)'
                                  r'第[一二三四五六七八九十]+次会议(?:审议|表决)?通过')
        if head.startswith(re.sub(r'\s', '', title)) and re.search(meeting, head):
            office = c+'人民代表大会常务委员会'
        elif (p == c and title.startswith(c) and head.startswith(re.sub(r'\s', '', title))
              and '会议' in head and CHECKED_OFFICE_ABBREVIATIONS.get(uid) == hashlib.sha256(data).hexdigest()):
            office = c+'人民代表大会常务委员会'
        # 此份广西档案的题头和正文没有会议说明。以同一国家库版本的原文哈希、
        # 题头的机关简称和已登记的第八、十三条所属机关全称核对，仅展开本件简称。
        elif (p == c == '广西壮族自治区' and total == 29
              and title == '广西壮族自治区实施《中华人民共和国集会游行示威法》办法'
              and uid == '4028abcc61277793016127f233853202'
              and hashlib.sha256(data).hexdigest() == '9e0ee27359102a4cd1d55a105d6e95e34fcf8dc35fa4f180dd878004b2e86dcc'):
            office = c+'人民代表大会常务委员会'
    if uid == PARKING_ID and c == PARKING_CITY:
        heading = re.sub(r'[\s#>*]', '', raw.split('---', 2)[-1].split('第一条')[0])
        adopted = '2023年8月31日博尔塔拉蒙古自治州第十五届人民代表大会常务委员会第十一次会议通过'
        approved = '2023年9月28日新疆维吾尔自治区第十四届人民代表大会常务委员会第五次会议批准'
        if (registry_city(p, p, title, uid) != c or total != 29 or
                office != p + '人大常务委员会' or not heading.startswith(title) or
                adopted + approved not in heading or
                hashlib.sha256(data).hexdigest() != '1b0a03514652a445abde152051f558e30289f39dd845e791656b65042c550535'):
            raise ValueError((uid, '通过、批准或存档内容有变'))
        office = c + '人民代表大会常务委员会'

    marks = list(LABEL.finditer(raw))
    if not total or [ORDERED.get(''.join(x[1].split())) for x in marks] != list(range(1,total+1)):
        raise ValueError((title, '条号不连续'))
    return office, raw, marks


def article(raw, marks, k):
    start, end = marks[k-1].end(), marks[k].start() if k<len(marks) else len(raw)
    block = re.split(r'(?m)^[\s#>*]*第[零一二三四五六七八九十百]+[编章节]',raw[start:end])[0]
    lines = [s.strip(' \t\u3000\ufeff\u200b#>*') for s in block.splitlines()]
    return '第'+cn(k)+'条　'+'\n'.join(filter(None,lines))



# 末条仅取第一个明确的起算事件或年月日，不合并旧法废止及条后说明。
START_EVENTS={'公布之日':'公布起施行','发布之日':'发布起施行','通过之日':'通过起施行',
              '颁布之日':'颁布起施行','颁发之日':'颁发起施行','批准之日':'批准起施行'}
START_LABELS={v:k for k,v in START_EVENTS.items()}
def local_start(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    match=re.match(r'本(?:条例|办法|规定|规则|决定|细则|实施办法|实施细则|守则|准则|议事规则|规程|决议|自治条例|章程)(?:自|从)([^。；，,;]{3,25})起(?:施行|实施|执行|生效)[。，,；;]',body)
    if not match:return
    q,stamp=match[0],match[1]
    if stamp in START_EVENTS:return [START_EVENTS[stamp],q,[]]
    digits=str.maketrans('〇○ＯOОo零一二三四五六七八九','0000000123456789')
    decoded=stamp.translate(digits)
    val=re.fullmatch(r'([0-9]{4})年([0-9十]{1,3})月([0-9十]{1,3})日',decoded)
    if not val:return
    def parse_small(s):
        if s.isdigit():return int(s)
        if not re.fullmatch('[1-3]?十[1-9]?',s):raise ValueError(s)
        tens,units=s.split('十')
        return 10*int(tens or 1)+int(units or 0)
    try:
        d=date(int(val[1]),parse_small(val[2]),parse_small(val[3]))
    except ValueError:return
    if 1900<=d.year<=2100:return ['原文指定施行日',q,[int(d.strftime('%Y%m%d'))]]

def direct_calendar_start(text):
    """仅末条明示的日期或公布事件。不从题录倒推，也不默改缺字或疑似 OCR 日期。"""
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    head=r'本(?:条例|办法|规定|选举办法|规则|决定|实施办法|自治条例|议事规则|实施细则|《办法》)(?:（原称《[^。；，》]{1,52}》）)?'
    issuer=r'(?:市人大常委会|市人民代表大会常务委员会)'
    event=re.match(head+r'自'+issuer+r'?公布之日起(?:施行|实行|实施)(?:[。，；]|$)',body)
    if event:return ['公布起施行',event[0],[]]
    m=re.match(head+r'(?:经[\u4e00-\u9fff]{2,13}人民代表大会常务委员会(?:修订|批准后?)，?)?(?:自|从|于|由)([0-9０-９]{4})年([0-9０-９]{1,2})月([0-9０-９]{1,2})日(?:起|开始)?(?:施行|实施|执行|生效|实行)(?:[。，,；;]|$)',body)
    if not m:return
    try: d=date(*map(int,m.groups()))
    except ValueError:return
    if 1900<=d.year<=2100:return ['原文指定施行日',m[0],[int(d.strftime('%Y%m%d'))]]


def headed_start(text):
    # 只处理完整、明示的起算句。去掉独立的条目小标题和 Markdown 星号，不以题录补字。
    src = re.sub(r'[\s\u200b\ufeff]', '', text.split('　',1)[1])
    bare = re.sub(r'^(?:〔施行(?:日期|时间)〕|\*\*)', '', src, count=1)
    if bare != src:
        return local_start('　'+bare) or direct_calendar_start('　'+bare)
    if bare == '本办法自通过之日起实行。':
        return ['通过起施行',bare,[]]
    if bare == '本规定自1981年１月１日起与中华人民共和国婚姻法同时施行。':
        return ['原文指定施行日',bare,[19810101]]


def printed_start(text):
    """末条中明确印出的日期。兼容全角数字、末句没有句号以及起算句省略“自”的版式。"""
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    m=re.match(r'本(?:条例|办法|规定|规则|决定|细则|实施办法|实施细则|守则|准则|议事规则|规程|决议|自治条例|章程)(?:自|从|于)?(?:公布之日[（(])?([0-9０-９]{4})年([0-9０-９]{1,2})月([0-9０-９]{1,2})日[）)]?起(?:施行|实施|执行|生效)(?:[。，,；;]|$)',body)
    if not m:return
    if ('公布之日' in m[0]) != bool(re.search('[）)]',m[0])):return
    try:
        start=date(*map(int,m.groups()))
    except ValueError:return
    if 1900<=start.year<=2100:return ['原文指定施行日',m[0],[int(start.strftime('%Y%m%d'))]]


def commencement_fragment(text):
    """只翻译末条首句的起算条件。修订时间与原始起算日期可以不同。"""
    body = text.split('　', 1)[1]
    first = re.sub(r'[\s\u200b\ufeff]', '', body.partition('。')[0]) + '。'
    if '。' not in body:
        return
    match = re.fullmatch(r'本(?:条例|办法|规定|规则|决定|细则|实施办法)自(公布之日|[0-9]{4}年[0-9]{1,2}月[0-9]{1,2}日)起(?:施行|实施)。', first)
    if not match:
        return
    if match[1] == '公布之日':
        return ['公布起施行', first, []]
    try:
        d = date(*map(int, re.findall(r'[0-9]+', match[1])))
    except ValueError:
        return
    if d.year >= 1900:
        return ['原文指定施行日', first, [int(d.strftime('%Y%m%d'))]]


def choose(text, eff, last):
    body = text.split('　',1)[1]
    plain = re.sub(r'[\s\u200b\ufeff]', '', body)
    if not plain.endswith('。') or len(plain)>1250 or any(w in body for w in ['/-','-/','http','```','\ufffd']):
        return
    if last:
        m = OPEN.fullmatch(plain)
        if m and eff and date(*map(int,m.groups())).isoformat()==eff:
            return ['施行日',plain,[int(eff.replace('-',''))]]
        return
    marks = list(MARKER.finditer(plain))
    if 2<=len(marks)<=12 and [ORDERED.get(m[1]) for m in marks]==list(range(1,len(marks)+1)):
        head = plain[:marks[0].start()]
        first = re.split(r'[。；]', head)[-1]
        if (head.count('：')==1 and not re.search(r'除外|另有规定|但是|下列条件之一',plain)
                and all(plain[m.start()-1]=='；' for m in marks[1:])
                and plain[marks[0].end():].count('。')==1):
            for kind, pattern in [('禁止行为',BAN),('任一情形',ANY),('全部条件',ALL)]:
                if pattern.search(first):
                    return [kind,first.strip('*'),[len(marks)]]
    for m in FINE.finditer(plain):
        lo, hi = value(m[1]), value(m[2])
        if 0<lo<hi<=10**9 and plain.count(m[0])==1:
            return ['罚款区间',m[0],[lo,hi]]
    for m in DAYS.finditer(plain):
        days = value(m[1])
        if not 1<=days<=365:
            continue
        before = plain[:m.start()]
        anchor = ANCHOR.search(before)
        if anchor and ('之日起' in anchor[0][:-3] or '届满前' in anchor[0]):
            continue
        if not anchor and not before.endswith(('之日起','之日后','后','后的','日起的','应当在','应在','并在','应当于','并于')):
            continue
        q = (anchor[0] if anchor else '')+m[0]
        if plain.count(q)==1:
            return ['工作日' if m[2] else '日',q,[days]]


INTRO = '''import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

'''


def render(tag, kind, vals):
    f = 'check_' + tag
    th = 'rule_' + tag
    if kind in START_LABELS:
        event={'公布起施行':'published','发布起施行':'released','通过起施行':'adopted','颁布起施行':'promulgated','颁发起施行':'issued','批准起施行':'approved'}[kind]
        return f"""def {f} ({event} day : Nat) := reached {event} day
theorem {th} ({event} d later : Nat) (h : {f} {event} d) (le : d ≤ later) :
    {f} {event} later := reached_later h le
example : ¬ {f} 20240229 20240228 := by
  unfold {f} reached
  decide
example : {f} 20240229 20240229 ∧ {f} 20240229 20240301 := by
  unfold {f} reached
  decide"""
    if kind in ('施行日', '原文指定施行日'):
        start, = vals
        prev = (date(start//10000, start//100%100, start%100)-timedelta(days=1)).strftime('%Y%m%d')
        return f'''def {f} := reached {start}
theorem {th} (d : Nat) (h : {f} d) (later : Nat) (le : d ≤ later) :
    {f} later := reached_later h le
example : ¬ {f} {prev} ∧ {f} {start} := by
  unfold {f} reached
  decide'''
    if kind == '罚款区间':
        lo, hi = (v*100 for v in vals)
        return f'''def {f} := inBand {lo} {hi}
theorem {th} (fen : Nat) :
    {f} fen = true ↔ {lo} ≤ fen ∧ fen - {lo} ≤ {hi-lo} :=
  offset_iff {lo} {hi} fen (by decide)
example : ({f} {lo-1}, {f} {lo}, {f} {hi}, {f} {hi+1}) =
    (false, true, true, false) := by decide'''
    n, = vals
    if kind in ('日','工作日'):
        unit, wrong = ('.day','.workday') if kind=='日' else ('.workday','.day')
        return f'''def {f} := remaining {unit} {n}
theorem {th} (used : Nat) :
    (∃ r : Int, {f} {unit} used = some r ∧ 0 ≤ r) ↔ used ≤ {n} :=
  remaining_iff {unit} {n} used
example : ({f} {unit} {n-1}, {f} {unit} {n}, {f} {unit} {n+1}, {f} {wrong} {n}) =
    (some 1, some 0, some (-1), none) := by decide'''
    if kind not in ('任一情形','禁止行为','全部条件') or not 2<=n<=12:
        raise ValueError(kind)
    all_of = kind=='全部条件'
    xs = ['x'+str(i) for i in range(1,n+1)]
    params = ' '.join(xs)
    expr = (' && ' if all_of else ' || ').join(xs)
    target = 'true' if all_of else 'false'
    claim = ' ∧ '.join(x+' = '+target for x in xs)
    first = ' '.join([target]*n)
    last = ' '.join([target]*(n-1)+['false' if all_of else 'true'])
    leading = ' '.join(['false' if all_of else 'true']+[target]*(n-1))
    assoc = ', and_assoc' if n > 2 else ''
    expected = 'true, false, false' if all_of else 'false, true, true'
    return f'''def {f} ({params} : Bool) : Bool := {expr}
theorem {th} ({params} : Bool) :
    {f} {params} = {target} ↔ {claim} := by
  simp [{f}{assoc}]
example : ({f} {first}, {f} {last}, {f} {leading}) =
    ({expected}) := by decide'''


def family(kind):
    if kind in named_offices.KINDS:
        return named_offices
    if kind in scoped_acts.KINDS:
        return scoped_acts
    if kind in consequence_checks.KINDS:
        return consequence_checks
    if kind in event_windows.KINDS:
        return event_windows
    if kind in local_referrals.KINDS:
        return local_referrals
    if kind in office_remits.KINDS:
        return office_remits
    if kind in action_checklist.KINDS:
        return action_checklist
    if kind in conditional_routes.KINDS:
        return conditional_routes
    if kind in public_actors.KINDS:
        return public_actors
    if kind in paired_norms.KINDS:
        return paired_norms
    if kind in scope_boundaries.KINDS:
        return scope_boundaries
    if kind in enumerated_tests.KINDS:
        return enumerated_tests
    if kind in local_definitions.KINDS:
        return local_definitions
    if kind in distributed_roles.KINDS:
        return distributed_roles
    if kind in conditional_pairs.KINDS:
        return conditional_pairs
    if kind in acting_authority.KINDS:
        return acting_authority
    if kind in event_criteria.KINDS:
        return event_criteria
    if kind in enactment_purpose.KINDS:
        return enactment_purpose
    if kind in budget_entries.KINDS:
        return budget_entries
    if kind in creation_records.KINDS:
        return creation_records
    if kind in linked_acts.KINDS:
        return linked_acts
    if kind in paired_choices.KINDS:
        return paired_choices
    if kind in measure_limits.KINDS:
        return measure_limits
    if kind in referral_steps.KINDS:
        return referral_steps
    if kind in stated_exceptions.KINDS:
        return stated_exceptions
    if kind in open_sessions.KINDS:
        return open_sessions
    if kind in annual_events.KINDS:
        return annual_events
    if kind in record_order.KINDS:
        return record_order
    if kind in principle_records.KINDS:
        return principle_records
    if kind in joint_signatures.KINDS:
        return joint_signatures
    if kind in basis_actions.KINDS:
        return basis_actions
    if kind in version_terms.KINDS:
        return version_terms
    if kind in duty_evidence.KINDS:
        return duty_evidence
    if kind in handling_stages.KINDS:
        return handling_stages
    if kind in fallback_routes.KINDS:
        return fallback_routes
    if kind in policy_measures.KINDS:
        return policy_measures
    if kind in twin_clauses.KINDS:
        return twin_clauses
    if kind in cited_triggers.KINDS:
        return cited_triggers
    if kind in ban_records.KINDS:
        return ban_records
    if kind in qualified_conduct.KINDS:
        return qualified_conduct
    if kind in option_routes.KINDS:
        return option_routes
    if kind in mandate_checks.KINDS:
        return mandate_checks
    if kind in concordance.KINDS:
        return concordance
    if kind in action_rows.KINDS:
        return action_rows
    if kind in mixed_conduct.KINDS:
        return mixed_conduct
    if kind in referenced_acts.KINDS:
        return referenced_acts
    if kind in item_reviews.KINDS:
        return item_reviews
    if kind in term_cases.KINDS:
        return term_cases
    if kind in record_sets.KINDS:
        return record_sets
    if kind in listed_methods.KINDS:
        return listed_methods
    if kind in correction_orders.KINDS:
        return correction_orders
    if kind in linked_duties.KINDS:
        return linked_duties
    if kind in disciplinary_roles.KINDS:
        return disciplinary_roles
    if kind in express_exceptions.KINDS:
        return express_exceptions
    if kind in application_routes.KINDS:
        return application_routes
    if kind in office_mandates.KINDS:
        return office_mandates
    if kind in drafting_context.KINDS:
        return drafting_context
    if kind in occasion_rules.KINDS:
        return occasion_rules
    if kind in case_roles.KINDS:
        return case_roles
    if kind in external_choices.KINDS:
        return external_choices
    if kind in numbered_reviews.KINDS:
        return numbered_reviews
    if kind in filing_routes.KINDS:
        return filing_routes
    if kind in paired_principles.KINDS:
        return paired_principles
    if kind in qualified_events.KINDS:
        return qualified_events
    if kind in joint_offices.KINDS:
        return joint_offices
    if kind in action_basis.KINDS:
        return action_basis
    if kind in defined_subjects.KINDS:
        return defined_subjects
    if kind in local_regimes.KINDS:
        return local_regimes
    if kind in stated_aims.KINDS:
        return stated_aims
    if kind in event_clauses.KINDS:
        return event_clauses
    if kind in no_unilateral.KINDS:
        return no_unilateral
    if kind in district_remit.KINDS:
        return district_remit
    if kind in action_records.KINDS:
        return action_records
    if kind in office_options.KINDS:
        return office_options
    if kind in assigned_offices.KINDS:
        return assigned_offices
    if kind in policy_terms.KINDS:
        return policy_terms
    if kind in stated_procedure.KINDS:
        return stated_procedure
    if kind in action_qualifiers.KINDS:
        return action_qualifiers
    if kind in first_two_items.KINDS:
        return first_two_items
    if kind in joint_steps.KINDS:
        return joint_steps
    if kind in guiding_principles.KINDS:
        return guiding_principles
    if kind in written_steps.KINDS:
        return written_steps
    if kind in minimum_frequency.KINDS:
        return minimum_frequency
    if kind in parallel_works.KINDS:
        return parallel_works
    if kind in express_basis.KINDS:
        return express_basis
    if kind in public_clauses.KINDS:
        return public_clauses
    if kind in choice_routes.KINDS:
        return choice_routes
    if kind in cited_requirements.KINDS:
        return cited_requirements
    if kind in agenda_entry.KINDS:
        return agenda_entry
    if kind in territorial_branches.KINDS:
        return territorial_branches
    if kind in separate_clauses.KINDS:
        return separate_clauses
    if kind in commendations.KINDS:
        return commendations
    if kind in government_levels.KINDS:
        return government_levels
    if kind in meeting_terms.KINDS:
        return meeting_terms
    if kind in after_approval.KINDS:
        return after_approval
    if kind in coordination.KINDS:
        return coordination
    if kind in numbered_items.KINDS:
        return numbered_items
    if kind in alternatives.KINDS:
        return alternatives
    if kind in deliberation.KINDS:
        return deliberation
    if kind in report_rights.KINDS:
        return report_rights
    if kind in withdrawals.KINDS:
        return withdrawals
    if kind in conformity.KINDS:
        return conformity
    if kind in circumstances.KINDS:
        return circumstances
    if kind in majorities.KINDS:
        return majorities
    if kind in clearances.KINDS:
        return clearances
    if kind in accountability.KINDS:
        return accountability
    if kind in cross_references.KINDS:
        return cross_references
    if kind in advance_notices.KINDS:
        return advance_notices
    if kind in discretion.KINDS:
        return discretion
    if kind in documentary.KINDS:
        return documentary
    if kind in recipients.KINDS:
        return recipients
    if kind in participation.KINDS:
        return participation
    if kind in benchmarks.KINDS:
        return benchmarks
    if kind in rectifications.KINDS:
        return rectifications
    if kind in qualifiers.KINDS:
        return qualifiers
    if kind in communications.KINDS:
        return communications
    if kind in linked.KINDS:
        return linked
    if kind in designations.KINDS:
        return designations
    if kind in authorizations.KINDS:
        return authorizations
    if kind in catalogues.KINDS:
        return catalogues
    if kind in policy_scope.KINDS:
        return policy_scope
    if kind in guidance.KINDS:
        return guidance
    if kind in activities.KINDS:
        return activities
    if kind in measures.KINDS:
        return measures
    if kind in directions.KINDS:
        return directions
    if kind in standards.KINDS:
        return standards
    if kind in restrictions.KINDS:
        return restrictions
    if kind in procedure.KINDS:
        return procedure
    if kind in joint_tasks.KINDS:
        return joint_tasks
    if kind in referrals.KINDS:
        return referrals
    if kind in permissions.KINDS:
        return permissions
    if kind in mandates.KINDS:
        return mandates
    if kind in reach.KINDS:
        return reach
    if kind in branches.KINDS:
        return branches
    if kind in conditional.KINDS:
        return conditional
    if kind in criteria.KINDS:
        return criteria
    if kind in owners.KINDS.values():
        return owners
    if kind in limits.KINDS:
        return limits
    return None


def independent_sentences(text):
    # 在原始条号下截取完整句子，不连接不同段落。保留全部限定和列举。
    number, body = text.split('　', 1)
    plain = re.sub(r'[\s\u200b\ufeff]', '', body)
    if re.search(r'另有规定|但是|不在此限|除外|除非|另有约定|其他规定的|有下列|下列情形|依照前款|不适用|前项|不受前款', plain):
        return
    for sentence in plain.split('。')[:-1]:
        sentence = sentence.lstrip('\\\ue004')
        if not 6 <= len(sentence) <= 650 or plain.count(sentence + '。') != 1:
            continue
        if re.search(r'[\ue000-\uf8ff\\]|[（(][一二三四五六七八九十]+[)）]|^第.+[项章节]|前款|前条|以上各款|上述|前述|该款|本款|本条第|前两款|本条规定的|前一款|前面|前项|上款', sentence):
            continue
        if re.match(r'^(?:其|这|该|但|并|或|且|又|还|同时|其中|其他|对上述|由此|上述|在此|为此|因此|以上|以下|同一|依此|如此|对此|属于前|不符合前|违反前|按照前|不属于前|此外)', sentence):
            continue
        yield number + '　' + sentence + '。'


def match_sentence(model, text, record):
    # 只认原文完整句中同一规则解析出的原片段及全部参数。
    if not hasattr(model, 'render_clause'):
        return
    for part in independent_sentences(text):
        if record[1] in part.split('　', 1)[1] and model.select(part) == record:
            return record


# 归档校勘只对列明的版本、条号、哈希和参数有效。
ERRATA_KINDS = {'校勘施行日', '表列距离的并列条件', '罚款的全额上缴与财政层级'}
ARCHIVE_ERRATA = {
    ('4028abcc612777930161283ab0d47a25', 35): (
        'c6c540c0afe5e9b4872bd08e42b856c45315cd17274ad2c66e2e2e07368ab6ca',
        '校勘施行日', [20070201],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。',
        ['https://faolex.fao.org/docs/pdf/chn140583.pdf#page=1', 'https://www.jsrd.gov.cn/qwfb/sjfg/200812/t20081231_1221043.shtml']),
    ('4028abcc612777930161285521ca148a', 34): (
        '25f929ddbff2dbcc0aeb8a04672c9cf0687b1849d302e9854bda46ed046e6ca2',
        '校勘施行日', [19991001],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。',
        ['https://zjdy.zjdafw.gov.cn/zjzb/ZJZB-1999-24-17.pdf#page=1']),
    ('ff80818198a7eafa0198e020498508ef', 51): (
        'c8db7e0c54e83813c87d05be9a120c0e3178184e3bdec795e36e9d94e4cf91ae',
        '校勘施行日', [20251001],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。',
        ['https://www.mct.gov.cn/whzx/qgwhxxlb/zj/202508/t20250804_961558.htm', 'https://zjrb.zjol.com.cn/html/2025-08/02/content_3841511.htm?div=-1']),
    ('ff808081736ba74201744c66b5d40735', 49): (
        '82de14e4b818cdb0c1233d4d6d1bb1a4e942f75080088ede48ec61115b340c2f',
        '校勘施行日', [20070101],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。',
        ['https://www.chinaacc.com/new/63/74/117/2006/11/wa73053514415111600221412-0.htm', 'https://www.lvga.com/fagui/jjl/zbtb/972892.shtml']),
    ('4028abcc61277793016127f69d4036ff', 57): (
        '19908e464d87ffcef9220da59effd783b701edfb2d53377cc246f9232771eb91',
        '校勘施行日', [20150701],
        '归档止于“本条”。按对应通过和批准记录及对照文本第五十七条补核日期。',
        ['https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=59050']),
    ('ff8080816ecb2302016ed499ebb83e34', 32): (
        '3cf9b4558309ebe7ea94913b0ce57b89c056cf820181f26478e03debc070790f',
        '校勘施行日', [20041201],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。',
        ['https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=68492']),
    ('ff8080816ecb2302016ed4d260c94293', 20): (
        'a0c56054fcf01e1bd625588d1b905b872824d3de0cac5b0f0a6b3e517e9c9227',
        '表列距离的并列条件', [],
        '仅译表头及分类关系。水平和垂直条件均需达到。本条表格在档案中有断行，不解读电压标签。适用行、对应工况的实测距离和同一行的三个最低值均由外部核定，使用同一单位。',
        ['https://wb.flk.npc.gov.cn/dfxfg/PDF/b2795ff37b824508a99637e54200c5fe.pdf#page=4']),
    ('4028abcc61277793016127fd82033e83', 47): (
        '713f0039330d62d8449668d3987fcef688b4be73a7c09775e3a066ec30fc0510',
        '校勘施行日', [20100101],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。',
        ['https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=15671', 'https://zyghj.quanzhou.gov.cn/xxgk/zdxxgk/hdsygsggl/202307/W020230728635509422528.pdf#page=8']),
    ('ff80808175265dd40176938f6b721774', 45): (
        '5113623c84bd8310fd2bad65c9a750e299bc179e1b56836a3e8fcda48bd0c028',
        '校勘施行日', [20100101],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。',
        ['https://www.hunan.gov.cn/hnszf/xxgk/yjgl/flfg_1/201301/t20130108_4866588.html', 'https://hunan.gov.cn/hnszf/xxgk/yjgl/flfg_1/201301/t20130108_4866550.html']),
    ('4028abcc6127779301612824981a66dc', 64): (
        '6351e8675f14b7008f5c62aa43d61afb447c243745107ce0ddf1c7f4bccebf19',
        '校勘施行日', [20140901],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。',
        ['https://falvdb.com/law/codex/acts/357247-%E5%9B%9B%E5%B7%9D%E7%9C%81%E3%80%8A%E4%B8%AD%E5%8D%8E%E4%BA%BA%E6%B0%91%E5%85%B1%E5%92%8C%E5%9B%BD%E4%B9%89%E5%8A%A1%E6%95%99%E8%82%B2%E6%B3%95%E3%80%8B%E5%AE%9E%E6%96%BD%E5%8A%9E%E6%B3%95', 'https://www.huibaoshu.com/fagui/177958912662472.html']),
    ('4028abcc612777930161288518ed3d0a', 28): (
        '084826d4ea5998d92c1cde7c575f5e3e6ca43009fcaf45d6863093003aa469c6',
        '校勘施行日', [20000101],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。',
        ['https://www.110.com/fagui/law_402064.html', 'https://www.haolvshi.com.cn/flfgk/2083.html']),
    ('4028abcc61277793016127ce9c300e8a', 37): (
        '602284fffd38e0fa5f82c4c78e764a10ca5c181ca402c16eceafc9d3dc85f0dc',
        '校勘施行日', [20090101],
        '归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。',
        ['https://www.laodongfa.com/stadata/bmgz/7103.html', 'https://falvdb.com/law/codex/acts/340514-%25E8%25B4%25B5%25E5%25B7%259E%25E7%259C%2581%25E4%25BC%2581%25E4%25B8%259A%25E6%25B0%2591%25E4%25B8%25BB%25E7%25AE%25A1%25E7%2590%2586%25E6%259D%25A1%25E4%25BE%258B']),
    ('4028abcc61277793016127e92f6a2887', 20): (
        '65254505f4109f7a5d37429ce2ff89195fc5a570891ec050adfb9d3200df9ea8',
        '罚款的全额上缴与财政层级', [],
        '归档中的“罚敖”按体育主管部门所载文本第二十条对照为罚款。仅在本条罚款成立且金额已知时，检查全部缴同级地方财政的两个条件。',
        ['https://www.sport.gov.cn/gdnps/files/c25525205/25525217.pdf#page=4']),
}


def reviewed_segment(uid, k, title, text, kind, quote, values, tag, render):
    expected, classification, params, note, urls = ARCHIVE_ERRATA[uid, k]
    if (kind != classification or params != values
            or quote != text.split('　', 1)[1].splitlines()[0]
            or hashlib.sha256(text.encode()).hexdigest() != expected):
        raise ValueError((uid, k, '校勘与归档条文不符'))
    cite = '\n'.join('对照材料 ' + url for url in urls)
    original = text.splitlines()[0]
    if kind == '表列距离的并列条件':
        original = '\n'.join(text.splitlines()[:8]) + '\n……'
    segment = f'/- 《{title}》\nhttps://flk.npc.gov.cn/detail?id={uid}\n归档原文节选\n{original}\n{note}\n{cite}\n-/\n'
    label = kind
    if kind == '校勘施行日':
        label = '施行日'
        core = render(tag, label, values)
    elif kind == '罚款的全额上缴与财政层级':
        core = f"""def check_{tag} (fine paid : Nat) (sameLevelLocalTreasury : Bool) : Prop :=
  paid = fine ∧ sameLevelLocalTreasury = true

theorem rule_{tag} (fine paid : Nat) (sameLevelLocalTreasury : Bool) :
    check_{tag} fine paid sameLevelLocalTreasury →
    (paid < fine ∨ sameLevelLocalTreasury = false) → False := by
  rintro ⟨amount, recipient⟩ (short | wrong)
  · exact (Nat.ne_of_lt short) amount
  · simp [recipient] at wrong

example : check_{tag} 100 100 true := by unfold check_{tag}; decide
example : ¬ check_{tag} 100 99 true := by unfold check_{tag}; decide
example : ¬ check_{tag} 100 100 false := by unfold check_{tag}; decide"""
    else:
        # 规定表列的第一类植物及其他植物二选一。不给断行的电压标签补数字。
        core = f"""def check_{tag} (firstCategory : Bool)
    (horizontal vertical minHorizontal minListed minOther : Nat) : Prop :=
  minHorizontal ≤ horizontal ∧
  (if firstCategory then minListed else minOther) ≤ vertical

theorem rule_{tag} (listed : Bool) (h v mh ml mo : Nat) :
    check_{tag} listed h v mh ml mo ↔
    mh ≤ h ∧ ((listed = true ∧ ml ≤ v) ∨ (listed = false ∧ mo ≤ v)) := by
  cases listed <;> simp [check_{tag}]

-- 数字仅测试分支，不代表电压行的实际距离。
example : check_{tag} true 10 5 10 5 8 := by unfold check_{tag}; decide
example : ¬ check_{tag} false 10 5 10 5 8 := by unfold check_{tag}; decide
example : check_{tag} false 10 8 10 5 8 := by unfold check_{tag}; decide
example : ¬ check_{tag} true 9 8 10 5 8 := by unfold check_{tag}; decide"""
    return label, segment + core + '\n\n'



# 这些节选只处理规范主体、适用范围和审查结论，不据此推断未节选的事实。
# 校验摘要包括原条文本和整条 JSON 记录，不能将条件移植到其他版本。
SCOPE_DIGESTS = {
    ('4028abcc612777930161280dd4aa4e42', 13): '6ba4ff809cc4ff1da3d495cfa127c6c3bca8b22ca34cd7b7d3c96c552c44f5ae',
    ('ff8081817b39d2f9017b3e9258f106de', 26): '97b36c87e68b1a82931448c85e4c686713c3a02986623ec6fa42dcd4e44094e8',
    ('4028abcc61277793016127f72f6337a7', 23): 'e89035d64e9f8e8bd49869a4fc5cfb76675f221d44dd2dd4958e3b15cee94334',
    ('ff8081819ff541ea01a05acda9da5ccc', 22): '7c45aec1f6dee2599b1f0aea1955d3ce7076f1a6460a12f6772bc96168607b95',
    ('4028abcc61277793016127ffa32440dd', 31): '06aa1dd63036b0359bc1dc637e82cc60cd7e92a392436e8aef76344716e18ea5',
    ('ff808181927f1276019666e2240101f2', 35): '12a9d0879530af1428259b2a4281dc254d0b5e425de85c59ef2a9252f45c8ebc',
    ('ff80808175265dd401762662951f4823', 14): '23eee5ca3a315c509462bf518dc1f44e8eb4083189fa7890b537011ceaa91633',
    ('ff8081818160c15201816122854802d6', 17): 'f7ec49c4884b7a0a0571e709f22eeb708be534198df2bad37ef6caa75eccfe8b',
    ('ff8081818160c15201816122854802d6', 22): '74aed8100d618e3c18d24a2c07f1b43232092d7e4f96c37f0d2e5a25be52a93e',
    ('ff80808175265dd40176939d11351844', 24): '2f13c88f27c4cb1a1c59b60c2ee0f7b35fb706250697756bc07d6b476ded5df0',
    ('ff8080816f21a161016f225200b60429', 16): '9bc74085c8fcf0ac5891747ca24b904d18b69a450c9aa6a58e4916430f8048b8',
    ('ff8080816f21a161016f225200b60429', 17): '621d86cd9fbd9b44ad111cb6be1becc6eaffd3d4261c31a2a2aacc44eb5fac16',
    ('ff808181927f12760192940b6a7d3a87', 14): '6f80a8636dec3c7ddae48a6a6c975dc40376e508078118772edf1e1e232ee958',
    ('ff808181927f12760192940b6a7d3a87', 23): '175a3a2e0c8cfc7199c189339d02c3dde92caa3ae7414c25f04bfca6db9bf4fa',
    ('4028abcc612777930161283a2598798c', 19): '64cfe874c6dd37e1b6676496f955ff9fc97cc6709fff8645a77d08841dc12250',
}


def scope_segment(uid, k, title, text, record, tag):
    ident, number, kind, quote, data = record
    shape, names, context, note = data
    digest = hashlib.sha256((text + '\n' + json.dumps(record, ensure_ascii=False)).encode()).hexdigest()
    if (ident, number) != (uid, k) or SCOPE_DIGESTS.get((uid, k)) != digest:
        raise ValueError((uid, k, '归档或适用范围登记已变更'))
    pos = 0
    for part in quote.split('……'):
        if part:
            pos = text.index(part, pos) + len(part)
    excerpt = '第' + cn(k) + '条（节选）　' + quote
    f = 'check_' + tag
    th = 'rule_' + tag
    header = (f'/- 《{title}》\nhttps://flk.npc.gov.cn/detail?id={uid}\n'
              f'原文节选\n{excerpt}\n{kind}\n{note}\n-/\n')
    if shape == 'enum':
        # 穷举逐一翻转每个决定性事实形成的正反例。
        import itertools
        fields = names.split()
        formula = {
            'warReserve': '(warReserve && (grain || (medicine || (fuel || otherEssential))))',
            'duringTransport': '(duringTransport && ((enclosure || vehicle) && (safetyConfirmed && gradeConfirmed)))',
            'listedCase': '(listedCase || (otherCase && possibleInteraction))',
            'militaryOffice': '((militaryOffice || grassrootsOffice) && (improved && implemented))',
        }[fields[0]]
        if formula.replace('&&', 'AND').replace('||', 'OR').translate(str.maketrans('', '', '()')) != context.translate(str.maketrans('', '', '()')):
            raise ValueError((uid, k, '条件顺序须与登记一致'))
        meaning = re.sub(r'[A-Za-z]+', lambda m: m[0]+' = true', formula).replace('&&', '∧').replace('||', '∨')
        signature = f'({names} : Bool)'
        code = (f'def {f} {signature} : Bool :=\n  {formula}\n\n'
                f'theorem {th} {signature} :\n    {f} {names} = true ↔\n      {meaning} := by\n  simp [{f}]\n')
        # 样例的预期值按每条独立写出，避免复用被测试表达式求值。
        expected = {
            'warReserve': lambda xs: xs[0] and any(xs[1:]),
            'duringTransport': lambda xs: xs[0] and any(xs[1:3]) and all(xs[3:]),
            'listedCase': lambda xs: xs[0] or all(xs[1:]),
            'militaryOffice': lambda xs: any(xs[:2]) and all(xs[2:]),
        }[fields[0]]
        tests = {}
        for j in range(len(fields)):
            for xs in itertools.product([False, True], repeat=len(fields)):
                ys = xs[:j] + (not xs[j],) + xs[j+1:]
                if expected(xs) and not expected(ys):
                    tests[xs] = True
                    tests[ys] = False
                    break
            else:
                raise ValueError((uid, k, fields[j]))
        examples = [(' '.join(str(x).lower() for x in xs), str(y).lower()) for xs,y in tests.items()]
    elif shape == 'dual':
        a, b = names.split()
        x, y = context.split()
        sig = f'({names} : Bool) ({context} : Option Bool)'
        code = f"""-- none 表示结论缺失。false 只表示未证成本项，不能推出违法。
def {f} {sig} : Bool :=
  ({a} || {b}) && ((!{a} || ({x} == some true)) && (!{b} || ({y} == some true)))

theorem {th} {sig} :
    {f} {names} {context} = true ↔
      ({a} = true ∨ {b} = true) ∧
      ({a} = false ∨ {x} = some true) ∧
      ({b} = false ∨ {y} = some true) := by
  simp [{f}]
"""
        examples = [('true false (some true) none','true'),('false true none (some true)','true'),
                    ('true true (some true) (some true)','true'),('true true (some true) none','false'),
                    ('true true (some false) (some true)','false'),('false false none none','false')]
    elif shape == 'ref':
        fields = names.split()
        subject = ' || '.join(fields)
        covers = ' ∨ '.join(x+' = true' for x in fields)
        sig = f'({names} : Bool) ({context} : Nat) (basis : Option Nat) (finding : Option Bool)'
        code = f"""-- 编号仅用于比对同一依据。none 表示没有提供记录，false 仅表示未证成。
def {f} {sig} : Bool :=
  ({subject}) && ((basis == some {context}) && (finding == some true))

theorem {th} {sig} :
    {f} {names} {context} basis finding = true ↔
      ({covers}) ∧ basis = some {context} ∧ finding = some true := by
  simp [{f}]
"""
        first = 'true' if len(fields) == 1 else 'true false'
        examples = [(first+' 3 (some 3) (some true)','true'),(first+' 3 (some 4) (some true)','false'),
                    (first+' 3 none (some true)','false'),(first+' 3 (some 3) none','false'),
                    (first+' 3 (some 3) (some false)','false'),(' '.join(['false']*len(fields))+' 3 (some 3) (some true)','false')]
        if len(fields) == 2:
            examples.append(('false true 3 (some 3) (some true)','true'))
    elif shape == 'branches':
        code = f"""def {f} (covered township town subdistrict enterprise : Bool) : Bool × Bool :=
  (covered && (township || (town || subdistrict)), covered && enterprise)

theorem {th} (covered township town subdistrict enterprise : Bool) :
    let result := {f} covered township town subdistrict enterprise
    (result.1 = true ↔ covered = true ∧ (township = true ∨ town = true ∨ subdistrict = true)) ∧
    (result.2 = true ↔ covered = true ∧ enterprise = true) := by
  simp [{f}]
"""
        examples = [('true true false false false','(true, false)'),('true false true false false','(true, false)'),
                    ('true false false true false','(true, false)'),('true false false false true','(false, true)'),
                    ('false true false false true','(false, false)'),('true false false false false','(false, false)')]
    elif shape == 'terms':
        code = f"""inductive Term_{tag} where
  | land | safety
deriving DecidableEq

inductive Area_{tag} where
  | urban | fringe
deriving DecidableEq

-- 仅在已确认属于上述两类的材料中比对概念与地域，两者均须一致。
def {f} (query record : Term_{tag}) (place cited : Area_{tag}) : Bool :=
  decide (query = record ∧ place = cited)

theorem {th} (query record : Term_{tag}) (place cited : Area_{tag}) :
    {f} query record place cited = true ↔ query = record ∧ place = cited := by
  simp [{f}]
"""
        examples = [('.land .land .urban .urban','true'),('.safety .safety .fringe .fringe','true'),
                    ('.land .safety .urban .urban','false'),('.safety .safety .urban .fringe','false')]
    elif shape == 'three':
        code = f"""def {f} (a b c : Option Bool) : Option Bool :=
  if a = some false ∨ b = some false ∨ c = some false then some false
  else if a = some true ∧ b = some true ∧ c = some true then some true
  else none

theorem {th} (a b c : Option Bool) :
    ({f} a b c = some true ↔ a = some true ∧ b = some true ∧ c = some true) ∧
    ({f} a b c = some false ↔ a = some false ∨ b = some false ∨ c = some false) := by
  constructor
  · constructor
    · intro h
      unfold {f} at h
      split at h
      · contradiction
      · split at h
        · assumption
        · contradiction
    · rintro ⟨rfl, rfl, rfl⟩
      decide
  · unfold {f}
    split
    · simp_all
    · split <;> simp_all
"""
        examples = [('(some true) (some true) (some true)','some true'),('(some true) none (some true)','none'),
                    ('none (some false) (some true)','some false'),('(some false) none none','some false'),
                    ('(some true) (some true) (some false)','some false')]
    elif shape == 'local':
        code = f"""-- 仅在两类活动中才需要认定本地发生事实。none 单列为待核。
def {f} (trial research : Bool) (occurredLocally : Option Bool) : Option Bool :=
  if trial || research then occurredLocally.map Bool.not else some false

theorem {th} (trial research : Bool) (occurredLocally : Option Bool) :
    ({f} trial research occurredLocally = some true ↔
      (trial = true ∨ research = true) ∧ occurredLocally = some false) ∧
    ({f} trial research occurredLocally = none ↔
      (trial = true ∨ research = true) ∧ occurredLocally = none) := by
  cases occurredLocally with
  | none => cases trial <;> cases research <;> decide
  | some b => cases b <;> cases trial <;> cases research <;> decide
"""
        examples = [('true false (some false)','some true'),('false true (some false)','some true'),
                    ('true false none','none'),('false false none','some false'),('true true (some true)','some false')]
    else:
        raise ValueError((uid, k, shape))
    for args, answer in examples:
        code += f'example : {f} {args} = {answer} := by decide\n'
    return kind, header + code + '\n'



def generate(file, city, inv, ids, names, out, imports, module):
    records = json.loads(file.read_text())
    # 单一规则族保留原来的文件和行号。多种规则族并存时，各类仍各自校对原文和生成定理。
    if len({family(row[2]) for row in records}) <= 1:
        return _generate_group(file, records, city, inv, ids, names, out, imports, module)
    groups = {}
    for row in records:
        groups.setdefault(row[2], []).append(row)
    path = file.with_suffix('.lean')
    dependencies, parts = set(), []
    for rows in groups.values():
        piece = {}
        _generate_group(file, rows, city, inv, ids, names, piece, imports, module)
        lines = piece[path].splitlines(keepends=True)
        start = 0
        while start < len(lines) and lines[start].startswith('import '):
            dependencies.add(lines[start])
            start += 1
        parts.append((rows, ''.join(lines[start:]), start))

    # 每组在独立的 namespace 块内，open 声明不跨组。合并 import 后修正目录定位。
    code = [''.join(sorted(dependencies))]
    offset = code[0].count('\n')
    for rows, part, removed in parts:
        for uid, k, *_ in rows:
            registry = inv[ids[uid]]['model']
            src, text, label, line = registry[k]
            registry[k] = (src, text, label, line + offset - removed)
        code.append(part)
        offset += part.count('\n')
    out[path] = ''.join(code)


def _generate_group(file, records, city, inv, ids, names, out, imports, module):
    prov = file.parts[1]

    path = file.with_suffix('.lean')
    model = family(records[0][2]) if records else None
    intro = model.INTRO if model else INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.CHAMBER_KINDS for r in records):
        intro = meeting_terms.CHAMBER_INTRO
    if model is consequence_checks and all(r[2] in consequence_checks.TAIL_KINDS | consequence_checks.DECISION_KINDS for r in records):
        intro = consequence_checks.TAIL_INTRO
    if model is conditional_routes and all(r[2] in conditional_routes.STEP_KINDS for r in records):
        intro = conditional_routes.STEP_INTRO
    if model is office_remits and all(r[2] in office_remits.MANDATE_KINDS for r in records):
        intro = office_remits.MANDATE_INTRO
    if model is scoped_acts and all(r[2] in scoped_acts.CLAIM_KINDS for r in records):
        intro = scoped_acts.CLAIM_INTRO
    if model is office_remits and all(r[2] in office_remits.PORTFOLIO_KINDS for r in records):
        intro = office_remits.PORTFOLIO_INTRO
    if model is scoped_acts and all(r[2] in scoped_acts.REQUIREMENT_KINDS for r in records):
        intro = scoped_acts.REQUIREMENT_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.BALLOT_KINDS for r in records):
        intro = meeting_terms.BALLOT_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.APPOINT_KINDS for r in records):
        intro = meeting_terms.APPOINT_INTRO
    if model is scoped_acts and all(r[2] in scoped_acts.RELATION_KINDS for r in records):
        intro = scoped_acts.RELATION_INTRO
    if model is conditional_routes and all(r[2] in conditional_routes.PREREQ_KINDS for r in records):
        intro = conditional_routes.PREREQ_INTRO
    if model is office_remits and all(r[2] in office_remits.LEVEL_KINDS for r in records):
        intro = office_remits.LEVEL_INTRO
    if model is scoped_acts and all(r[2] in scoped_acts.HOLDERS_KINDS for r in records):
        intro = scoped_acts.HOLDERS_INTRO
    if model is local_referrals and all(r[2] in local_referrals.BASIS_KINDS for r in records):
        intro = local_referrals.BASIS_INTRO
    if model is scoped_acts and all(r[2] in scoped_acts.PARTY_KINDS for r in records):
        intro = scoped_acts.PARTY_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.PROCEDURE_KINDS for r in records):
        intro = meeting_terms.PROCEDURE_INTRO
    if model is application_routes and all(r[2] in application_routes.DISTRICT_KINDS for r in records):
        intro = application_routes.DISTRICT_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.LOCAL_LIMIT_KINDS for r in records):
        intro = meeting_terms.LIMIT_INTRO
    if model is local_referrals and all(r[2] in local_referrals.SOURCE_KINDS for r in records):
        intro = local_referrals.SOURCE_INTRO
    if model is office_remits and all(r[2] in office_remits.CONTACT_KINDS for r in records):
        intro = office_remits.CONTACT_INTRO
    if model is office_remits and all(r[2] in office_remits.UNDERTAKING_KINDS for r in records):
        intro = office_remits.UNDERTAKING_INTRO
    if model is office_remits and all(r[2] in office_remits.CLASS_KINDS for r in records):
        intro = office_remits.CLASS_INTRO
    if model is office_remits and all(r[2] in office_remits.LOCAL_TIER_KINDS for r in records):
        intro = office_remits.LOCAL_TIER_INTRO
    if model is local_referrals and all(r[2] in local_referrals.EXTERNAL_KINDS for r in records):
        intro = local_referrals.EXTERNAL_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.CIVIC_KINDS for r in records):
        intro = meeting_terms.CIVIC_INTRO
    if model is office_remits and all(r[2] in office_remits.TRACE_KINDS for r in records):
        intro = office_remits.TRACE_INTRO
    if model is local_referrals and all(r[2] in local_referrals.LEVEL_CHECK_KINDS for r in records):
        intro = local_referrals.LEVEL_CHECK_INTRO
    if model is office_remits and all(r[2] in office_remits.SEAT_KINDS for r in records):
        intro = office_remits.SEAT_INTRO
    if model is policy_measures and all(r[2] in policy_measures.INSTRUMENT_KINDS for r in records):
        intro = policy_measures.INSTRUMENT_INTRO
    if model is application_routes and all(r[2] in application_routes.BOUNDARY_KINDS for r in records):
        intro = application_routes.BOUNDARY_INTRO
    if model is local_referrals and all(r[2] in local_referrals.REFERENCE_KINDS for r in records):
        intro = local_referrals.REFERENCE_INTRO
    if model is assigned_offices and all(r[2] in assigned_offices.LOCAL_PARTY_KINDS for r in records):
        intro = assigned_offices.LOCAL_PARTY_INTRO
    if model is office_remits and all(r[2] in office_remits.PAIR_CHECK_KINDS for r in records):
        intro = office_remits.PAIR_CHECK_INTRO
    if model is assigned_offices and all(r[2] in assigned_offices.DEPT_KINDS for r in records):
        intro = assigned_offices.DEPT_INTRO
    if model is local_referrals and all(r[2] in local_referrals.INTRA_KINDS for r in records):
        intro = local_referrals.INTRA_INTRO
    if model is local_referrals and all(r[2] in local_referrals.REMEDY_KINDS for r in records):
        intro = local_referrals.REMEDY_INTRO
    if model is office_remits and all(r[2] in office_remits.ACTOR_LOCAL_KINDS for r in records):
        intro = office_remits.ACTOR_LOCAL_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.CIVICS_CORE_KINDS for r in records):
        intro = meeting_terms.CIVICS_CORE_INTRO
    if model is local_referrals and all(r[2] in local_referrals.BIND_KINDS for r in records):
        intro = local_referrals.BIND_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.CITY_CASE_KINDS for r in records):
        intro = meeting_terms.CITY_CASE_INTRO
    if model is assigned_offices and all(r[2] in assigned_offices.REL_LOCAL_KINDS for r in records):
        intro = assigned_offices.REL_LOCAL_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.BALLOT_DETAIL_KINDS for r in records):
        intro = meeting_terms.BALLOT_DETAIL_INTRO
    if model is local_referrals and all(r[2] in local_referrals.CITE_LINK_KINDS for r in records):
        intro = local_referrals.CITE_LINK_INTRO
    if model is office_remits and all(r[2] in office_remits.LOCAL_DUTY_KINDS for r in records):
        intro = office_remits.LOCAL_DUTY_INTRO
    if model is assigned_offices and all(r[2] in assigned_offices.PUBLIC_TIER_KINDS for r in records):
        intro = assigned_offices.PUBLIC_TIER_INTRO
    if model is assigned_offices and all(r[2] in assigned_offices.LISTED_BODY_KINDS for r in records):
        intro = assigned_offices.LISTED_BODY_INTRO
    if model is office_remits and all(r[2] in office_remits.GUIDING_ROLE_KINDS for r in records):
        intro = office_remits.GUIDING_ROLE_INTRO
    if model is local_referrals and all(r[2] in local_referrals.EXTERNAL_TEST_KINDS for r in records):
        intro = local_referrals.EXTERNAL_TEST_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.COUNCIL_TEST_KINDS for r in records):
        intro = meeting_terms.COUNCIL_TEST_INTRO
    if model is assigned_offices and all(r[2] in assigned_offices.OFFICE_CAPACITY_KINDS for r in records):
        intro = assigned_offices.OFFICE_CAPACITY_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.LOCAL_RANGE_KINDS for r in records):
        intro = meeting_terms.LOCAL_RANGE_INTRO
    if model is office_remits and all(r[2] in office_remits.EVENT_PAIR_KINDS for r in records):
        intro = office_remits.EVENT_PAIR_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.CIVIC_TRIGGER_KINDS for r in records):
        intro = meeting_terms.CIVIC_TRIGGER_INTRO
    if model is assigned_offices and all(r[2] in assigned_offices.LOCAL_LINK_KINDS for r in records):
        intro = assigned_offices.LOCAL_LINK_INTRO
    if model is office_remits and all(r[2] in office_remits.ACTION_MODE_KINDS for r in records):
        intro = office_remits.ACTION_MODE_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.BARGAIN_KINDS for r in records):
        intro = meeting_terms.BARGAIN_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.PAYMENT_TERM_KINDS for r in records):
        intro = meeting_terms.PAYMENT_TERM_INTRO
    if model is office_remits and all(r[2] in office_remits.LOCAL_EVIDENCE_KINDS for r in records):
        intro = office_remits.LOCAL_EVIDENCE_INTRO
    if model is local_referrals and all(r[2] in local_referrals.DECISION_STEP_KINDS for r in records):
        intro = local_referrals.DECISION_STEP_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.PRICE_SCOPE_KINDS for r in records):
        intro = meeting_terms.PRICE_SCOPE_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.AREA_LIMIT_KINDS for r in records):
        intro = meeting_terms.AREA_LIMIT_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.BALLOT_STEPS_KINDS for r in records):
        intro = meeting_terms.BALLOT_STEPS_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.SUBJECT_PARITY_KINDS for r in records):
        intro = meeting_terms.SUBJECT_PARITY_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.LISTED_CATEGORIES_KINDS for r in records):
        intro = meeting_terms.LISTED_CATEGORIES_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.RECORD_CONDITIONS_KINDS for r in records):
        intro = meeting_terms.RECORD_CONDITIONS_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.REGIONAL_COOP_KINDS for r in records):
        intro = meeting_terms.REGIONAL_COOP_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.WELFARE_TESTS_KINDS for r in records):
        intro = meeting_terms.WELFARE_TESTS_INTRO
    if model is meeting_terms and all(r[2] in meeting_terms.RANGE_AND_TIME_KINDS for r in records):
        intro = meeting_terms.RANGE_AND_TIME_INTRO
    if records and all((r[0], r[1]) in SCOPE_DIGESTS for r in records):
        intro = ('import Std\n\n/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。\n'
                 '省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/\n\n'
                 'namespace LocalLaw.Supplement\n\n')
    code = [intro]
    line = intro.count('\n')+1
    if not records:
        raise ValueError(file)
    for uid, k, kind, quote, values in records:
        authority, title = ids[uid]
        law = inv[authority,title]
        if city!=authority or k in law['model'] or not 1<=k<=law['n']:
            raise ValueError((uid,k,'重复条号或地区不符'))
        office, raw, marks = read_law(prov,city,title,uid,law['n'])
        if office not in (city+'人民代表大会',city+'人民代表大会常务委员会'):
            raise ValueError((uid,office))
        text = article(raw,marks,k)
        if family(kind) is not model:
            raise ValueError((file,'不同类别的模型需分卷保存'))
        if kind in ERRATA_KINDS or (uid, k) in SCOPE_DIGESTS:
            tag = hashlib.sha256(uid.encode()).hexdigest()[:12]+'_'+str(k)
            name = 'LocalLaw.Supplement.rule_'+tag
            if name in names:
                raise ValueError(name)
            if (uid, k) in SCOPE_DIGESTS:
                label, segment = scope_segment(uid, k, title, text, [uid, k, kind, quote, values], tag)
            else:
                label, segment = reviewed_segment(uid, k, title, text, kind, quote, values, tag, render)
            names.add(name)
            law['model'][k] = (path,text,label,line)
            code.append(segment)
            line += segment.count('\n')
            continue
        if kind in START_LABELS or kind == '原文指定施行日':
            found = (commencement_fragment(text) or local_start(text) or printed_start(text) or direct_calendar_start(text) or headed_start(text)) if k == len(marks) else None
        elif model is scoped_acts and kind in scoped_acts.ADMIN_KINDS:
            found = scoped_acts.admin_select(independent_sentences(text))
        elif model is office_remits and kind in office_remits.PUBLIC_KINDS:
            found = office_remits.public_select(independent_sentences(text))
        elif model is enactment_purpose and kind == enactment_purpose.COMPOUND:
            found = enactment_purpose.compound_select(text)
        elif model is scoped_acts and kind in scoped_acts.SUBJECT_KINDS:
            found = scoped_acts.topic_select(independent_sentences(text))
        elif model is scoped_acts and kind in scoped_acts.LEAD_KINDS:
            found = scoped_acts.lead_select(text)
        elif model is enumerated_tests and kind in enumerated_tests.GROUP_KINDS:
            found = enumerated_tests.group_select(text)
        elif model is consequence_checks and kind in consequence_checks.BRANCH_KINDS:
            found = consequence_checks.response_select(text)
        elif model is policy_measures and kind in policy_measures.LOCAL_KINDS:
            found = policy_measures.local_select(text)
        elif model is conditional_routes and kind in conditional_routes.CASE_KINDS:
            found = conditional_routes.case_select(text)
        elif model is office_remits and kind in office_remits.OFFICE_KINDS:
            found = office_remits.designated_select(text)
        elif model is first_two_items and kind in first_two_items.ITEM_KINDS:
            found = first_two_items.pair_select(text)
        elif model is scoped_acts and kind in scoped_acts.UNIT_KINDS:
            found = scoped_acts.unit_select(text)
        elif model is paired_norms and kind in paired_norms.DUAL_KINDS:
            found = paired_norms.dual_select(text)
        elif model is enactment_purpose and kind in enactment_purpose.GOAL_KINDS:
            found = enactment_purpose.policy_goal_select(text)
        elif model is application_routes and kind in application_routes.ROUTE_KINDS:
            found = application_routes.route_select(text)
        elif model is first_two_items and kind in first_two_items.CONTEXT_KINDS:
            found = first_two_items.context_select(text)
        elif model is scoped_acts and kind in scoped_acts.GROUP_ACT_KINDS:
            found = scoped_acts.group_act_select(text)
        elif model is consequence_checks and kind in consequence_checks.RESULT_KINDS:
            found = consequence_checks.result_select(text)
        elif model is duty_evidence and kind in duty_evidence.FRAME_KINDS:
            found = duty_evidence.frame_select(text)
        elif model is local_definitions and kind in local_definitions.LOCAL_TERM_KINDS:
            found = local_definitions.local_term_select(text)
        elif model is conditional_routes and kind in conditional_routes.FRAME_ROUTE_KINDS:
            found = conditional_routes.frame_route_select(text)
        elif model is item_reviews and kind in item_reviews.FIRST_KINDS:
            found = item_reviews.first_item_select(text)
        elif model is office_remits and kind in office_remits.OFFICIAL_KINDS:
            found = office_remits.official_select(text)
        elif model is paired_norms and kind in paired_norms.LINK_KINDS:
            found = paired_norms.linked_select(text)
        elif model is scoped_acts and kind in scoped_acts.CLAUSE_KINDS:
            found = scoped_acts.clause_select(text)
        elif model is policy_measures and kind in policy_measures.IMPLEMENT_KINDS:
            found = policy_measures.implementation_select(text)
        elif model is basis_actions and kind in basis_actions.ENACT_KINDS:
            found = basis_actions.enact_select(text)
        elif model is duty_evidence and kind in duty_evidence.SHORT_KINDS:
            found = duty_evidence.short_select(text)
        elif model is scoped_acts and kind in scoped_acts.INITIAL_KINDS:
            found = scoped_acts.initial_select(text)
        elif model is conditional_routes and kind in conditional_routes.PROCEDURAL_KINDS:
            found = conditional_routes.procedural_select(text)
        elif model is meeting_terms and kind in meeting_terms.CHAMBER_KINDS:
            found = meeting_terms.chamber_select(text)
        elif model is item_reviews and kind in item_reviews.PART_KINDS:
            found = item_reviews.part_select(text)
        elif model is conditional_routes and kind in conditional_routes.ALLOCATION_KINDS:
            found = conditional_routes.allocation_select(text)
        elif model is policy_measures and kind in policy_measures.DIRECT_KINDS:
            found = policy_measures.direct_select(text)
        elif model is consequence_checks and kind in consequence_checks.TAIL_KINDS:
            found = consequence_checks.tail_select(text)
        elif model is scoped_acts and kind in scoped_acts.ENTITLEMENT_KINDS:
            found = scoped_acts.entitlement_select(text)
        elif model is consequence_checks and kind in consequence_checks.DECISION_KINDS:
            found = consequence_checks.decision_select(text)
        elif model is local_definitions and kind in local_definitions.DEFINITION_KINDS:
            found = local_definitions.description_select(text)
        elif model is conditional_routes and kind in conditional_routes.STEP_KINDS:
            found = conditional_routes.step_select(text)
        elif model is office_remits and kind in office_remits.MANDATE_KINDS:
            found = office_remits.mandate_select(text)
        elif model is scoped_acts and kind in scoped_acts.DISTINCT_KINDS:
            found = scoped_acts.distinct_select(text)
        elif model is policy_measures and kind in policy_measures.GUIDE_KINDS:
            found = policy_measures.guide_select(text)
        elif model is local_definitions and kind in local_definitions.GROUP_TERM_KINDS:
            found = local_definitions.group_term_select(text)
        elif model is application_routes and kind in application_routes.SCOPE_KINDS:
            found = application_routes.scope_select(text)
        elif model is scoped_acts and kind in scoped_acts.CLAIM_KINDS:
            found = scoped_acts.claim_select(text)
        elif model is office_remits and kind in office_remits.PORTFOLIO_KINDS:
            found = office_remits.portfolio_select(text)
        elif model is local_referrals and kind in local_referrals.CITE_KINDS:
            found = local_referrals.cite_select(text)
        elif model is scoped_acts and kind in scoped_acts.REQUIREMENT_KINDS:
            found = scoped_acts.requirement_select(text)
        elif model is meeting_terms and kind in meeting_terms.BALLOT_KINDS:
            found = meeting_terms.ballot_select(text)
        elif model is item_reviews and kind in item_reviews.SPECIFIC_KINDS:
            found = item_reviews.specific_select(text)
        elif model is meeting_terms and kind in meeting_terms.APPOINT_KINDS:
            found = meeting_terms.appoint_select(text)
        elif model is scoped_acts and kind in scoped_acts.RELATION_KINDS:
            found = scoped_acts.relation_select(text)
        elif model is conditional_routes and kind in conditional_routes.PREREQ_KINDS:
            found = conditional_routes.prereq_select(text)
        elif model is budget_entries and kind in budget_entries.EXPENSE_KINDS:
            found = budget_entries.expense_select(text)
        elif model is scoped_acts and kind in scoped_acts.PUBLIC_KINDS:
            found = scoped_acts.public_select(text)
        elif model is office_remits and kind in office_remits.ALLOCATION_KINDS:
            found = office_remits.allocation_select(text)
        elif model is enactment_purpose and kind in enactment_purpose.PURPOSE_KINDS:
            found = enactment_purpose.purpose_span_select(text)
        elif model is application_routes and kind in application_routes.DIRECT_KINDS:
            found = application_routes.direct_select(text)
        elif model is local_definitions and kind in local_definitions.GLOSS_KINDS:
            found = local_definitions.gloss_select(text)
        elif model is policy_measures and kind in policy_measures.MEASURE_KINDS:
            found = policy_measures.measure_select(text)
        elif model is principle_records and kind in principle_records.PUBLIC_PRINCIPLE_KINDS:
            found = principle_records.principle_select(text)
        elif model is policy_measures and kind in policy_measures.MECHANISM_KINDS:
            found = policy_measures.mechanism_select(text)
        elif model is office_remits and kind in office_remits.LEVEL_KINDS:
            found = office_remits.level_select(text)
        elif model is scoped_acts and kind in scoped_acts.HOLDERS_KINDS:
            found = scoped_acts.holder_select(text)
        elif model is local_referrals and kind in local_referrals.BASIS_KINDS:
            found = local_referrals.basis_select(text)
        elif model is scoped_acts and kind in scoped_acts.EXACT_KINDS:
            found = scoped_acts.entire_select(text)
        elif model is scoped_acts and kind in scoped_acts.PARTY_KINDS:
            found = scoped_acts.party_select(text)
        elif model is local_definitions and kind in local_definitions.TERM_LIST_KINDS:
            found = local_definitions.term_list_select(text)
        elif model is assigned_offices and kind in assigned_offices.NAMED_ROLE_KINDS:
            found = assigned_offices.named_stage_select(text)
        elif model is cited_triggers and kind in cited_triggers.BRANCH_KINDS:
            found = cited_triggers.branch_select(text)
        elif model is meeting_terms and kind in meeting_terms.PROCEDURE_KINDS:
            found = meeting_terms.proc_select(text)
        elif model is application_routes and kind in application_routes.DISTRICT_KINDS:
            found = application_routes.district_select(text)
        elif model is meeting_terms and kind in meeting_terms.LOCAL_LIMIT_KINDS:
            found = meeting_terms.local_limit_select(text)
        elif model is local_referrals and kind in local_referrals.SOURCE_KINDS:
            found = local_referrals.source_select(text)
        elif model is office_remits and kind in office_remits.CONTACT_KINDS:
            found = office_remits.contact_select(text)
        elif model is office_remits and kind in office_remits.UNDERTAKING_KINDS:
            found = office_remits.undertaking_select(text)
        elif model is office_remits and kind in office_remits.CLASS_KINDS:
            found = office_remits.class_select(text)
        elif model is office_remits and kind in office_remits.LOCAL_TIER_KINDS:
            found = office_remits.local_tier_select(text)
        elif model is local_referrals and kind in local_referrals.EXTERNAL_KINDS:
            found = local_referrals.external_select(text)
        elif model is meeting_terms and kind in meeting_terms.CIVIC_KINDS:
            found = meeting_terms.civic_select(text)
        elif model is office_remits and kind in office_remits.TRACE_KINDS:
            found = office_remits.trace_select(text)
        elif model is local_referrals and kind in local_referrals.LEVEL_CHECK_KINDS:
            found = local_referrals.level_check_select(text)
        elif model is office_remits and kind in office_remits.SEAT_KINDS:
            found = office_remits.seat_select(text)
        elif model is policy_measures and kind in policy_measures.INSTRUMENT_KINDS:
            found = policy_measures.instrument_select(text)
        elif model is application_routes and kind in application_routes.BOUNDARY_KINDS:
            found = application_routes.boundary_select(text)
        elif model is local_referrals and kind in local_referrals.REFERENCE_KINDS:
            found = local_referrals.reference_select(text)
        elif model is assigned_offices and kind in assigned_offices.LOCAL_PARTY_KINDS:
            found = assigned_offices.local_party_select(text)
        elif model is office_remits and kind in office_remits.PAIR_CHECK_KINDS:
            found = office_remits.pair_check_select(text)
        elif model is assigned_offices and kind in assigned_offices.DEPT_KINDS:
            found = assigned_offices.dept_select(text)
        elif model is local_referrals and kind in local_referrals.INTRA_KINDS:
            found = local_referrals.intra_select(text)
        elif model is local_referrals and kind in local_referrals.REMEDY_KINDS:
            found = local_referrals.remedy_select(text)
        elif model is office_remits and kind in office_remits.ACTOR_LOCAL_KINDS:
            found = office_remits.actor_local_select(text)
        elif model is meeting_terms and kind in meeting_terms.CIVICS_CORE_KINDS:
            found = meeting_terms.civics_core_select(text)
        elif model is local_referrals and kind in local_referrals.BIND_KINDS:
            found = local_referrals.bind_select(text)
        elif model is meeting_terms and kind in meeting_terms.CITY_CASE_KINDS:
            found = meeting_terms.city_case_select(text)
        elif model is assigned_offices and kind in assigned_offices.REL_LOCAL_KINDS:
            found = assigned_offices.rel_local_select(text)
        elif model is meeting_terms and kind in meeting_terms.BALLOT_DETAIL_KINDS:
            found = meeting_terms.ballot_detail_select(text)
        elif model is local_referrals and kind in local_referrals.CITE_LINK_KINDS:
            found = local_referrals.cite_link_select(text)
        elif model is office_remits and kind in office_remits.LOCAL_DUTY_KINDS:
            found = office_remits.local_duty_select(text)
        elif model is assigned_offices and kind in assigned_offices.PUBLIC_TIER_KINDS:
            found = assigned_offices.public_tier_select(text)
        elif model is assigned_offices and kind in assigned_offices.LISTED_BODY_KINDS:
            found = assigned_offices.listed_body_select(text)
        elif model is office_remits and kind in office_remits.GUIDING_ROLE_KINDS:
            found = office_remits.guiding_role_select(text)
        elif model is local_referrals and kind in local_referrals.EXTERNAL_TEST_KINDS:
            found = local_referrals.external_test_select(text)
        elif model is meeting_terms and kind in meeting_terms.COUNCIL_TEST_KINDS:
            found = meeting_terms.council_test_select(text)
        elif model is assigned_offices and kind in assigned_offices.OFFICE_CAPACITY_KINDS:
            found = assigned_offices.office_capacity_select(text)
        elif model is meeting_terms and kind in meeting_terms.LOCAL_RANGE_KINDS:
            found = meeting_terms.local_range_select(text)
        elif model is office_remits and kind in office_remits.EVENT_PAIR_KINDS:
            found = office_remits.event_pair_select(text)
        elif model is meeting_terms and kind in meeting_terms.CIVIC_TRIGGER_KINDS:
            found = meeting_terms.civic_trigger_select(text)
        elif model is assigned_offices and kind in assigned_offices.LOCAL_LINK_KINDS:
            found = assigned_offices.local_link_select(text)
        elif model is office_remits and kind in office_remits.ACTION_MODE_KINDS:
            found = office_remits.action_mode_select(text)
        elif model is meeting_terms and kind in meeting_terms.BARGAIN_KINDS:
            found = meeting_terms.bargain_select(text)
        elif model is meeting_terms and kind in meeting_terms.PAYMENT_TERM_KINDS:
            found = meeting_terms.payment_term_select(text)
        elif model is office_remits and kind in office_remits.LOCAL_EVIDENCE_KINDS:
            found = office_remits.local_evidence_select(text)
        elif model is local_referrals and kind in local_referrals.DECISION_STEP_KINDS:
            found = local_referrals.decision_step_select(text)
        elif model is meeting_terms and kind in meeting_terms.PRICE_SCOPE_KINDS:
            found = meeting_terms.price_scope_select(text)
        elif model is meeting_terms and kind in meeting_terms.AREA_LIMIT_KINDS:
            found = meeting_terms.area_limit_select(text)
        elif model is meeting_terms and kind in meeting_terms.BALLOT_STEPS_KINDS:
            found = meeting_terms.ballot_steps_select(text)
        elif model is meeting_terms and kind in meeting_terms.SUBJECT_PARITY_KINDS:
            found = meeting_terms.subject_parity_select(text)
        elif model is meeting_terms and kind in meeting_terms.LISTED_CATEGORIES_KINDS:
            found = meeting_terms.listed_categories_select(text)
        elif model is meeting_terms and kind in meeting_terms.RECORD_CONDITIONS_KINDS:
            found = meeting_terms.record_conditions_select(text)
        elif model is meeting_terms and kind in meeting_terms.REGIONAL_COOP_KINDS:
            found = meeting_terms.regional_coop_select(text)
        elif model is meeting_terms and kind in meeting_terms.WELFARE_TESTS_KINDS:
            found = meeting_terms.welfare_tests_select(text)
        elif model is meeting_terms and kind in meeting_terms.RANGE_AND_TIME_KINDS:
            found = meeting_terms.range_and_time_select(text)
        elif model is criteria:
            found = criteria.select(text,prov,city)
        else:
            found = model.select(text) if model else choose(text,law['eff'],k==len(marks))
        if found is None and model is not None and model is not criteria:
            found = match_sentence(model,text,[kind,quote,values])
        if found != [kind,quote,values]:
            raise ValueError((uid,k,'建模片段与原文不一致'))
        tag = hashlib.sha256(uid.encode()).hexdigest()[:12]+'_'+str(k)
        name = 'LocalLaw.Supplement.rule_'+tag
        if name in names:
            raise ValueError(name)
        names.add(name)
        label = kind if kind not in ('工作日','日') else kind+'数余量'
        if kind in START_LABELS or kind == '原文指定施行日':
            label = '施行日'
            text = '第'+cn(k)+'条（节选）　'+quote
            note = ('公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。' if kind == '公布起施行'
                    else '使用条文明写的起始日期。题录中的修订施行日期可能不同。')
            if kind in START_LABELS and kind!='公布起施行':
                note=f'由调用者提供原文所指的{START_LABELS[kind]}，不以题录中的其他日期替代。示例日期仅用于边界测试。'
            segment = f'/- 《{title}》\nhttps://flk.npc.gov.cn/detail?id={uid}\n原文节选\n{text}\n{note}\n仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。\n-/\n'
            segment += render(tag,kind,values)+'\n\n'
        elif model in (conditional, branches, reach, mandates, permissions, referrals, joint_tasks, procedure, restrictions, standards, directions, measures, activities, guidance, policy_scope, catalogues, authorizations, designations, linked, communications, qualifiers, rectifications, benchmarks, participation, recipients, documentary, discretion, advance_notices, cross_references, accountability, clearances, majorities, circumstances, conformity, withdrawals, report_rights, deliberation, alternatives, numbered_items, coordination, after_approval, meeting_terms, government_levels, commendations, separate_clauses, territorial_branches, agenda_entry, cited_requirements, choice_routes, public_clauses, express_basis, parallel_works, minimum_frequency, written_steps, guiding_principles, joint_steps, first_two_items, action_qualifiers, stated_procedure, policy_terms, assigned_offices, office_options, action_records, district_remit, no_unilateral, event_clauses, stated_aims, local_regimes, defined_subjects, action_basis, joint_offices, qualified_events, paired_principles, filing_routes, numbered_reviews, external_choices, case_roles, occasion_rules, drafting_context, office_mandates, application_routes, express_exceptions, disciplinary_roles, linked_duties, correction_orders, listed_methods, record_sets, term_cases, item_reviews, referenced_acts, mixed_conduct, action_rows, concordance, mandate_checks, option_routes, qualified_conduct, ban_records, cited_triggers, twin_clauses, policy_measures, fallback_routes, handling_stages, duty_evidence, version_terms, basis_actions, joint_signatures, principle_records, record_order, annual_events, open_sessions, stated_exceptions, referral_steps, measure_limits, paired_choices, linked_acts, creation_records, budget_entries, enactment_purpose, event_criteria, acting_authority, conditional_pairs, distributed_roles, local_definitions, enumerated_tests, scope_boundaries, paired_norms, public_actors, conditional_routes, action_checklist, office_remits, local_referrals, event_windows, consequence_checks, scoped_acts, named_offices):
            text = '第'+cn(k)+'条（节选）　'+quote
            segment = f'/- 《{title}》\nhttps://flk.npc.gov.cn/detail?id={uid}\n原文节选\n{text}\n{label}\n-/\n'
            if model is scoped_acts and kind in scoped_acts.SUBJECT_KINDS:
                segment += '-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。\n'
            if model is scoped_acts and kind in scoped_acts.LEAD_KINDS:
                segment += '-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。\n'
            if model is scoped_acts and kind in scoped_acts.UNIT_KINDS|scoped_acts.CLAUSE_KINDS:
                segment += '-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。\n'
            segment += model.render_clause(tag,kind,quote)+'\n\n'
        else:
            segment = f'/- 《{title}》\nhttps://flk.npc.gov.cn/detail?id={uid}\n原文\n{text}\n{label} · 「{quote}」\n-/\n'
            make_code = model.render if model else render
            segment += make_code(tag,kind,values)+'\n\n'
        if segment.count('/-')!=1 or segment.count('-/')!=1:
            raise ValueError((uid,k))
        law['model'][k] = (path,text,label,line)
        code.append(segment)
        line += segment.count('\n')
    out[path] = ''.join(code)+'end LocalLaw.Supplement\n'
    imports.add(module(path))
