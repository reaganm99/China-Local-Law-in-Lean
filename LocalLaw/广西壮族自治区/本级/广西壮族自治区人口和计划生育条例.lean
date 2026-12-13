import LocalLaw.ActionBasis
import LocalLaw.ApplicationRoutes
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.ConditionalRoutes
import LocalLaw.CorrectionOrders
import LocalLaw.Limits
import LocalLaw.LocalRegimes
import LocalLaw.Mandates
import LocalLaw.MixedConduct
import LocalLaw.NamedOffices
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.PolicyTerms
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.RecordOrder
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.StatedAims
import Std

/-
《广西壮族自治区人口和计划生育条例》第27条第二款（2026年9月24日第五次修正）
https://www.gxrd.gov.cn/html/art191908.html
建模范围　符合法律、法规规定生育的夫妻，女方分娩后按一孩、二孩、三孩分别增加产假 60、70、80 天。
孩次由调用者根据适用规则认定，不从本次分娩的婴儿数推算。只计本款增加额，不计国家规定的假期。
none 表示未建模，不能据此认定没有产假。
-/

namespace LocalLaw.«广西壮族自治区».«分档产假»

/- 原文 · 第二十七条（全条）
第二十七条　依法办理结婚登记的夫妻，除享受国家规定的婚假以外，增加婚假十五天。
符合法律、法规规定生育子女的夫妻，女方怀孕期间，男方享受产前检查陪护假五天；分娩后，女方除享受国家规定的生育假期以外，一孩增加产假六十天，二孩增加产假七十天，三孩增加产假八十天，同时给予男方护理假二十五天；夫妻双方在子女零至三周岁期间，每年分别累计享受育儿假十天。
职工享受前两款规定的假期期间的工资、津贴、补贴和奖金，其工作单位不得扣减。
参加生育保险的，产假期间的生育津贴按照生育保险有关规定发放；未参加生育保险的，按照女职工产假前工资的标准由用人单位支付。
建立健全假期用工成本分担机制。
-/
def additionalDays : Nat → Option Nat
  | 1 => some 60
  | 2 => some 70
  | 3 => some 80
  | _ => none

theorem atLeastSeventy (order : Nat) :
    (∃ days, additionalDays order = some days ∧ 70 ≤ days) ↔
      order = 2 ∨ order = 3 := by
  match order with
  | 0 | 1 | 2 | 3 | _ + 4 => simp [additionalDays]

example : additionalDays 2 = some 70 := by decide
example : additionalDays 4 = none := by decide

end LocalLaw.«广西壮族自治区».«分档产假»

/-!
补译采用上述登记版本的条次和内容。归档旧版仅供版本对照。
复核页 https://www.gxrd.gov.cn/html/art191909.html
节选中省略号标记未引录范围。分支条件由调用者据事实提供，未出现的条件、例外和裁量另核。
-/

namespace LocalLaw.«广西壮族自治区».Rev1
open LocalLaw.StatedAims

/- 原文 · 登记版本节选
第一条　为了推动实现适度生育水平，维护公民的合法权益，促进人口长期均衡发展，实现人口与经济、社会、资源、环境协调可持续发展，根据《中华人民共和国人口与计划生育法》，结合本自治区实际，制定本条例。
-/
-- 仅核对节选中的并列立法目的与制定依据。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_1 : Rule :=
  ⟨"推动实现适度生育水平", "维护公民的合法权益", ["促进人口长期均衡发展", "实现人口与经济、社会、资源、环境协调可持续发展"], (some "根据《中华人民共和国人口与计划生育法》"), (some "结合本自治区实际")⟩
theorem rule_544c1fc12115_1 (e : Evidence) :
    review check_544c1fc12115_1 e = .allSupported ↔ aligned check_544c1fc12115_1 e :=
  allSupported_iff check_544c1fc12115_1 e
example : tests check_544c1fc12115_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev1

namespace LocalLaw.«广西壮族自治区».Rev2
open LocalLaw.ApplicationRoutes

/- 原文 · 登记版本节选
第二条　本条例适用于本自治区行政区域内的国家机关、社会团体、企业事业单位、其他组织以及户籍或者居住在本自治区行政区域内的公民。
-/
-- 仅核对节选中的直接适用与事项核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_2 : Rule :=
  ⟨some "本自治区行政区域内", "的国家机关、社会团体、企业事业单位、其他组织以及户籍或者居住在本自治区行政区域内的公民", .direct, "本条例", false⟩
theorem rule_544c1fc12115_2 (e : Evidence) :
    review check_544c1fc12115_2 e = expected check_544c1fc12115_2 ↔ applies check_544c1fc12115_2 e :=
  conclusion_iff check_544c1fc12115_2 e
example : tests check_544c1fc12115_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.«广西壮族自治区».Rev2

namespace LocalLaw.«广西壮族自治区».Rev3
open LocalLaw.Benchmarks

/- 原文 · 登记版本节选
第三条　开展人口和计划生育工作，应当采取综合措施，依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，……
-/
-- 仅核对节选中的明示途径核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_3 : Rule := ⟨"开展人口和计划生育工作，", .means, "采取", "综合措施", "依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度"⟩
theorem rule_544c1fc12115_3 (e : Evidence) :
    review check_544c1fc12115_3 e = .met ↔ fulfilled check_544c1fc12115_3 e :=
  met_iff check_544c1fc12115_3 e
example : tests check_544c1fc12115_3 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev3

namespace LocalLaw.«广西壮族自治区».Rev4
open LocalLaw.NamedOffices

/- 原文 · 登记版本节选
第四条　各级人民政府领导本行政区域内的人口和计划生育工作，负责组织本条例的实施。
-/
-- 仅核对节选中的指定主体实际经办的核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的人口和计划生育工作，负责组织本条例的实施", .routine⟩
theorem rule_544c1fc12115_4 (e : Evidence) :
    completed check_544c1fc12115_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_544c1fc12115_4.scope = .yes ∧
    e.identity check_544c1fc12115_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_544c1fc12115_4.office check_544c1fc12115_4.task = .yes ∧
    e.recorded check_544c1fc12115_4.office check_544c1fc12115_4.task = .yes ∧ routeCheck check_544c1fc12115_4.route e = .yes :=
  completed_iff check_544c1fc12115_4 e
example : tests check_544c1fc12115_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.«广西壮族自治区».Rev4

namespace LocalLaw.«广西壮族自治区».Rev5
open LocalLaw.Mandates

/- 原文 · 登记版本节选
第五条　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。……
-/
-- 仅核对节选中的直接负责事项。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_544c1fc12115_5 (x : Record) :
    assess check_544c1fc12115_5 x = .missing ↔
      x.inScope check_544c1fc12115_5.office check_544c1fc12115_5.matter = .yes ∧
      allocation check_544c1fc12115_5 x = .yes ∧ x.performed check_544c1fc12115_5.office check_544c1fc12115_5.matter = .no :=
  missing_iff _ _
example : tests check_544c1fc12115_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev5

namespace LocalLaw.«广西壮族自治区».Rev6
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第六条　各级人民政府及其工作人员在开展人口和计划生育工作中应当严格依法行政，文明执法，不得侵犯公民的合法权益。……
-/
-- 仅核对节选中的对应履行行为与禁止行为。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_6 : Rule :=
  ⟨"各级人民政府及其工作人员在开展人口和计划生育工作中", "严格依法行政，文明执法", "侵犯公民的合法权益"⟩
theorem rule_544c1fc12115_6 (e : Evidence) :
    (review check_544c1fc12115_6 e = .bothMet ↔
      e.scope check_544c1fc12115_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_544c1fc12115_6.required = .yes ∧ e.occurred check_544c1fc12115_6.forbidden = .no) ∧
    (review check_544c1fc12115_6 e = .bothFailed ↔
      e.scope check_544c1fc12115_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_544c1fc12115_6.required = .no ∧ e.occurred check_544c1fc12115_6.forbidden = .yes) :=
  outcomes check_544c1fc12115_6 e
example : tests check_544c1fc12115_6 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev6

namespace LocalLaw.«广西壮族自治区».Rev7
open LocalLaw.Reach

/- 原文 · 登记版本节选
第七条　县级以上人民政府卫生健康、教育、科技、民政、文化和旅游、广播电视等部门应当组织开展人口和计划生育宣传教育。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_7 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、教育、科技、民政、文化和旅游、广播电视等部门", "组织开展人口和计划生育宣传教育", false⟩
theorem rule_544c1fc12115_7 (xs : List Entry) :
    review check_544c1fc12115_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_7 x :=
  witness _ _
example : tests check_544c1fc12115_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev7

namespace LocalLaw.«广西壮族自治区».Rev8
open LocalLaw.Reach

/- 原文 · 登记版本节选
第八条　县级以上人民政府应当根据国家以及上一级人民政府人口发展规划，结合当地实际，编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_8 : Rule := ⟨.countyUp, "县级以上人民政府", "根据国家以及上一级人民政府人口发展规划，结合当地实际，编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划", false⟩
theorem rule_544c1fc12115_8 (xs : List Entry) :
    review check_544c1fc12115_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_8 x :=
  witness _ _
example : tests check_544c1fc12115_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev8

namespace LocalLaw.«广西壮族自治区».Rev9
open LocalLaw.Reach

/- 原文 · 登记版本节选
第九条　县级以上人民政府应当根据人口发展规划，制定人口与计划生育实施方案并组织实施。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_9 : Rule := ⟨.countyUp, "县级以上人民政府", "根据人口发展规划，制定人口与计划生育实施方案并组织实施", false⟩
theorem rule_544c1fc12115_9 (xs : List Entry) :
    review check_544c1fc12115_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_9 x :=
  witness _ _
example : tests check_544c1fc12115_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev9

namespace LocalLaw.«广西壮族自治区».Rev10
open LocalLaw.Reach

/- 原文 · 登记版本节选
第十条　县级以上人民政府应当根据本行政区域经济社会发展状况，将人口和计划生育经费纳入本级预算，保障人口和计划生育工作必要经费，并逐步提高总体投入水平。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_10 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本行政区域经济社会发展状况，将人口和计划生育经费纳入本级预算，保障人口和计划生育工作必要经费，并逐步提高总体投入水平", false⟩
theorem rule_544c1fc12115_10 (xs : List Entry) :
    review check_544c1fc12115_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_10 x :=
  witness _ _
example : tests check_544c1fc12115_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev10

namespace LocalLaw.«广西壮族自治区».Rev11
open LocalLaw.Reach

/- 原文 · 登记版本节选
第十一条　乡镇人民政府、街道办事处应当明确承担人口和计划生育工作的机构和人员。……
-/
-- 仅核对节选中的乡镇和街道职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确承担人口和计划生育工作的机构和人员", false⟩
theorem rule_544c1fc12115_11 (xs : List Entry) :
    review check_544c1fc12115_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_11 x :=
  witness _ _
example : tests check_544c1fc12115_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev11

namespace LocalLaw.«广西壮族自治区».Rev12
open LocalLaw.LocalRegimes

/- 原文 · 登记版本节选
第十二条　各级人民政府实行目标管理责任制，……
-/
-- 仅核对节选中的制度运行与推行核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_12 : Rule :=
  ⟨"各级人民政府", .stated, "", .operate, none, "目标管理责任制"⟩
theorem rule_544c1fc12115_12 (e : Evidence) :
    review check_544c1fc12115_12 e = .matched ↔ confirmed check_544c1fc12115_12 e :=
  matched_iff check_544c1fc12115_12 e
example : tests check_544c1fc12115_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.«广西壮族自治区».Rev12

namespace LocalLaw.«广西壮族自治区».Rev13
open LocalLaw.Reach

/- 原文 · 登记版本节选
第十三条　县级以上人民政府应当建立健全覆盖全人群、全生命周期的人口监测体系和人口预测预警制度，密切监测生育形势和人口变动趋势。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_13 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全覆盖全人群、全生命周期的人口监测体系和人口预测预警制度，密切监测生育形势和人口变动趋势", false⟩
theorem rule_544c1fc12115_13 (xs : List Entry) :
    review check_544c1fc12115_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_13 x :=
  witness _ _
example : tests check_544c1fc12115_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev13

namespace LocalLaw.«广西壮族自治区».Rev14
open LocalLaw.PolicyTerms

/- 原文 · 登记版本节选
第十四条　提倡适龄婚育、优生优育。……
-/
-- 仅核对节选中的单项政策用词核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_14 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_544c1fc12115_14 (e : Evidence) (t : Term) :
    review check_544c1fc12115_14 e t = .stated ↔
    e.applies check_544c1fc12115_14 = .yes ∧ e.matchesTopic check_544c1fc12115_14 = .yes ∧
    (t = check_544c1fc12115_14.main ∨ check_544c1fc12115_14.paired = some t) :=
  stated_iff check_544c1fc12115_14 e t
example : tests check_544c1fc12115_14 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev14

namespace LocalLaw.«广西壮族自治区».Rev15
open LocalLaw.NumberedReviews

/- 原文 · 登记版本节选
第十五条　已生育三个子女的夫妻，有下列情形之一的，可以按照下列规定再生育：（一）有子女死亡或者经依法鉴定为三级以上残疾的，可以等额再生育；（二）夫妻双方户籍和居住地均在边境县（市、区）的，可以再生育一胎子女；（三）法律、法规规定可以再生育的其他情形。……
-/
-- 仅核对节选中的择一事由和适用性核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_15 : Rule :=
  ⟨"已生育三个子女的夫妻，有下列情形之一的，可以按照下列规定再生育：", .trigger, "有子女死亡或者经依法鉴定为三级以上残疾的，可以等额再生育", "夫妻双方户籍和居住地均在边境县（市、区）的，可以再生育一胎子女", ["法律、法规规定可以再生育的其他情形"]⟩
theorem rule_544c1fc12115_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_544c1fc12115_15 s xs = hit check_544c1fc12115_15.mode ↔
      s = .yes ∧ xs.length = count check_544c1fc12115_15 ∧ witness check_544c1fc12115_15.mode ∈ xs :=
  hit_iff check_544c1fc12115_15 s xs
example : tests check_544c1fc12115_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.«广西壮族自治区».Rev15

namespace LocalLaw.«广西壮族自治区».Rev16
open LocalLaw.Reach

/- 原文 · 登记版本节选
第十六条　……县级以上人民政府有关部门应当加强协作，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项联办。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_16 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强协作，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项联办", false⟩
theorem rule_544c1fc12115_16 (xs : List Entry) :
    review check_544c1fc12115_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_16 x :=
  witness _ _
example : tests check_544c1fc12115_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev16

namespace LocalLaw.«广西壮族自治区».Rev17
open LocalLaw.Restrictions

/- 原文 · 登记版本节选
第十七条　禁止歧视、虐待生育女婴的妇女和不育的妇女。……
-/
-- 仅核对节选中的直接禁止行为。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_17 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育的妇女"⟩
theorem rule_544c1fc12115_17 (e : Evidence) :
    review check_544c1fc12115_17 e = .conflict ↔ conflictFacts check_544c1fc12115_17 e :=
  conflict_iff check_544c1fc12115_17 e
example : tests check_544c1fc12115_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev17

namespace LocalLaw.«广西壮族自治区».Rev18
open LocalLaw.Reach

/- 原文 · 登记版本节选
第十八条　县级以上人民政府应当加大对各级妇幼保健机构标准化建设和规范化管理的投入力度，增加妇幼保健优质资源供给，保障孕产妇和儿童健康。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_18 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对各级妇幼保健机构标准化建设和规范化管理的投入力度，增加妇幼保健优质资源供给，保障孕产妇和儿童健康", false⟩
theorem rule_544c1fc12115_18 (xs : List Entry) :
    review check_544c1fc12115_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_18 x :=
  witness _ _
example : tests check_544c1fc12115_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev18

namespace LocalLaw.«广西壮族自治区».Rev19
open LocalLaw.Branches

/- 原文 · 登记版本节选
第十九条　……对已怀孕和产前诊断其胎儿患有严重遗传性疾病或者严重缺陷的，应当提出终止妊娠的医学建议。
-/
-- 仅核对节选中的分句条件义务。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_19 : Branch := ⟨.d, "对已怀孕和产前诊断其胎儿患有严重遗传性疾病或者严重缺陷的", "", "提出终止妊娠的医学建议", ""⟩
theorem rule_544c1fc12115_19 (e) :
    evaluate check_544c1fc12115_19 e = .opposed ↔ Violated check_544c1fc12115_19 e :=
  conflict_iff _ _
example : tests check_544c1fc12115_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.«广西壮族自治区».Rev19

namespace LocalLaw.«广西壮族自治区».Rev20
open LocalLaw.QualifiedEvents

/- 原文 · 登记版本节选
第二十条　……计划生育技术服务人员应当指导实行计划生育的公民选择安全、有效、适宜的避孕措施。
-/
-- 仅核对节选中的正向行为及其限定核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_20 : Rule :=
  ⟨"计划生育技术服务人员", .duty, none, "指导", "实行计划生育的公民选择安全、有效、适宜的避孕措施"⟩
theorem rule_544c1fc12115_20 (e : Evidence) :
    review check_544c1fc12115_20 e = .fulfilled ∨ review check_544c1fc12115_20 e = .exercised ∨
      review check_544c1fc12115_20 e = .prohibited ↔ occurred check_544c1fc12115_20 e :=
  event_iff check_544c1fc12115_20 e
example : tests check_544c1fc12115_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.«广西壮族自治区».Rev20

namespace LocalLaw.«广西壮族自治区».Rev21

/- 原文 · 登记版本节选
第二十一条　育龄夫妻免费享受国家规定的基本项目的计划生育技术服务。享受前款规定计划生育技术服务所产生的费用，参加基本医疗保险（生育保险）且符合基金支付范围的，由基本医疗保险（生育保……
-/
-- 育龄夫妻享受国家基本项目时免费的待遇，不判断保险支付来源
def branch_544c1fc12115_21 (reproductiveAgeCouple nationalBasicItem noCharge : Bool) : Bool :=
  reproductiveAgeCouple && (nationalBasicItem && noCharge)

theorem rule_544c1fc12115_21 (reproductiveAgeCouple nationalBasicItem noCharge : Bool) :
    branch_544c1fc12115_21 reproductiveAgeCouple nationalBasicItem noCharge = true ↔
      reproductiveAgeCouple = true ∧ (nationalBasicItem = true ∧ noCharge = true) := by
  simp [branch_544c1fc12115_21]
example : branch_544c1fc12115_21 true true true = true := by decide
example : branch_544c1fc12115_21 false true true = false := by decide
example : branch_544c1fc12115_21 true false true = false := by decide
example : branch_544c1fc12115_21 true true false = false := by decide

end LocalLaw.«广西壮族自治区».Rev21

namespace LocalLaw.«广西壮族自治区».Rev22

/- 原文 · 登记版本节选
第二十二条　在国家提倡一对夫妻生育一个子女期间，因计划生育接受绝育手术的育龄夫妻，需要施行复通手术的，所需费用按照本条例第二十一条第二款规定支付……
-/
-- 独生子女政策期间规定的育龄夫妻有复通需要时转引第二十一条第二款处理费用
def branch_544c1fc12115_22 (oneChildPeriod reproductiveAgeCouple previousPolicyProcedure reversalNeeded : Bool) : Bool :=
  oneChildPeriod && (reproductiveAgeCouple && (previousPolicyProcedure && reversalNeeded))

theorem rule_544c1fc12115_22 (oneChildPeriod reproductiveAgeCouple previousPolicyProcedure reversalNeeded : Bool) :
    branch_544c1fc12115_22 oneChildPeriod reproductiveAgeCouple previousPolicyProcedure reversalNeeded = true ↔
      oneChildPeriod = true ∧ (reproductiveAgeCouple = true ∧ (previousPolicyProcedure = true ∧ reversalNeeded = true)) := by
  simp [branch_544c1fc12115_22]
example : branch_544c1fc12115_22 true true true true = true := by decide
example : branch_544c1fc12115_22 false true true true = false := by decide
example : branch_544c1fc12115_22 true false true true = false := by decide
example : branch_544c1fc12115_22 true true false true = false := by decide
example : branch_544c1fc12115_22 true true true false = false := by decide

end LocalLaw.«广西壮族自治区».Rev22

namespace LocalLaw.«广西壮族自治区».Rev23

/- 原文 · 登记版本节选
第二十三条　因计划生育技术服务发生的医疗事故和计划生育手术并发症的诊断、鉴定和管理，按照国家有关规定处理……
-/
-- 本条所指医疗事故或并发症的诊断鉴定管理转引国家规定
def branch_544c1fc12115_23 (medicalAccident surgicalComplication diagnosis appraisal administration : Bool) : Bool :=
  (medicalAccident || surgicalComplication) && (diagnosis || (appraisal || administration))

theorem rule_544c1fc12115_23 (medicalAccident surgicalComplication diagnosis appraisal administration : Bool) :
    branch_544c1fc12115_23 medicalAccident surgicalComplication diagnosis appraisal administration = true ↔
      (medicalAccident = true ∨ surgicalComplication = true) ∧ (diagnosis = true ∨ (appraisal = true ∨ administration = true)) := by
  simp [branch_544c1fc12115_23]
example : branch_544c1fc12115_23 true false false false true = true := by decide
example : branch_544c1fc12115_23 false false false false true = false := by decide
example : branch_544c1fc12115_23 false true false false true = true := by decide
example : branch_544c1fc12115_23 false true true false false = true := by decide
example : branch_544c1fc12115_23 false true false false false = false := by decide
example : branch_544c1fc12115_23 false true false true false = true := by decide

end LocalLaw.«广西壮族自治区».Rev23

namespace LocalLaw.«广西壮族自治区».Rev24
open LocalLaw.Reach

/- 原文 · 登记版本节选
第二十四条　……县级以上人民政府卫生健康主管部门应当做好计划生育药品、用具的组织供应、发放和管理工作，协同同级人民政府市场监督管理、药品监督管理等部门加强对计划生育药品、用具经营活动的监管。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_24 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "做好计划生育药品、用具的组织供应、发放和管理工作，协同同级人民政府市场监督管理、药品监督管理等部门加强对计划生育药品、用具经营活动的监管", false⟩
theorem rule_544c1fc12115_24 (xs : List Entry) :
    review check_544c1fc12115_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_24 x :=
  witness _ _
example : tests check_544c1fc12115_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev24

namespace LocalLaw.«广西壮族自治区».Rev25
open LocalLaw.Reach

/- 原文 · 登记版本节选
第二十五条　县级以上人民政府应当支持和鼓励计划生育科研单位以及承担计划生育科研和技术服务工作的有关单位，开展计划生育新技术、新药具的基础研究、应用研究和推广工作。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_25 : Rule := ⟨.countyUp, "县级以上人民政府", "支持和鼓励计划生育科研单位以及承担计划生育科研和技术服务工作的有关单位，开展计划生育新技术、新药具的基础研究、应用研究和推广工作", false⟩
theorem rule_544c1fc12115_25 (xs : List Entry) :
    review check_544c1fc12115_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_25 x :=
  witness _ _
example : tests check_544c1fc12115_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev25

namespace LocalLaw.«广西壮族自治区».Rev26
open LocalLaw.Reach

/- 原文 · 登记版本节选
第二十六条　县级以上人民政府应当采取财政、教育、住房、就业等支持措施，落实税收优惠政策，减轻家庭生育、养育、教育负担。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_26 : Rule := ⟨.countyUp, "县级以上人民政府", "采取财政、教育、住房、就业等支持措施，落实税收优惠政策，减轻家庭生育、养育、教育负担", false⟩
theorem rule_544c1fc12115_26 (xs : List Entry) :
    review check_544c1fc12115_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_26 x :=
  witness _ _
example : tests check_544c1fc12115_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev26

namespace LocalLaw.«广西壮族自治区».Rev28
open LocalLaw.Limits

/- 原文 · 登记版本节选
第二十八条　……不超过十二个月……
-/
-- 仅核对节选中的数量上限。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_28 := ceilingMet 12
theorem rule_544c1fc12115_28 (actual : Nat) : check_544c1fc12115_28 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_544c1fc12115_28 11, check_544c1fc12115_28 12, check_544c1fc12115_28 13) = (true, true, false) := by decide

end LocalLaw.«广西壮族自治区».Rev28

namespace LocalLaw.«广西壮族自治区».Rev29
open LocalLaw.Reach

/- 原文 · 登记版本节选
第二十九条　各级人民政府应当保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务。……
-/
-- 仅核对节选中的各级职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_29 : Rule := ⟨.localLevels, "各级人民政府", "保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务", false⟩
theorem rule_544c1fc12115_29 (xs : List Entry) :
    review check_544c1fc12115_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_29 x :=
  witness _ _
example : tests check_544c1fc12115_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev29

namespace LocalLaw.«广西壮族自治区».Rev30
open LocalLaw.Reach

/- 原文 · 登记版本节选
第三十条　县级以上人民政府及其有关部门应当落实生育保险对参保女职工生育医疗费用、生育津贴待遇等的保障，做好城乡居民基本医疗保险参保人员生育医疗费用保障，减轻生育医疗费用负担。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "落实生育保险对参保女职工生育医疗费用、生育津贴待遇等的保障，做好城乡居民基本医疗保险参保人员生育医疗费用保障，减轻生育医疗费用负担", false⟩
theorem rule_544c1fc12115_30 (xs : List Entry) :
    review check_544c1fc12115_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_30 x :=
  witness _ _
example : tests check_544c1fc12115_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev30

namespace LocalLaw.«广西壮族自治区».Rev31
open LocalLaw.Reach

/- 原文 · 登记版本节选
第三十一条　县级以上人民政府应当采取规划、土地、住房、财政、金融、人才等方面综合措施，推动建立健全普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_31 : Rule := ⟨.countyUp, "县级以上人民政府", "采取规划、土地、住房、财政、金融、人才等方面综合措施，推动建立健全普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_544c1fc12115_31 (xs : List Entry) :
    review check_544c1fc12115_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_31 x :=
  witness _ _
example : tests check_544c1fc12115_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev31

namespace LocalLaw.«广西壮族自治区».Rev32
open LocalLaw.Reach

/- 原文 · 登记版本节选
第三十二条　县级以上人民政府应当支持托育服务行业发展，按照规定对提供托育服务的机构给予资金和政策支持，推动承担指导功能的公办托育机构建设。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_32 : Rule := ⟨.countyUp, "县级以上人民政府", "支持托育服务行业发展，按照规定对提供托育服务的机构给予资金和政策支持，推动承担指导功能的公办托育机构建设", false⟩
theorem rule_544c1fc12115_32 (xs : List Entry) :
    review check_544c1fc12115_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_32 x :=
  witness _ _
example : tests check_544c1fc12115_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev32

namespace LocalLaw.«广西壮族自治区».Rev33
open LocalLaw.Reach

/- 原文 · 登记版本节选
第三十三条　……县级以上人民政府应当促进托育服务的规范发展，加强动态管理，建立健全机构关停等特殊情况应急处理机制，加强安全监管。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_33 : Rule := ⟨.countyUp, "县级以上人民政府", "促进托育服务的规范发展，加强动态管理，建立健全机构关停等特殊情况应急处理机制，加强安全监管", false⟩
theorem rule_544c1fc12115_33 (xs : List Entry) :
    review check_544c1fc12115_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_33 x :=
  witness _ _
example : tests check_544c1fc12115_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev33

namespace LocalLaw.«广西壮族自治区».Rev34
open LocalLaw.Reach

/- 原文 · 登记版本节选
第三十四条　县级以上人民政府卫生健康主管部门应当依托各级妇幼保健机构或者其他相关机构，开展婴幼儿照护服务指导管理工作。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_34 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "依托各级妇幼保健机构或者其他相关机构，开展婴幼儿照护服务指导管理工作", false⟩
theorem rule_544c1fc12115_34 (xs : List Entry) :
    review check_544c1fc12115_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_34 x :=
  witness _ _
example : tests check_544c1fc12115_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev34

namespace LocalLaw.«广西壮族自治区».Rev35
open LocalLaw.Reach

/- 原文 · 登记版本节选
第三十五条　……县级以上人民政府应当落实各项计划生育奖励、优待、扶持、救助和扶助政策。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_35 : Rule := ⟨.countyUp, "县级以上人民政府", "落实各项计划生育奖励、优待、扶持、救助和扶助政策", false⟩
theorem rule_544c1fc12115_35 (xs : List Entry) :
    review check_544c1fc12115_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_35 x :=
  witness _ _
example : tests check_544c1fc12115_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«广西壮族自治区».Rev35

namespace LocalLaw.«广西壮族自治区».Rev36
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第三十六条　在国家提倡一对夫妻生育一个子女期间，已自愿终身只生育一个子女的夫妻，由本人申请，经乡镇人民政府、街道办事处核实后，发给《独生子女父母光荣证》。
-/
-- 仅核对节选中的前一环节结束后的事项时序。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_36 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，已自愿终身只生育一个子女的夫妻，由本人申请，经乡镇人民政府、街道办事处核实后", .done, "，发给《独生子女父母光荣证》"⟩
theorem rule_544c1fc12115_36 (e : Evidence) :
    review check_544c1fc12115_36 e = .inOrder ↔ e.scope check_544c1fc12115_36.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_544c1fc12115_36.before = .yes ∧ requiredOutcome check_544c1fc12115_36 e = .yes ∧
      e.secondRecorded check_544c1fc12115_36.next = .yes ∧ ∃ i j, e.position check_544c1fc12115_36.before = some i ∧
        e.position check_544c1fc12115_36.next = some j ∧ i < j :=
  order_iff check_544c1fc12115_36 e
example : tests check_544c1fc12115_36 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev36

namespace LocalLaw.«广西壮族自治区».Rev37
open LocalLaw.Limits

/- 原文 · 登记版本节选
第三十七条　……年满十八周岁……
-/
-- 仅核对节选中的年满周岁。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_37 := floorMet 18
theorem rule_544c1fc12115_37 (actual : Nat) : check_544c1fc12115_37 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_544c1fc12115_37 17, check_544c1fc12115_37 18, check_544c1fc12115_37 19) = (false, true, true) := by decide

end LocalLaw.«广西壮族自治区».Rev37

namespace LocalLaw.«广西壮族自治区».Rev38
open LocalLaw.Limits

/- 原文 · 登记版本节选
第三十八条　……年满六十周岁……
-/
-- 仅核对节选中的年满周岁。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_38 := floorMet 60
theorem rule_544c1fc12115_38 (actual : Nat) : check_544c1fc12115_38 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_544c1fc12115_38 59, check_544c1fc12115_38 60, check_544c1fc12115_38 61) = (false, true, true) := by decide

end LocalLaw.«广西壮族自治区».Rev38

namespace LocalLaw.«广西壮族自治区».Rev39

/- 原文 · 登记版本节选
第三十九条　享受最低生活保障待遇并领取《独生子女父母光荣证》的家庭，最低生活保障金提高一个档次；已达到最高档次的，按照最高档次标准的百分之十予以提高……
-/
-- 已享低保并领证且未达到最高档时提高一档，已达最高档的比例分支另核
def branch_544c1fc12115_39 (minimumIncome certificate maximumTier : Bool) : Bool :=
  minimumIncome && (certificate && !maximumTier)

theorem rule_544c1fc12115_39 (minimumIncome certificate maximumTier : Bool) :
    branch_544c1fc12115_39 minimumIncome certificate maximumTier = true ↔
      minimumIncome = true ∧ (certificate = true ∧ maximumTier = false) := by
  simp [branch_544c1fc12115_39]
example : branch_544c1fc12115_39 true true false = true := by decide
example : branch_544c1fc12115_39 false true false = false := by decide
example : branch_544c1fc12115_39 true false false = false := by decide
example : branch_544c1fc12115_39 true true true = false := by decide

end LocalLaw.«广西壮族自治区».Rev39

namespace LocalLaw.«广西壮族自治区».Rev40
open LocalLaw.ActionBasis

/- 原文 · 登记版本节选
第四十条　从事人口和计划生育工作的人员获得国家颁发《计划生育工作者荣誉证书》的，按照有关规定给予奖励。
-/
-- 仅核对节选中的明列依据与办理记录核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_40 : Rule :=
  ⟨"从事人口和计划生育工作的人员获得国家颁发《计划生育工作者荣誉证书》的，", .record, .rule, "按照有关规定", "给予奖励"⟩
theorem rule_544c1fc12115_40 (e : Evidence) :
    review check_544c1fc12115_40 e = .matched ↔ confirmed check_544c1fc12115_40 e :=
  matched_iff check_544c1fc12115_40 e
example : tests check_544c1fc12115_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.«广西壮族自治区».Rev40

namespace LocalLaw.«广西壮族自治区».Rev41
open LocalLaw.CitedRequirements

/- 原文 · 登记版本节选
第四十一条　……独生子女享受独生子女父母护理假，具体办法按照法律、法规的有关规定执行。
-/
-- 仅核对节选中的两类引用要求核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_41 : Rule :=
  ⟨"独生子女享受独生子女父母护理假，具体办法", "按照法律、法规的有关规定", .laws, (some .regulations), "执行"⟩
theorem rule_544c1fc12115_41 (e : Evidence) :
    review check_544c1fc12115_41 e = .conforms ↔ aligned check_544c1fc12115_41 e :=
  aligned_iff check_544c1fc12115_41 e
example : tests check_544c1fc12115_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.«广西壮族自治区».Rev41

namespace LocalLaw.«广西壮族自治区».Rev42

/- 原文 · 登记版本节选
第四十二条　在国家提倡一对夫妻生育一个子女期间的农村独生子女家庭、依法生育的农村双女结扎家庭以及计划生育特殊家庭，每年缴纳城乡居民基本医疗保险的费用，由其户籍所在地县级人民政府负担……
-/
-- 三类列明家庭年度居民医保费用由户籍地县级政府负担
def branch_544c1fc12115_42 (ruralOnlyChildInPeriod lawfulRuralDaughtersSterilized specialFamily annualInsurance : Bool) : Bool :=
  (ruralOnlyChildInPeriod || (lawfulRuralDaughtersSterilized || specialFamily)) && annualInsurance

theorem rule_544c1fc12115_42 (ruralOnlyChildInPeriod lawfulRuralDaughtersSterilized specialFamily annualInsurance : Bool) :
    branch_544c1fc12115_42 ruralOnlyChildInPeriod lawfulRuralDaughtersSterilized specialFamily annualInsurance = true ↔
      (ruralOnlyChildInPeriod = true ∨ (lawfulRuralDaughtersSterilized = true ∨ specialFamily = true)) ∧ annualInsurance = true := by
  simp [branch_544c1fc12115_42]
example : branch_544c1fc12115_42 true false false true = true := by decide
example : branch_544c1fc12115_42 false false false true = false := by decide
example : branch_544c1fc12115_42 false true false true = true := by decide
example : branch_544c1fc12115_42 false false true true = true := by decide
example : branch_544c1fc12115_42 false false true false = false := by decide

end LocalLaw.«广西壮族自治区».Rev42

namespace LocalLaw.«广西壮族自治区».Rev43
open LocalLaw.Branches

/- 原文 · 登记版本节选
第四十三条　职工接受节育手术的，其工作单位应当凭节育手术证明按照有关规定给予休假；……
-/
-- 仅核对节选中的分句条件义务。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_43 : Branch := ⟨.d, "职工接受节育手术的", "其工作单位", "凭节育手术证明按照有关规定给予休假", ""⟩
theorem rule_544c1fc12115_43 (e) :
    evaluate check_544c1fc12115_43 e = .opposed ↔ Violated check_544c1fc12115_43 e :=
  conflict_iff _ _
example : tests check_544c1fc12115_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.«广西壮族自治区».Rev43

namespace LocalLaw.«广西壮族自治区».Rev44
open LocalLaw.ConditionalRoutes

/- 原文 · 登记版本节选
第四十四条　领取《独生子女父母光荣证》的夫妻，其独生子女发生意外伤残或者死亡的，由县级人民政府给予一次性补助金，具体标准由县级人民政府制定。
-/
-- 仅核对节选中的完整前件与指定办理分支。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_44 : Rule :=
  ⟨"领取《独生子女父母光荣证》的夫妻，其独生子女发生意外伤残或者死亡的", "由县级人民政府给予一次性补助金，具体标准由县级人民政府制定", .assignment⟩
theorem rule_544c1fc12115_44 (e : Evidence) :
    applyRule check_544c1fc12115_44 e = result check_544c1fc12115_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_544c1fc12115_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_544c1fc12115_44.response = .yes :=
  triggered_iff check_544c1fc12115_44 e
example : tests check_544c1fc12115_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.«广西壮族自治区».Rev44

namespace LocalLaw.«广西壮族自治区».Rev45

/- 原文 · 登记版本节选
第四十五条　领取《独生子女父母光荣证》的夫妻又生育第二个或者收养子女的，已领取的证书自动失效，停止相关待遇，已发放的奖金、独生子女保健费、扶助金和增发的退休金等不予收回……
-/
-- 领证夫妻再生第二个子女或收养时证书失效与待遇停止，既发款项另核
def branch_544c1fc12115_45 (certificate secondBirth adoption : Bool) : Bool :=
  certificate && (secondBirth || adoption)

theorem rule_544c1fc12115_45 (certificate secondBirth adoption : Bool) :
    branch_544c1fc12115_45 certificate secondBirth adoption = true ↔
      certificate = true ∧ (secondBirth = true ∨ adoption = true) := by
  simp [branch_544c1fc12115_45]
example : branch_544c1fc12115_45 true false true = true := by decide
example : branch_544c1fc12115_45 false false true = false := by decide
example : branch_544c1fc12115_45 true true false = true := by decide
example : branch_544c1fc12115_45 true false false = false := by decide

end LocalLaw.«广西壮族自治区».Rev45

namespace LocalLaw.«广西壮族自治区».Rev46
open LocalLaw.Referrals

/- 原文 · 登记版本节选
第四十六条　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
-/
-- 仅核对节选中的法律行政法规转致。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_46 : Rule := ⟨"544c1fc12115_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_544c1fc12115_46 (x : Evidence) :
    review check_544c1fc12115_46 x = .follow ↔ supported check_544c1fc12115_46 x :=
  supported_iff check_544c1fc12115_46 x
example : tests check_544c1fc12115_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.«广西壮族自治区».Rev46

namespace LocalLaw.«广西壮族自治区».Rev47
open LocalLaw.CorrectionOrders

/- 原文 · 登记版本节选
第四十七条　各级人民政府和县级以上人民政府有关部门违反本条例规定，未依法履行计划生育工作职责，落实计划生育奖励、优待、扶持、救助和扶助政策的，由上级机关或者有关机关责令限期改正；……
-/
-- 仅核对节选中的责令限期改正事项核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_47 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门违反本条例规定，未依法履行计划生育工作职责，落实计划生育奖励、优待、扶持、救助和扶助政策的", "上级机关或者有关机关", "改正", .deadline⟩
theorem rule_544c1fc12115_47 (e : Evidence) :
    review check_544c1fc12115_47 e = .matched ↔ confirmed check_544c1fc12115_47 e :=
  matched_iff check_544c1fc12115_47 e
example : tests check_544c1fc12115_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.«广西壮族自治区».Rev47

namespace LocalLaw.«广西壮族自治区».Rev48
open LocalLaw.Referrals

/- 原文 · 登记版本节选
第四十八条　……构成犯罪的，依法追究刑事责任。
-/
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_48 : Rule := ⟨"544c1fc12115_48", .criminal, "构成犯罪的"⟩
theorem rule_544c1fc12115_48 (x : Evidence) :
    review check_544c1fc12115_48 x = .criminal ↔ supported check_544c1fc12115_48 x :=
  supported_iff check_544c1fc12115_48 x
example : tests check_544c1fc12115_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.«广西壮族自治区».Rev48

namespace LocalLaw.«广西壮族自治区».Rev49

/- 原文 · 登记版本节选
第四十九条　有下列行为之一的，由县级人民政府卫生健康主管部门予以制止并给予批评教育；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）拒绝、阻碍人口……
-/
-- 列明行为由县级卫生健康部门制止并批评教育，治安和刑事责任另核
def branch_544c1fc12115_49 (listedAct countyHealth stopped criticalEducation : Bool) : Bool :=
  listedAct && (countyHealth && (stopped && criticalEducation))

theorem rule_544c1fc12115_49 (listedAct countyHealth stopped criticalEducation : Bool) :
    branch_544c1fc12115_49 listedAct countyHealth stopped criticalEducation = true ↔
      listedAct = true ∧ (countyHealth = true ∧ (stopped = true ∧ criticalEducation = true)) := by
  simp [branch_544c1fc12115_49]
example : branch_544c1fc12115_49 true true true true = true := by decide
example : branch_544c1fc12115_49 false true true true = false := by decide
example : branch_544c1fc12115_49 true false true true = false := by decide
example : branch_544c1fc12115_49 true true false true = false := by decide
example : branch_544c1fc12115_49 true true true false = false := by decide

end LocalLaw.«广西壮族自治区».Rev49

namespace LocalLaw.«广西壮族自治区».Rev50
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第五十条　本条例自公布之日起施行。
-/
-- 只比较所引起算日，公布事件由外部提供。起算日不代表修正时间或现行效力。
def check_544c1fc12115_50 (published day : Nat) := reached published day
theorem rule_544c1fc12115_50 (published d later : Nat) (h : check_544c1fc12115_50 published d) (le : d ≤ later) :
    check_544c1fc12115_50 published later := reached_later h le
example : ¬ check_544c1fc12115_50 20240229 20240228 := by
  unfold check_544c1fc12115_50 reached
  decide
example : check_544c1fc12115_50 20240229 20240229 ∧ check_544c1fc12115_50 20240229 20240301 := by
  unfold check_544c1fc12115_50 reached
  decide

end LocalLaw.«广西壮族自治区».Rev50
