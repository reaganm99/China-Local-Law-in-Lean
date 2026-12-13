import LocalLaw.ActingAuthority
import LocalLaw.ActionBasis
import LocalLaw.ActionRecords
import LocalLaw.Activities
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.Circumstances
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Conformity
import LocalLaw.Criteria
import LocalLaw.CrossReferences
import LocalLaw.DefinedSubjects
import LocalLaw.DistrictRemit
import LocalLaw.DraftingContext
import LocalLaw.DutyEvidence
import LocalLaw.GovernmentLevels
import LocalLaw.Guidance
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.PairedNorms
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyScope
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.RecordSets
import LocalLaw.Referrals
import LocalLaw.Standards
import Std

/-
《天津市文明行为促进条例》 · 2019年3月29日通过，2026年11月27日修正
https://www.tjftz.gov.cn/contents/7221/383822.html
-/

namespace LocalLaw.«天津市».«文明行为»

/- 原文 · 第五十八条
第五十八条　在公共场所组织或者开展娱乐、健身等活动，使用音响器材，音量过大干扰他人正常生活的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。构成违反治安管理行为的，由公安机关依法处理。
-/

/- 第五十八条。假定公共场所、活动类型、音响扰民、责令改正后拒不改正等
均已认定。条文用“可以”，这里只判断选择罚款时的通常幅度，不预测裁量。
不处理警告、治安管理、从轻、减免等问题。所有金额均限定为整数元。 -/
inductive Actor where
  | individual
  | organization

def soundFine (actor : Actor) (yuan : Nat) : Prop :=
  match actor with
  | .individual => 200 ≤ yuan ∧ yuan ≤ 1000
  | .organization => 2000 ≤ yuan ∧ yuan ≤ 20000

theorem minimumGap (person org : Nat)
    (hp : soundFine .individual person) (ho : soundFine .organization org) :
    person + 1000 ≤ org := by
  unfold soundFine at hp ho
  omega

example : soundFine .individual 1000 ∧ soundFine .organization 2000 ∧
    1000 + 1000 = (2000 : Nat) := by
  simp [soundFine]

/- 原文 · 第七十三条
第七十三条　制造、销售违反法律法规或者违背公序良俗的丧葬用品的，由民政部门会同市场监管部门责令改正，没收违法所得；没有违法所得或者违法所得不足十万元的，处三万元以上二十万元以下罚款；违法所得十万元以上的，处违法所得二倍以上五倍以下罚款。
-/

/- 第七十三条。以制造、销售违反法律法规或者违背公序良俗的丧葬用品为前提。
gain 是已认定的违法所得（无所得记零），不含另行没收的计算，也不等同于销售额。 -/
def funeralFine (gain yuan : Nat) : Prop :=
  if gain < 100000 then 30000 ≤ yuan ∧ yuan ≤ 200000
  else 2 * gain ≤ yuan ∧ yuan ≤ 5 * gain

theorem sharedBoundary (low high yuan : Nat) (hl : low < 100000) (hh : 100000 ≤ high) :
    (funeralFine low yuan ∧ funeralFine high yuan) ↔ high = 100000 ∧ yuan = 200000 := by
  simp only [funeralFine, if_pos hl, if_neg (Nat.not_lt.mpr hh)]
  omega

example : funeralFine 99999 200000 ∧ funeralFine 100000 200000 ∧
    ¬ funeralFine 100001 200000 := by simp [funeralFine]

end LocalLaw.«天津市».«文明行为»

/-!
补译采用上述登记版本的条次和内容。归档旧版仅供版本对照。
复核页 https://www.tjftz.gov.cn/contents/7221/383822.html
节选中省略号标记未引录范围。分支条件由调用者据事实提供，未出现的条件、例外和裁量另核。
-/

namespace LocalLaw.«天津市».Rev1
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第一条　为了培育和践行社会主义核心价值观，倡导文明行为，治理不文明行为，提升社会文明程度，建设文明幸福的现代化天津，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
-/
-- 仅核对节选中的制定目的与概括依据核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导文明行为，治理不文明行为，提升社会文明程度，建设文明幸福的现代化天津", [], some "有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_5de90f8ca7f2_1 (e : Point → Fact) :
    review check_5de90f8ca7f2_1 e = .consistent ↔
    e (.aim check_5de90f8ca7f2_1.purpose) = .yes ∧ e (.localFacts check_5de90f8ca7f2_1.locality) = .yes ∧
    (∀ s ∈ check_5de90f8ca7f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5de90f8ca7f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_5de90f8ca7f2_1 e
example : tests check_5de90f8ca7f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.«天津市».Rev1

namespace LocalLaw.«天津市».Rev2
open LocalLaw.Criteria

/- 原文 · 登记版本节选
第二条　本条例适用于本市行政区域内的文明行为促进工作。
-/
-- 仅核对节选中的地域和事项。适用前提、是否属于例外及其他款项另核。
def domain_5de90f8ca7f2_2 : Domain := ⟨"天津市", "", "的文明行为促进工作", false⟩
def check_5de90f8ca7f2_2 := route domain_5de90f8ca7f2_2
theorem rule_5de90f8ca7f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5de90f8ca7f2_2 p c fact other = .included ↔ territory domain_5de90f8ca7f2_2 p c ∧
    fact domain_5de90f8ca7f2_2.subject = .yes ∧ (domain_5de90f8ca7f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5de90f8ca7f2_2 p c fact other
example : check_5de90f8ca7f2_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_5de90f8ca7f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5de90f8ca7f2_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.«天津市».Rev2

namespace LocalLaw.«天津市».Rev3
open LocalLaw.DefinedSubjects

/- 原文 · 登记版本节选
第三条　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会文明进步的行为。
-/
-- 仅核对节选中的定义的属类与限定语核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_5de90f8ca7f2_3 (e : Evidence) :
    review check_5de90f8ca7f2_3 e = .matched ↔ fits check_5de90f8ca7f2_3 e :=
  matched_iff check_5de90f8ca7f2_3 e
example : tests check_5de90f8ca7f2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.«天津市».Rev3

namespace LocalLaw.«天津市».Rev4

/- 原文 · 登记版本节选
第四条　文明行为促进工作在各级党委的统一领导下，政府组织推进，部门各负其责，全社会共同参与，形成共建、共治、共享的长效机制……
-/
-- 组织机制中党委领导、政府组织、分工与公众参与四项要素
def branch_5de90f8ca7f2_4 (partyLeadership govtAction assignedDepartments publicParticipation : Bool) : Bool :=
  partyLeadership && (govtAction && (assignedDepartments && publicParticipation))

theorem rule_5de90f8ca7f2_4 (partyLeadership govtAction assignedDepartments publicParticipation : Bool) :
    branch_5de90f8ca7f2_4 partyLeadership govtAction assignedDepartments publicParticipation = true ↔
      partyLeadership = true ∧ (govtAction = true ∧ (assignedDepartments = true ∧ publicParticipation = true)) := by
  simp [branch_5de90f8ca7f2_4]
example : branch_5de90f8ca7f2_4 true true true true = true := by decide
example : branch_5de90f8ca7f2_4 false true true true = false := by decide
example : branch_5de90f8ca7f2_4 true false true true = false := by decide
example : branch_5de90f8ca7f2_4 true true false true = false := by decide
example : branch_5de90f8ca7f2_4 true true true false = false := by decide

end LocalLaw.«天津市».Rev4

namespace LocalLaw.«天津市».Rev5
open LocalLaw.DistrictRemit

/- 原文 · 登记版本节选
第五条　市和区精神文明建设指导机构负责指导、协调、监督、检查本行政区域内文明行为促进工作，……
-/
-- 仅核对节选中的分工和事项分别核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_5 : Rule :=
  ⟨"市和区精神文明建设指导机构", "", .responsible, none, "指导、协调、监督、检查本行政区域内文明行为促进工作"⟩
theorem rule_5de90f8ca7f2_5 (e : Evidence) :
    review check_5de90f8ca7f2_5 e = .matched ↔ confirmed check_5de90f8ca7f2_5 e :=
  matched_iff check_5de90f8ca7f2_5 e
example : tests check_5de90f8ca7f2_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.«天津市».Rev5

namespace LocalLaw.«天津市».Rev6
open LocalLaw.GovernmentLevels

/- 原文 · 登记版本节选
第六条　市和区人民政府应当将文明行为促进工作作为精神文明建设的重要内容，制定相关政策措施，推动文明行为促进工作与经济社会协调发展。……
-/
-- 仅核对节选中的层级履行核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_6 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "将文明行为促进工作作为精神文明建设的重要内容，制定相关政策措施，推动文明行为促进工作与经济社会协调发展"⟩
theorem rule_5de90f8ca7f2_6 (e : Evidence) :
    review check_5de90f8ca7f2_6 e = .differentLevel ↔
    (e check_5de90f8ca7f2_6).area = .yes ∧ ∃ k, (e check_5de90f8ca7f2_6).category = some k ∧
      k ∉ check_5de90f8ca7f2_6.named := other_level_iff check_5de90f8ca7f2_6 e
example : tests check_5de90f8ca7f2_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.«天津市».Rev6

namespace LocalLaw.«天津市».Rev7

/- 原文 · 登记版本节选
第七条　网信、发展改革、教育、公安、民政……城市管理、交通运输、农业农村、商务、文化和旅游、市场监管等部门，工会、共青团、妇联等群团组织，按照各自职责做好文明行为促进相关工作……
-/
-- 列举部门或群团组织在各自职责范围内开展工作
def branch_5de90f8ca7f2_7 (listedDept massGroup withinRemit promotesCivility : Bool) : Bool :=
  (listedDept || massGroup) && (withinRemit && promotesCivility)

theorem rule_5de90f8ca7f2_7 (listedDept massGroup withinRemit promotesCivility : Bool) :
    branch_5de90f8ca7f2_7 listedDept massGroup withinRemit promotesCivility = true ↔
      (listedDept = true ∨ massGroup = true) ∧ (withinRemit = true ∧ promotesCivility = true) := by
  simp [branch_5de90f8ca7f2_7]
example : branch_5de90f8ca7f2_7 true false true true = true := by decide
example : branch_5de90f8ca7f2_7 false false true true = false := by decide
example : branch_5de90f8ca7f2_7 false true true true = true := by decide
example : branch_5de90f8ca7f2_7 false true false true = false := by decide
example : branch_5de90f8ca7f2_7 false true true false = false := by decide

end LocalLaw.«天津市».Rev7

namespace LocalLaw.«天津市».Rev8
open LocalLaw.QualifiedEvents

/- 原文 · 登记版本节选
第八条　……机关、团体、企业事业单位、基层群众性自治组织、其他组织和个人，应当结合自身实际积极参与文明行为促进工作。……
-/
-- 仅核对节选中的正向行为及其限定核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_8 : Rule :=
  ⟨"机关、团体、企业事业单位、基层群众性自治组织、其他组织和个人，", .duty, none, "结合", "自身实际积极参与文明行为促进工作"⟩
theorem rule_5de90f8ca7f2_8 (e : Evidence) :
    review check_5de90f8ca7f2_8 e = .fulfilled ∨ review check_5de90f8ca7f2_8 e = .exercised ∨
      review check_5de90f8ca7f2_8 e = .prohibited ↔ occurred check_5de90f8ca7f2_8 e :=
  event_iff check_5de90f8ca7f2_8 e
example : tests check_5de90f8ca7f2_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.«天津市».Rev8

namespace LocalLaw.«天津市».Rev9
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第九条　新闻媒体应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围。
-/
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_9 : Rule :=
  ⟨"新闻媒体", .subject, "应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围"⟩
theorem rule_5de90f8ca7f2_9 (e : Evidence) :
    review check_5de90f8ca7f2_9 e = .supports ↔ e.scope check_5de90f8ca7f2_9.lead = .yes ∧
      e.subject check_5de90f8ca7f2_9.lead = .yes ∧ frameMatches check_5de90f8ca7f2_9 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_9 e true = true ∧ found check_5de90f8ca7f2_9 e false = false :=
  support_iff check_5de90f8ca7f2_9 e
example : tests check_5de90f8ca7f2_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.«天津市».Rev9

namespace LocalLaw.«天津市».Rev10
open LocalLaw.Standards

/- 原文 · 登记版本节选
第十条　单位和个人应当遵守法律法规、公序良俗和文明行为规范，……
-/
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_10 : Rule := ⟨.provisions, "单位和个人", "遵守", "法律法规、公序良俗和文明行为规范", []⟩
theorem rule_5de90f8ca7f2_10 (e : Evidence) :
    review check_5de90f8ca7f2_10 e = .unmet ↔ gap check_5de90f8ca7f2_10 e :=
  gap_iff check_5de90f8ca7f2_10 e
example : tests check_5de90f8ca7f2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev10

namespace LocalLaw.«天津市».Rev11
open LocalLaw.Criteria

/- 原文 · 登记版本节选
第十一条　在公共场所应当遵守下列规定：……
-/
-- 仅核对节选中的分项义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_11 := review .obligation 7
theorem rule_5de90f8ca7f2_11 (xs : List Item) :
    check_5de90f8ca7f2_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5de90f8ca7f2_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5de90f8ca7f2_11 (List.replicate 7 .yes) = .clear := by decide
example : check_5de90f8ca7f2_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_5de90f8ca7f2_11 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.«天津市».Rev11

namespace LocalLaw.«天津市».Rev12
open LocalLaw.Standards

/- 原文 · 登记版本节选
第十二条　在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，应当遵守祭扫制度和礼仪规范，……
-/
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_12 : Rule := ⟨.provisions, "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，", "遵守", "祭扫制度和礼仪规范", []⟩
theorem rule_5de90f8ca7f2_12 (e : Evidence) :
    review check_5de90f8ca7f2_12 e = .unmet ↔ gap check_5de90f8ca7f2_12 e :=
  gap_iff check_5de90f8ca7f2_12 e
example : tests check_5de90f8ca7f2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev12

namespace LocalLaw.«天津市».Rev13
open LocalLaw.Circumstances

/- 原文 · 登记版本节选
第十三条　在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内和乘坐公共交通工具时，应当保持安静，防止干扰他人。
-/
-- 仅核对节选中的当时履责分支核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_13 : Rule := ⟨"在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内和乘坐公共交通工具时", .atEvent, "", .duty, "保持安静，防止干扰他人"⟩
theorem rule_5de90f8ca7f2_13 (e : Evidence) :
    favorable (review check_5de90f8ca7f2_13 e) ↔ supported check_5de90f8ca7f2_13 e :=
  review_iff check_5de90f8ca7f2_13 e
example : tests check_5de90f8ca7f2_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev13

namespace LocalLaw.«天津市».Rev14
open LocalLaw.QualifiedEvents

/- 原文 · 登记版本节选
第十四条　观看体育比赛、文艺演出，应当尊重运动员、教练员、裁判员、演职员和其他观众，……
-/
-- 仅核对节选中的正向行为及其限定核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_14 : Rule :=
  ⟨"观看体育比赛、文艺演出，", .duty, none, "尊重", "运动员、教练员、裁判员、演职员和其他观众"⟩
theorem rule_5de90f8ca7f2_14 (e : Evidence) :
    review check_5de90f8ca7f2_14 e = .fulfilled ∨ review check_5de90f8ca7f2_14 e = .exercised ∨
      review check_5de90f8ca7f2_14 e = .prohibited ↔ occurred check_5de90f8ca7f2_14 e :=
  event_iff check_5de90f8ca7f2_14 e
example : tests check_5de90f8ca7f2_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.«天津市».Rev14

namespace LocalLaw.«天津市».Rev15

/- 原文 · 登记版本节选
第十五条　在公共场所进行健身、歌舞等文体娱乐活动，应当符合……噪声管理有关规定，合理使用场地及设施设备，防止影响他人正常学习、工作和生活……
-/
-- 公共场所文体活动的噪声、场地使用及避免干扰要求
def branch_5de90f8ca7f2_15 (publicRecreation noiseRules reasonableUse avoidDisturbance : Bool) : Bool :=
  publicRecreation && (noiseRules && (reasonableUse && avoidDisturbance))

theorem rule_5de90f8ca7f2_15 (publicRecreation noiseRules reasonableUse avoidDisturbance : Bool) :
    branch_5de90f8ca7f2_15 publicRecreation noiseRules reasonableUse avoidDisturbance = true ↔
      publicRecreation = true ∧ (noiseRules = true ∧ (reasonableUse = true ∧ avoidDisturbance = true)) := by
  simp [branch_5de90f8ca7f2_15]
example : branch_5de90f8ca7f2_15 true true true true = true := by decide
example : branch_5de90f8ca7f2_15 false true true true = false := by decide
example : branch_5de90f8ca7f2_15 true false true true = false := by decide
example : branch_5de90f8ca7f2_15 true true false true = false := by decide
example : branch_5de90f8ca7f2_15 true true true false = false := by decide

end LocalLaw.«天津市».Rev15

namespace LocalLaw.«天津市».Rev16
open LocalLaw.JointSteps

/- 原文 · 登记版本节选
第十六条　遇有突发事件，应当服从现场指挥，配合应急处置。
-/
-- 仅核对节选中的并列行动分别核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_16 : Rule :=
  ⟨"遇有突发事件，应当", "服从现场指挥", "", "配合应急处置", .must⟩
theorem rule_5de90f8ca7f2_16 (e : Evidence) :
    review check_5de90f8ca7f2_16 e = .met ↔ complete check_5de90f8ca7f2_16 e :=
  met_iff check_5de90f8ca7f2_16 e
example : tests check_5de90f8ca7f2_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.«天津市».Rev16

namespace LocalLaw.«天津市».Rev17
open LocalLaw.ActionRecords

/- 原文 · 登记版本节选
第十七条　驾驶车辆应当遵守道路交通安全法律法规，……
-/
-- 仅核对节选中的同一记录办理事项核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_17 : Rule :=
  ⟨"驾驶车辆应当", false, .actObserve, "道路交通安全法律法规"⟩
theorem rule_5de90f8ca7f2_17 (e : Evidence) :
    review check_5de90f8ca7f2_17 e = .matched ↔ backed check_5de90f8ca7f2_17 e :=
  matched_iff check_5de90f8ca7f2_17 e
example : tests check_5de90f8ca7f2_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.«天津市».Rev17

namespace LocalLaw.«天津市».Rev18

/- 原文 · 登记版本节选
第十八条　行人通过路口或者横过道路，应当走人行横道或者过街设施；通过有交通信号灯的人行横道，应当按照交通信号指示通行；帮助行走不便的行人及时安全通过……
-/
-- 行人在路口或横过道路时的两种过街途径。信号灯义务另核
def branch_5de90f8ca7f2_18 (intersection acrossRoad crosswalk crossingFacility : Bool) : Bool :=
  (intersection || acrossRoad) && (crosswalk || crossingFacility)

theorem rule_5de90f8ca7f2_18 (intersection acrossRoad crosswalk crossingFacility : Bool) :
    branch_5de90f8ca7f2_18 intersection acrossRoad crosswalk crossingFacility = true ↔
      (intersection = true ∨ acrossRoad = true) ∧ (crosswalk = true ∨ crossingFacility = true) := by
  simp [branch_5de90f8ca7f2_18]
example : branch_5de90f8ca7f2_18 true false false true = true := by decide
example : branch_5de90f8ca7f2_18 false false false true = false := by decide
example : branch_5de90f8ca7f2_18 false true false true = true := by decide
example : branch_5de90f8ca7f2_18 false true true false = true := by decide
example : branch_5de90f8ca7f2_18 false true false false = false := by decide

end LocalLaw.«天津市».Rev18

namespace LocalLaw.«天津市».Rev19
open LocalLaw.PairedNorms

/- 原文 · 登记版本节选
第十九条　乘坐公共交通工具、电梯应当先下后上，上下楼梯应当靠右侧通行。
-/
-- 仅核对节选中的同句分段核对义务与义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_19 : Rule :=
  ⟨⟨"乘坐公共交通工具、电梯", .duty, "先下后上"⟩, ⟨"上下楼梯", .duty, "靠右侧通行"⟩⟩
theorem rule_5de90f8ca7f2_19 (a b : Evidence) :
    review check_5de90f8ca7f2_19 a b =
      (interpret check_5de90f8ca7f2_19.first.mode .yes, interpret check_5de90f8ca7f2_19.second.mode .yes) ↔
      (a.applies check_5de90f8ca7f2_19.first = .yes ∧ a.occurrence check_5de90f8ca7f2_19.first = .yes) ∧
      (b.applies check_5de90f8ca7f2_19.second = .yes ∧ b.occurrence check_5de90f8ca7f2_19.second = .yes) :=
  review_iff check_5de90f8ca7f2_19 a b
example : tests check_5de90f8ca7f2_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.«天津市».Rev19

namespace LocalLaw.«天津市».Rev20
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第二十条　使用共享交通工具及相关设施，应当爱护车辆及设施，使用后规范有序停放。
-/
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_20 : Rule :=
  ⟨"使用共享交通工具及相关设施，", .subject, "应当爱护车辆及设施，使用后规范有序停放"⟩
theorem rule_5de90f8ca7f2_20 (e : Evidence) :
    review check_5de90f8ca7f2_20 e = .supports ↔ e.scope check_5de90f8ca7f2_20.lead = .yes ∧
      e.subject check_5de90f8ca7f2_20.lead = .yes ∧ frameMatches check_5de90f8ca7f2_20 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_20 e true = true ∧ found check_5de90f8ca7f2_20 e false = false :=
  support_iff check_5de90f8ca7f2_20 e
example : tests check_5de90f8ca7f2_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.«天津市».Rev20

namespace LocalLaw.«天津市».Rev21
open LocalLaw.Conformity

/- 原文 · 登记版本节选
第二十一条　城乡居民应当遵守社区公共文明行为规范；……
-/
-- 仅核对节选中的遵守执行核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_21 : Rule := ⟨"城乡居民", none, .observe, "社区公共文明行为规范",
    "社区公共文明行为规范", [], none⟩
theorem rule_5de90f8ca7f2_21 (e : Evidence) :
    review check_5de90f8ca7f2_21 e = .unmet ↔ gap check_5de90f8ca7f2_21 e :=
  gap_iff check_5de90f8ca7f2_21 e
example : tests check_5de90f8ca7f2_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.«天津市».Rev21

namespace LocalLaw.«天津市».Rev22
open LocalLaw.Standards

/- 原文 · 登记版本节选
第二十二条　……饲养其他动物，应当遵守相关法律法规，……
-/
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_22 : Rule := ⟨.provisions, "饲养其他动物，", "遵守", "相关法律法规", []⟩
theorem rule_5de90f8ca7f2_22 (e : Evidence) :
    review check_5de90f8ca7f2_22 e = .unmet ↔ gap check_5de90f8ca7f2_22 e :=
  gap_iff check_5de90f8ca7f2_22 e
example : tests check_5de90f8ca7f2_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev22

namespace LocalLaw.«天津市».Rev23
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第二十三条　城乡居民应当文明办理喜庆事宜，倡导勤俭节约，避免攀比和铺张浪费。
-/
-- 仅核对节选中的义务履行逐份记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_23 : Rule :=
  ⟨"城乡居民", .duty, "文明办理喜庆事宜，倡导勤俭节约，避免攀比和铺张浪费"⟩
theorem rule_5de90f8ca7f2_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_5de90f8ca7f2_23 s allSeen xs = positive check_5de90f8ca7f2_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5de90f8ca7f2_23 x) ∧
    (review check_5de90f8ca7f2_23 s allSeen xs = negative check_5de90f8ca7f2_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5de90f8ca7f2_23 xs = .no) :=
  ⟨positive_iff check_5de90f8ca7f2_23 s allSeen xs, negative_iff check_5de90f8ca7f2_23 s allSeen xs⟩
example : tests check_5de90f8ca7f2_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.«天津市».Rev23

namespace LocalLaw.«天津市».Rev24
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第二十四条　殡葬、祭扫活动应当摒弃陈规陋习，抵制封建迷信。
-/
-- 仅核对节选中的应为事项正反记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_24 : Rule :=
  ⟨"殡葬、祭扫活动", .duty, "摒弃陈规陋习，抵制封建迷信"⟩
theorem rule_5de90f8ca7f2_24 (e : Evidence) :
    (review check_5de90f8ca7f2_24 e = present check_5de90f8ca7f2_24.mode ↔ eligible check_5de90f8ca7f2_24 e ∧
      e.confirms check_5de90f8ca7f2_24.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_24.conduct = .no) ∧
    (review check_5de90f8ca7f2_24 e = absent check_5de90f8ca7f2_24.mode ↔ eligible check_5de90f8ca7f2_24 e ∧
      e.confirms check_5de90f8ca7f2_24.conduct = .no ∧ e.refutes check_5de90f8ca7f2_24.conduct = .yes) ∧
    (review check_5de90f8ca7f2_24 e = .conflict ↔ eligible check_5de90f8ca7f2_24 e ∧
      e.confirms check_5de90f8ca7f2_24.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_24.conduct = .yes) :=
  outcomes check_5de90f8ca7f2_24 e
example : tests check_5de90f8ca7f2_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev24

namespace LocalLaw.«天津市».Rev25
open LocalLaw.Criteria

/- 原文 · 登记版本节选
第二十五条　旅游应当遵守下列规定：……
-/
-- 仅核对节选中的分项义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_25 := review .obligation 3
theorem rule_5de90f8ca7f2_25 (xs : List Item) :
    check_5de90f8ca7f2_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5de90f8ca7f2_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5de90f8ca7f2_25 (List.replicate 3 .yes) = .clear := by decide
example : check_5de90f8ca7f2_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_5de90f8ca7f2_25 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.«天津市».Rev25

namespace LocalLaw.«天津市».Rev26
open LocalLaw.Standards

/- 原文 · 登记版本节选
第二十六条　使用互联网应当遵守网络信息管理的法律法规和规定，……
-/
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_26 : Rule := ⟨.provisions, "使用互联网", "遵守", "网络信息管理的法律法规和规定", []⟩
theorem rule_5de90f8ca7f2_26 (e : Evidence) :
    review check_5de90f8ca7f2_26 e = .unmet ↔ gap check_5de90f8ca7f2_26 e :=
  gap_iff check_5de90f8ca7f2_26 e
example : tests check_5de90f8ca7f2_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev26

namespace LocalLaw.«天津市».Rev27

/- 原文 · 登记版本节选
第二十七条　单位和个人应当遵守生态环境……法律法规，履行生态环境保护义务，参与生态文明建设，维护人与自然和谐共生……简约适度、绿色低碳的生活方式……
-/
-- 单位或个人遵守环保法规、履行保护义务并参与生态文明建设
def branch_5de90f8ca7f2_27 (entity person observesLaws protectsEnvironment participates : Bool) : Bool :=
  (entity || person) && (observesLaws && (protectsEnvironment && participates))

theorem rule_5de90f8ca7f2_27 (entity person observesLaws protectsEnvironment participates : Bool) :
    branch_5de90f8ca7f2_27 entity person observesLaws protectsEnvironment participates = true ↔
      (entity = true ∨ person = true) ∧ (observesLaws = true ∧ (protectsEnvironment = true ∧ participates = true)) := by
  simp [branch_5de90f8ca7f2_27]
example : branch_5de90f8ca7f2_27 true false true true true = true := by decide
example : branch_5de90f8ca7f2_27 false false true true true = false := by decide
example : branch_5de90f8ca7f2_27 false true true true true = true := by decide
example : branch_5de90f8ca7f2_27 false true false true true = false := by decide
example : branch_5de90f8ca7f2_27 false true true false true = false := by decide
example : branch_5de90f8ca7f2_27 false true true true false = false := by decide

end LocalLaw.«天津市».Rev27

namespace LocalLaw.«天津市».Rev28
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第二十八条　商品经营者和服务提供者应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益。
-/
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_28 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益"⟩
theorem rule_5de90f8ca7f2_28 (e : Evidence) :
    review check_5de90f8ca7f2_28 e = .supports ↔ e.scope check_5de90f8ca7f2_28.lead = .yes ∧
      e.subject check_5de90f8ca7f2_28.lead = .yes ∧ frameMatches check_5de90f8ca7f2_28 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_28 e true = true ∧ found check_5de90f8ca7f2_28 e false = false :=
  support_iff check_5de90f8ca7f2_28 e
example : tests check_5de90f8ca7f2_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.«天津市».Rev28

namespace LocalLaw.«天津市».Rev29
open LocalLaw.Standards

/- 原文 · 登记版本节选
第二十九条　……客运出租汽车驾驶员应当执行服务标准，……
-/
-- 仅核对节选中的标准规范核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_29 : Rule := ⟨.technical, "客运出租汽车驾驶员", "执行", "服务标准", []⟩
theorem rule_5de90f8ca7f2_29 (e : Evidence) :
    review check_5de90f8ca7f2_29 e = .unmet ↔ gap check_5de90f8ca7f2_29 e :=
  gap_iff check_5de90f8ca7f2_29 e
example : tests check_5de90f8ca7f2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev29

namespace LocalLaw.«天津市».Rev30

/- 原文 · 登记版本节选
第三十条　精神文明建设指导机构的办事机构负责以下工作……将文明行为促进工作纳入群众性精神文明创建活动和年度目标责任考核……分析掌握本行政区域文明行为促进工作情况，总结推广文明行为促进工作先进经验……
-/
-- 指导机构办事机构将促进工作纳入创建活动及年度考核
def branch_5de90f8ca7f2_30 (guidanceOffice includedInCampaign annualAssessment : Bool) : Bool :=
  guidanceOffice && (includedInCampaign && annualAssessment)

theorem rule_5de90f8ca7f2_30 (guidanceOffice includedInCampaign annualAssessment : Bool) :
    branch_5de90f8ca7f2_30 guidanceOffice includedInCampaign annualAssessment = true ↔
      guidanceOffice = true ∧ (includedInCampaign = true ∧ annualAssessment = true) := by
  simp [branch_5de90f8ca7f2_30]
example : branch_5de90f8ca7f2_30 true true true = true := by decide
example : branch_5de90f8ca7f2_30 false true true = false := by decide
example : branch_5de90f8ca7f2_30 true false true = false := by decide
example : branch_5de90f8ca7f2_30 true true false = false := by decide

end LocalLaw.«天津市».Rev30

namespace LocalLaw.«天津市».Rev31
open LocalLaw.Activities

/- 原文 · 登记版本节选
第三十一条　网信部门应当加强网络空间治理，……
-/
-- 仅核对节选中的加强工作。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_31 : Rule := ⟨"网信部门", .strengthen, "网络空间治理"⟩
theorem rule_5de90f8ca7f2_31 (e : Evidence) :
    review check_5de90f8ca7f2_31 e = .missing ↔ gap check_5de90f8ca7f2_31 e :=
  gap_iff check_5de90f8ca7f2_31 e
example : tests check_5de90f8ca7f2_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev31

namespace LocalLaw.«天津市».Rev32
open LocalLaw.JointTasks

/- 原文 · 登记版本节选
第三十二条　发展改革、市场监管等部门应当加强社会信用体系建设，建立完善全市统一的信用信息系统，健全守信联合激励和失信联合惩戒机制，提高全社会诚信意识和信用水平。
-/
-- 仅核对节选中的并列四项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_32 : Rule := ⟨"发展改革、市场监管等部门", "加强社会信用体系建设", "建立完善全市统一的信用信息系统", ["健全守信联合激励和失信联合惩戒机制", "提高全社会诚信意识和信用水平"]⟩
theorem rule_5de90f8ca7f2_32 (x : Record) :
    review check_5de90f8ca7f2_32 x = .missing ↔ gap check_5de90f8ca7f2_32 x :=
  missing_iff check_5de90f8ca7f2_32 x
example : tests check_5de90f8ca7f2_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev32

namespace LocalLaw.«天津市».Rev33

/- 原文 · 登记版本节选
第三十三条　公安机关应当在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育和道德教育，维护社会和谐稳定。公安交通管理部门应当加强道路交通法律法规和安全知识宣传教育……
-/
-- 公安机关在条列工作过程中加强法治与道德教育
def branch_5de90f8ca7f2_33 (police statutoryContext legalEducation ethicsEducation : Bool) : Bool :=
  police && (statutoryContext && (legalEducation && ethicsEducation))

theorem rule_5de90f8ca7f2_33 (police statutoryContext legalEducation ethicsEducation : Bool) :
    branch_5de90f8ca7f2_33 police statutoryContext legalEducation ethicsEducation = true ↔
      police = true ∧ (statutoryContext = true ∧ (legalEducation = true ∧ ethicsEducation = true)) := by
  simp [branch_5de90f8ca7f2_33]
example : branch_5de90f8ca7f2_33 true true true true = true := by decide
example : branch_5de90f8ca7f2_33 false true true true = false := by decide
example : branch_5de90f8ca7f2_33 true false true true = false := by decide
example : branch_5de90f8ca7f2_33 true true false true = false := by decide
example : branch_5de90f8ca7f2_33 true true true false = false := by decide

end LocalLaw.«天津市».Rev33

namespace LocalLaw.«天津市».Rev34
open LocalLaw.JointTasks

/- 原文 · 登记版本节选
第三十四条　民政部门应当提升社区治理水平，推进美丽社区建设；……
-/
-- 仅核对节选中的并列两项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_34 : Rule := ⟨"民政部门", "提升社区治理水平", "推进美丽社区建设", []⟩
theorem rule_5de90f8ca7f2_34 (x : Record) :
    review check_5de90f8ca7f2_34 x = .missing ↔ gap check_5de90f8ca7f2_34 x :=
  missing_iff check_5de90f8ca7f2_34 x
example : tests check_5de90f8ca7f2_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev34

namespace LocalLaw.«天津市».Rev35
open LocalLaw.JointTasks

/- 原文 · 登记版本节选
第三十五条　交通运输部门应当加强对地铁、公共汽车、出租车等公共交通工具运营单位的监督管理，提高从业者职业道德和文明素质，提升文明服务水平。
-/
-- 仅核对节选中的并列三项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_35 : Rule := ⟨"交通运输部门", "加强对地铁、公共汽车、出租车等公共交通工具运营单位的监督管理", "提高从业者职业道德和文明素质", ["提升文明服务水平"]⟩
theorem rule_5de90f8ca7f2_35 (x : Record) :
    review check_5de90f8ca7f2_35 x = .missing ↔ gap check_5de90f8ca7f2_35 x :=
  missing_iff check_5de90f8ca7f2_35 x
example : tests check_5de90f8ca7f2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev35

namespace LocalLaw.«天津市».Rev36
open LocalLaw.JointTasks

/- 原文 · 登记版本节选
第三十六条　农业农村部门应当培育乡风文明，提升农民精神风貌，推进美丽乡村建设。
-/
-- 仅核对节选中的并列三项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_36 : Rule := ⟨"农业农村部门", "培育乡风文明", "提升农民精神风貌", ["推进美丽乡村建设"]⟩
theorem rule_5de90f8ca7f2_36 (x : Record) :
    review check_5de90f8ca7f2_36 x = .missing ↔ gap check_5de90f8ca7f2_36 x :=
  missing_iff check_5de90f8ca7f2_36 x
example : tests check_5de90f8ca7f2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev36

namespace LocalLaw.«天津市».Rev37
open LocalLaw.CaseRoles

/- 原文 · 登记版本节选
第三十七条　商务、文化和旅游、城市管理等部门，应当将文明服务纳入行业服务标准，……
-/
-- 仅核对节选中的将字限定与同案行为核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_37 : Rule :=
  ⟨"商务、文化和旅游、城市管理等部门，", false, .object, "文明服务", "纳入", "行业服务标准"⟩
theorem rule_5de90f8ca7f2_37 (e : Evidence) :
    review check_5de90f8ca7f2_37 e = .matched ↔ confirmed check_5de90f8ca7f2_37 e :=
  matched_iff check_5de90f8ca7f2_37 e
example : tests check_5de90f8ca7f2_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.«天津市».Rev37

namespace LocalLaw.«天津市».Rev38
open LocalLaw.Guidance

/- 原文 · 登记版本节选
第三十八条　学校和其他教育机构，应当结合自身特点，开展文明校园创建和文明教育实践活动，……
-/
-- 仅核对节选中的结合特定情况办理。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_38 : Rule := ⟨"学校和其他教育机构，", .consider, "结合自身特点", "开展文明校园创建和文明教育实践活动"⟩
theorem rule_5de90f8ca7f2_38 (e : Evidence) :
    review check_5de90f8ca7f2_38 e = .missing ↔ gap check_5de90f8ca7f2_38 e :=
  gap_iff check_5de90f8ca7f2_38 e
example : tests check_5de90f8ca7f2_38 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.«天津市».Rev38

namespace LocalLaw.«天津市».Rev39
open LocalLaw.Reach

/- 原文 · 登记版本节选
第三十九条　居民委员会、村民委员会应当组织实施居民公约、村规民约，引导文明行为，劝阻不文明行为，宣传文明先进典型。
-/
-- 仅核对节选中的村居委员会职责。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_39 : Rule := ⟨.committees, "居民委员会、村民委员会", "组织实施居民公约、村规民约，引导文明行为，劝阻不文明行为，宣传文明先进典型", false⟩
theorem rule_5de90f8ca7f2_39 (xs : List Entry) :
    review check_5de90f8ca7f2_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5de90f8ca7f2_39 x :=
  witness _ _
example : tests check_5de90f8ca7f2_39 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«天津市».Rev39

namespace LocalLaw.«天津市».Rev40
open LocalLaw.Qualifiers

/- 原文 · 登记版本节选
第四十条　……机场、车站、港口、码头等应当规范设置购票区、等候区、出入通道，……
-/
-- 仅核对节选中的办理程度核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_40 : Rule := ⟨"机场、车站、港口、码头等", .quality, "规范", "设置购票区、等候区、出入通道"⟩
theorem rule_5de90f8ca7f2_40 (e : Evidence) :
    review check_5de90f8ca7f2_40 e = .met ↔ fulfilled check_5de90f8ca7f2_40 e :=
  met_iff check_5de90f8ca7f2_40 e
example : tests check_5de90f8ca7f2_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev40

namespace LocalLaw.«天津市».Rev41
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第四十一条　报刊、广播、电视及网络媒体和户外广告设施经营管理单位应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，褒扬和宣传文明行为，曝光和批评不文明行为。
-/
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_41 : Rule :=
  ⟨"报刊、广播、电视及网络媒体和户外广告设施经营管理单位", .subject, "应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，褒扬和宣传文明行为，曝光和批评不文明行为"⟩
theorem rule_5de90f8ca7f2_41 (e : Evidence) :
    review check_5de90f8ca7f2_41 e = .supports ↔ e.scope check_5de90f8ca7f2_41.lead = .yes ∧
      e.subject check_5de90f8ca7f2_41.lead = .yes ∧ frameMatches check_5de90f8ca7f2_41 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_41 e true = true ∧ found check_5de90f8ca7f2_41 e false = false :=
  support_iff check_5de90f8ca7f2_41 e
example : tests check_5de90f8ca7f2_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.«天津市».Rev41

namespace LocalLaw.«天津市».Rev42

/- 原文 · 登记版本节选
第四十二条　单位和个人有权通过电话、信函、电子邮件、提供视频或者照片等方式举报、投诉不文明行为和不履行文明行为促进工作职责的单位及工作人员，对文明行为促进工作提出意见和建议……
-/
-- 举报投诉权的主体与事由。履职事项限本条所指单位及人员
def branch_5de90f8ca7f2_42 (entity person uncivilConduct unfulfilledDuty : Bool) : Bool :=
  (entity || person) && (uncivilConduct || unfulfilledDuty)

theorem rule_5de90f8ca7f2_42 (entity person uncivilConduct unfulfilledDuty : Bool) :
    branch_5de90f8ca7f2_42 entity person uncivilConduct unfulfilledDuty = true ↔
      (entity = true ∨ person = true) ∧ (uncivilConduct = true ∨ unfulfilledDuty = true) := by
  simp [branch_5de90f8ca7f2_42]
example : branch_5de90f8ca7f2_42 true false false true = true := by decide
example : branch_5de90f8ca7f2_42 false false false true = false := by decide
example : branch_5de90f8ca7f2_42 false true false true = true := by decide
example : branch_5de90f8ca7f2_42 false true true false = true := by decide
example : branch_5de90f8ca7f2_42 false true false false = false := by decide

end LocalLaw.«天津市».Rev42

namespace LocalLaw.«天津市».Rev43

/- 原文 · 登记版本节选
第四十三条　……文化和旅游、市场监管等部门应当向社会公布受理举报、投诉的方式和途径。接到举报、投诉和意见建议的部门，应当依法及时调查处理，并将处理结果告知有关单位和个人。对举报人、投诉……
-/
-- 有关部门公开受理举报投诉的方式和途径
def branch_5de90f8ca7f2_43 (namedOffice publicIntake methods channels : Bool) : Bool :=
  namedOffice && (publicIntake && (methods && channels))

theorem rule_5de90f8ca7f2_43 (namedOffice publicIntake methods channels : Bool) :
    branch_5de90f8ca7f2_43 namedOffice publicIntake methods channels = true ↔
      namedOffice = true ∧ (publicIntake = true ∧ (methods = true ∧ channels = true)) := by
  simp [branch_5de90f8ca7f2_43]
example : branch_5de90f8ca7f2_43 true true true true = true := by decide
example : branch_5de90f8ca7f2_43 false true true true = false := by decide
example : branch_5de90f8ca7f2_43 true false true true = false := by decide
example : branch_5de90f8ca7f2_43 true true false true = false := by decide
example : branch_5de90f8ca7f2_43 true true true false = false := by decide

end LocalLaw.«天津市».Rev43

namespace LocalLaw.«天津市».Rev44
open LocalLaw.CaseRoles

/- 原文 · 登记版本节选
第四十四条　精神文明建设指导机构在开展精神文明建设先进典型评选表彰活动中，应当将文明行为表现情况作为评选标准和推选条件。
-/
-- 仅核对节选中的将字限定与同案行为核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_44 : Rule :=
  ⟨"精神文明建设指导机构在开展精神文明建设先进典型评选表彰活动中，", false, .object, "文明行为表现情况", "作为", "评选标准和推选条件"⟩
theorem rule_5de90f8ca7f2_44 (e : Evidence) :
    review check_5de90f8ca7f2_44 e = .matched ↔ confirmed check_5de90f8ca7f2_44 e :=
  matched_iff check_5de90f8ca7f2_44 e
example : tests check_5de90f8ca7f2_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.«天津市».Rev44

namespace LocalLaw.«天津市».Rev45
open LocalLaw.Participation

/- 原文 · 登记版本节选
第四十五条　机关、企业事业单位和其他组织应当支持其工作人员、成员参与文明行为促进工作，……
-/
-- 仅核对节选中的支持职责核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_45 : Rule := ⟨"机关、企业事业单位和其他组织", .assistance, "支持", "其工作人员、成员参与文明行为促进工作"⟩
theorem rule_5de90f8ca7f2_45 (e : Evidence) :
    review check_5de90f8ca7f2_45 e = .met ↔ fulfilled check_5de90f8ca7f2_45 e :=
  met_iff check_5de90f8ca7f2_45 e
example : tests check_5de90f8ca7f2_45 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev45

namespace LocalLaw.«天津市».Rev46
open LocalLaw.ActionBasis

/- 原文 · 登记版本节选
第四十六条　……获得市级以上文明家庭等荣誉称号的，按照有关规定享受优待政策。
-/
-- 仅核对节选中的明列依据与办理记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_46 : Rule :=
  ⟨"获得市级以上文明家庭等荣誉称号的，", .record, .rule, "按照有关规定", "享受优待政策"⟩
theorem rule_5de90f8ca7f2_46 (e : Evidence) :
    review check_5de90f8ca7f2_46 e = .matched ↔ confirmed check_5de90f8ca7f2_46 e :=
  matched_iff check_5de90f8ca7f2_46 e
example : tests check_5de90f8ca7f2_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.«天津市».Rev46

namespace LocalLaw.«天津市».Rev47
open LocalLaw.PolicyScope

/- 原文 · 登记版本节选
第四十七条　倡导和鼓励单位、个人积极参与志愿服务活动。……
-/
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_47 : Rule := ⟨"", [.advocate, .encourage], .none, "单位、个人积极参与志愿服务活动"⟩
theorem rule_5de90f8ca7f2_47 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_47 e cs = .matchesText ↔ applies check_5de90f8ca7f2_47 e cs :=
  matches_iff check_5de90f8ca7f2_47 e cs
example : tests check_5de90f8ca7f2_47 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.«天津市».Rev47

namespace LocalLaw.«天津市».Rev48
open LocalLaw.PolicyScope

/- 原文 · 登记版本节选
第四十八条　倡导和鼓励个人无偿献血、自愿捐献人体组织和器官。……
-/
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_48 : Rule := ⟨"", [.advocate, .encourage], .none, "个人无偿献血、自愿捐献人体组织和器官"⟩
theorem rule_5de90f8ca7f2_48 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_48 e cs = .matchesText ↔ applies check_5de90f8ca7f2_48 e cs :=
  matches_iff check_5de90f8ca7f2_48 e cs
example : tests check_5de90f8ca7f2_48 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.«天津市».Rev48

namespace LocalLaw.«天津市».Rev49
open LocalLaw.PolicyScope

/- 原文 · 登记版本节选
第四十九条　鼓励见义勇为行为，保护和奖励见义勇为人员。……
-/
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_49 : Rule := ⟨"", [.encourage], .none, "见义勇为行为，保护和奖励见义勇为人员"⟩
theorem rule_5de90f8ca7f2_49 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_49 e cs = .matchesText ↔ applies check_5de90f8ca7f2_49 e cs :=
  matches_iff check_5de90f8ca7f2_49 e cs
example : tests check_5de90f8ca7f2_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.«天津市».Rev49

namespace LocalLaw.«天津市».Rev50
open LocalLaw.PolicyScope

/- 原文 · 登记版本节选
第五十条　倡导和鼓励单位、个人开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动。……
-/
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_50 : Rule := ⟨"", [.advocate, .encourage], .none, "单位、个人开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动"⟩
theorem rule_5de90f8ca7f2_50 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_50 e cs = .matchesText ↔ applies check_5de90f8ca7f2_50 e cs :=
  matches_iff check_5de90f8ca7f2_50 e cs
example : tests check_5de90f8ca7f2_50 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.«天津市».Rev50

namespace LocalLaw.«天津市».Rev51
open LocalLaw.JointTasks

/- 原文 · 登记版本节选
第五十一条　行政执法部门应当加强对执法人员的管理和培训，提高执法人员文明执法能力和水平。
-/
-- 仅核对节选中的并列两项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_51 : Rule := ⟨"行政执法部门", "加强对执法人员的管理和培训", "提高执法人员文明执法能力和水平", []⟩
theorem rule_5de90f8ca7f2_51 (x : Record) :
    review check_5de90f8ca7f2_51 x = .missing ↔ gap check_5de90f8ca7f2_51 x :=
  missing_iff check_5de90f8ca7f2_51 x
example : tests check_5de90f8ca7f2_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev51

namespace LocalLaw.«天津市».Rev52
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第五十二条　执法人员应当规范、文明执法。……
-/
-- 仅核对节选中的应为事项正反记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_52 : Rule :=
  ⟨"执法人员", .duty, "规范、文明执法"⟩
theorem rule_5de90f8ca7f2_52 (e : Evidence) :
    (review check_5de90f8ca7f2_52 e = present check_5de90f8ca7f2_52.mode ↔ eligible check_5de90f8ca7f2_52 e ∧
      e.confirms check_5de90f8ca7f2_52.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_52.conduct = .no) ∧
    (review check_5de90f8ca7f2_52 e = absent check_5de90f8ca7f2_52.mode ↔ eligible check_5de90f8ca7f2_52 e ∧
      e.confirms check_5de90f8ca7f2_52.conduct = .no ∧ e.refutes check_5de90f8ca7f2_52.conduct = .yes) ∧
    (review check_5de90f8ca7f2_52 e = .conflict ↔ eligible check_5de90f8ca7f2_52 e ∧
      e.confirms check_5de90f8ca7f2_52.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_52.conduct = .yes) :=
  outcomes check_5de90f8ca7f2_52 e
example : tests check_5de90f8ca7f2_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev52

namespace LocalLaw.«天津市».Rev53
open LocalLaw.Measures

/- 原文 · 登记版本节选
第五十三条　……行政执法部门应当建立查处不文明行为的执法信息共享机制。……
-/
-- 仅核对节选中的建立或设立事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_53 : Rule := ⟨.establish, "行政执法部门", "查处不文明行为的执法信息共享机制"⟩
theorem rule_5de90f8ca7f2_53 (e : Evidence) :
    review check_5de90f8ca7f2_53 e = .missing ↔ gap check_5de90f8ca7f2_53 e :=
  gap_iff check_5de90f8ca7f2_53 e
example : tests check_5de90f8ca7f2_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.«天津市».Rev53

namespace LocalLaw.«天津市».Rev54

/- 原文 · 登记版本节选
第五十四条　行政执法人员处罚不文明行为，可以根据执法需要，依法要求行为人提供姓名或者名称、地址。行为人拒不提供的，执法部门可提请公安机关协助核查……
-/
-- 依法要求提供身份地址资料遭拒后可提请协助核查，保留裁量
def branch_5de90f8ca7f2_54 (officer penalizing need lawfulRequest refused : Bool) : Bool :=
  officer && (penalizing && (need && (lawfulRequest && refused)))

theorem rule_5de90f8ca7f2_54 (officer penalizing need lawfulRequest refused : Bool) :
    branch_5de90f8ca7f2_54 officer penalizing need lawfulRequest refused = true ↔
      officer = true ∧ (penalizing = true ∧ (need = true ∧ (lawfulRequest = true ∧ refused = true))) := by
  simp [branch_5de90f8ca7f2_54]
example : branch_5de90f8ca7f2_54 true true true true true = true := by decide
example : branch_5de90f8ca7f2_54 false true true true true = false := by decide
example : branch_5de90f8ca7f2_54 true false true true true = false := by decide
example : branch_5de90f8ca7f2_54 true true false true true = false := by decide
example : branch_5de90f8ca7f2_54 true true true false true = false := by decide
example : branch_5de90f8ca7f2_54 true true true true false = false := by decide

end LocalLaw.«天津市».Rev54

namespace LocalLaw.«天津市».Rev55
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第五十五条　有下列行为之一不听劝阻的，由接到报警的公安机关责令改正，拒不改正的处五十元以上二百元以下罚款：……
-/
-- 只核对列举情形是否命中，另核处罚前件、例外及其他责任。
def check_5de90f8ca7f2_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5de90f8ca7f2_55 (x1 x2 x3 x4 x5 : Bool) :
    check_5de90f8ca7f2_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5de90f8ca7f2_55, and_assoc]
example : (check_5de90f8ca7f2_55 false false false false false, check_5de90f8ca7f2_55 false false false false true, check_5de90f8ca7f2_55 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.«天津市».Rev55

namespace LocalLaw.«天津市».Rev56
open LocalLaw.ActingAuthority

/- 原文 · 登记版本节选
第五十六条　在英雄烈士纪念设施内从事有损纪念英雄烈士环境和氛围的活动不听劝阻的，由设施的主管部门给予批评教育，责令改正。……
-/
-- 仅核对节选中的明列经办方与办理记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_56 : Rule :=
  ⟨"在英雄烈士纪念设施内从事有损纪念英雄烈士环境和氛围的活动不听劝阻的，", "设施的主管部门", .listed, "给予批评教育，责令改正"⟩
theorem rule_5de90f8ca7f2_56 (e : Evidence) :
    recorded check_5de90f8ca7f2_56 e = true ↔ e.inScope check_5de90f8ca7f2_56.context = true ∧
      e.sameMatter = true ∧ required check_5de90f8ca7f2_56 e :=
  recorded_iff check_5de90f8ca7f2_56 e
example : tests check_5de90f8ca7f2_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.«天津市».Rev56

namespace LocalLaw.«天津市».Rev57

/- 原文 · 登记版本节选
第五十七条　观看体育比赛、文艺演出，辱骂运动员、教练员、裁判员、演职员等人员或者毁坏设施的，由公安机关……处二百元罚款；构成违反治安管理行为的，由公安机关依法处理……
-/
-- 观赛观演时辱骂列举人员或损坏设施的改正事由，另行处罚从略
def branch_5de90f8ca7f2_57 (spectator sports performance insult damage : Bool) : Bool :=
  spectator && ((sports || performance) && (insult || damage))

theorem rule_5de90f8ca7f2_57 (spectator sports performance insult damage : Bool) :
    branch_5de90f8ca7f2_57 spectator sports performance insult damage = true ↔
      spectator = true ∧ ((sports = true ∨ performance = true) ∧ (insult = true ∨ damage = true)) := by
  simp [branch_5de90f8ca7f2_57]
example : branch_5de90f8ca7f2_57 true false true false true = true := by decide
example : branch_5de90f8ca7f2_57 false false true false true = false := by decide
example : branch_5de90f8ca7f2_57 true true false false true = true := by decide
example : branch_5de90f8ca7f2_57 true false false false true = false := by decide
example : branch_5de90f8ca7f2_57 true false true true false = true := by decide
example : branch_5de90f8ca7f2_57 true false true false false = false := by decide

end LocalLaw.«天津市».Rev57

namespace LocalLaw.«天津市».Rev59
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第五十九条　有下列行为之一的，由公安交通管理部门处五十元罚款：……
-/
-- 只核对列举情形是否命中，另核处罚前件、例外及其他责任。
def check_5de90f8ca7f2_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5de90f8ca7f2_59 (x1 x2 : Bool) :
    check_5de90f8ca7f2_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5de90f8ca7f2_59]
example : (check_5de90f8ca7f2_59 false false, check_5de90f8ca7f2_59 false true, check_5de90f8ca7f2_59 true false) =
    (false, true, true) := by decide

end LocalLaw.«天津市».Rev59

namespace LocalLaw.«天津市».Rev60
open LocalLaw.Criteria

/- 原文 · 登记版本节选
第六十条　驾驶机动车有下列行为之一的，由公安交通管理部门依照道路交通安全法律法规予以处罚：……
-/
-- 仅核对节选中的列举情形之一。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_60 := review .alternative 5
theorem rule_5de90f8ca7f2_60 (xs : List Item) :
    check_5de90f8ca7f2_60 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_5de90f8ca7f2_60 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_5de90f8ca7f2_60 (List.replicate 5 .no) = .clear := by decide
example : check_5de90f8ca7f2_60 (List.replicate 5 .unknown) = .pending := by decide
example : check_5de90f8ca7f2_60 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.«天津市».Rev60

namespace LocalLaw.«天津市».Rev61
open LocalLaw.Referrals

/- 原文 · 登记版本节选
第六十一条　……构成犯罪的，依法追究刑事责任。
-/
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_61 : Rule := ⟨"5de90f8ca7f2_61", .criminal, "构成犯罪的"⟩
theorem rule_5de90f8ca7f2_61 (x : Evidence) :
    review check_5de90f8ca7f2_61 x = .criminal ↔ supported check_5de90f8ca7f2_61 x :=
  supported_iff check_5de90f8ca7f2_61 x
example : tests check_5de90f8ca7f2_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.«天津市».Rev61

namespace LocalLaw.«天津市».Rev62
open LocalLaw.Referrals

/- 原文 · 登记版本节选
第六十二条　……构成犯罪的，依法追究刑事责任。
-/
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_62 : Rule := ⟨"5de90f8ca7f2_62", .criminal, "构成犯罪的"⟩
theorem rule_5de90f8ca7f2_62 (x : Evidence) :
    review check_5de90f8ca7f2_62 x = .criminal ↔ supported check_5de90f8ca7f2_62 x :=
  supported_iff check_5de90f8ca7f2_62 x
example : tests check_5de90f8ca7f2_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.«天津市».Rev62

namespace LocalLaw.«天津市».Rev63
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第六十三条　……五十元以上二百元以下罚款……
-/
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_63 := inBand 5000 20000
theorem rule_5de90f8ca7f2_63 (fen : Nat) :
    check_5de90f8ca7f2_63 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5de90f8ca7f2_63 4999, check_5de90f8ca7f2_63 5000, check_5de90f8ca7f2_63 20000, check_5de90f8ca7f2_63 20001) =
    (false, true, true, false) := by decide

end LocalLaw.«天津市».Rev63

namespace LocalLaw.«天津市».Rev64
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第六十四条　……五十元以上二百元以下罚款……
-/
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_64 := inBand 5000 20000
theorem rule_5de90f8ca7f2_64 (fen : Nat) :
    check_5de90f8ca7f2_64 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5de90f8ca7f2_64 4999, check_5de90f8ca7f2_64 5000, check_5de90f8ca7f2_64 20000, check_5de90f8ca7f2_64 20001) =
    (false, true, true, false) := by decide

end LocalLaw.«天津市».Rev64

namespace LocalLaw.«天津市».Rev65

/- 原文 · 登记版本节选
第六十五条　乱涂、乱画、乱刻，随意张贴、喷涂广告，由城市管理部门责令清除……元以下罚款；情节严重的……的，由城市管理部门责令……
-/
-- 涂画刻写或随意张贴喷涂广告时由城管责令清除，罚款分支另核
def branch_5de90f8ca7f2_65 (graffiti unregulatedAds cityOffice ordersRemoval : Bool) : Bool :=
  (graffiti || unregulatedAds) && (cityOffice && ordersRemoval)

theorem rule_5de90f8ca7f2_65 (graffiti unregulatedAds cityOffice ordersRemoval : Bool) :
    branch_5de90f8ca7f2_65 graffiti unregulatedAds cityOffice ordersRemoval = true ↔
      (graffiti = true ∨ unregulatedAds = true) ∧ (cityOffice = true ∧ ordersRemoval = true) := by
  simp [branch_5de90f8ca7f2_65]
example : branch_5de90f8ca7f2_65 true false true true = true := by decide
example : branch_5de90f8ca7f2_65 false false true true = false := by decide
example : branch_5de90f8ca7f2_65 false true true true = true := by decide
example : branch_5de90f8ca7f2_65 false true false true = false := by decide
example : branch_5de90f8ca7f2_65 false true true false = false := by decide

end LocalLaw.«天津市».Rev65

namespace LocalLaw.«天津市».Rev66

/- 原文 · 登记版本节选
第六十六条　在建成区露天焚烧落叶、秸秆……的，由城市管理部门责令……处五百元以上二千元以下罚款；在其他区域露天焚烧的，由生态环境部门……
-/
-- 建成区露天焚烧所列产烟物质的主管机关和改正要求
def branch_5de90f8ca7f2_66 (builtArea outdoorBurn smokeMaterial cityOffice ordersCorrection : Bool) : Bool :=
  builtArea && (outdoorBurn && (smokeMaterial && (cityOffice && ordersCorrection)))

theorem rule_5de90f8ca7f2_66 (builtArea outdoorBurn smokeMaterial cityOffice ordersCorrection : Bool) :
    branch_5de90f8ca7f2_66 builtArea outdoorBurn smokeMaterial cityOffice ordersCorrection = true ↔
      builtArea = true ∧ (outdoorBurn = true ∧ (smokeMaterial = true ∧ (cityOffice = true ∧ ordersCorrection = true))) := by
  simp [branch_5de90f8ca7f2_66]
example : branch_5de90f8ca7f2_66 true true true true true = true := by decide
example : branch_5de90f8ca7f2_66 false true true true true = false := by decide
example : branch_5de90f8ca7f2_66 true false true true true = false := by decide
example : branch_5de90f8ca7f2_66 true true false true true = false := by decide
example : branch_5de90f8ca7f2_66 true true true false true = false := by decide
example : branch_5de90f8ca7f2_66 true true true true false = false := by decide

end LocalLaw.«天津市».Rev66

namespace LocalLaw.«天津市».Rev67
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第六十七条　……五千元以上二万元以下罚款……
-/
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_67 := inBand 500000 2000000
theorem rule_5de90f8ca7f2_67 (fen : Nat) :
    check_5de90f8ca7f2_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5de90f8ca7f2_67 499999, check_5de90f8ca7f2_67 500000, check_5de90f8ca7f2_67 2000000, check_5de90f8ca7f2_67 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.«天津市».Rev67

namespace LocalLaw.«天津市».Rev68

/- 原文 · 登记版本节选
第六十八条　违反规定猎捕野生动物的，按照野生动物保护法律法规予以处罚……
-/
-- 违规猎捕野生动物时处罚转引的法规范围
def branch_5de90f8ca7f2_68 (wildAnimal unlawfulHunt wildlifeLawApplied : Bool) : Bool :=
  wildAnimal && (unlawfulHunt && wildlifeLawApplied)

theorem rule_5de90f8ca7f2_68 (wildAnimal unlawfulHunt wildlifeLawApplied : Bool) :
    branch_5de90f8ca7f2_68 wildAnimal unlawfulHunt wildlifeLawApplied = true ↔
      wildAnimal = true ∧ (unlawfulHunt = true ∧ wildlifeLawApplied = true) := by
  simp [branch_5de90f8ca7f2_68]
example : branch_5de90f8ca7f2_68 true true true = true := by decide
example : branch_5de90f8ca7f2_68 false true true = false := by decide
example : branch_5de90f8ca7f2_68 true false true = false := by decide
example : branch_5de90f8ca7f2_68 true true false = false := by decide

end LocalLaw.«天津市».Rev68

namespace LocalLaw.«天津市».Rev69
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第六十九条　……二百元以上二千元以下罚款……
-/
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_69 := inBand 20000 200000
theorem rule_5de90f8ca7f2_69 (fen : Nat) :
    check_5de90f8ca7f2_69 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5de90f8ca7f2_69 19999, check_5de90f8ca7f2_69 20000, check_5de90f8ca7f2_69 200000, check_5de90f8ca7f2_69 200001) =
    (false, true, true, false) := by decide

end LocalLaw.«天津市».Rev69

namespace LocalLaw.«天津市».Rev70

/- 原文 · 登记版本节选
第七十条　违反规定在建成区的居民区内饲养家禽、家畜、鸽子的，由城市管理部门责令限期改正……不改正的，予以没收……元以上五百元以下罚款……
-/
-- 建成区居民区违规饲养列举动物，限期届满未改正才进入没收分支
def branch_5de90f8ca7f2_70 (builtArea residentialZone forbiddenKeeping overdue uncorrected : Bool) : Bool :=
  builtArea && (residentialZone && (forbiddenKeeping && (overdue && uncorrected)))

theorem rule_5de90f8ca7f2_70 (builtArea residentialZone forbiddenKeeping overdue uncorrected : Bool) :
    branch_5de90f8ca7f2_70 builtArea residentialZone forbiddenKeeping overdue uncorrected = true ↔
      builtArea = true ∧ (residentialZone = true ∧ (forbiddenKeeping = true ∧ (overdue = true ∧ uncorrected = true))) := by
  simp [branch_5de90f8ca7f2_70]
example : branch_5de90f8ca7f2_70 true true true true true = true := by decide
example : branch_5de90f8ca7f2_70 false true true true true = false := by decide
example : branch_5de90f8ca7f2_70 true false true true true = false := by decide
example : branch_5de90f8ca7f2_70 true true false true true = false := by decide
example : branch_5de90f8ca7f2_70 true true true false true = false := by decide
example : branch_5de90f8ca7f2_70 true true true true false = false := by decide

end LocalLaw.«天津市».Rev70

namespace LocalLaw.«天津市».Rev71
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第七十一条　……一百元以上五百元以下罚款……
-/
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_71 := inBand 10000 50000
theorem rule_5de90f8ca7f2_71 (fen : Nat) :
    check_5de90f8ca7f2_71 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5de90f8ca7f2_71 9999, check_5de90f8ca7f2_71 10000, check_5de90f8ca7f2_71 50000, check_5de90f8ca7f2_71 50001) =
    (false, true, true, false) := by decide

end LocalLaw.«天津市».Rev71

namespace LocalLaw.«天津市».Rev72

/- 原文 · 登记版本节选
第七十二条　在殡葬、祭扫中有下列行为之一的，由街道办事处、乡镇人民政府责令改正，拒不改正的，处二千元罚款；构成违反治安管理行为的，由公安机关依法予以处罚……用品，搭设灵棚，吹打念经，“送路”的……
-/
-- 殡葬或祭扫中列明行为被责令改正后拒改的处罚前件，治安责任另核
def branch_5de90f8ca7f2_72 (funeral memorial listedAct correctionOrdered refusal : Bool) : Bool :=
  (funeral || memorial) && (listedAct && (correctionOrdered && refusal))

theorem rule_5de90f8ca7f2_72 (funeral memorial listedAct correctionOrdered refusal : Bool) :
    branch_5de90f8ca7f2_72 funeral memorial listedAct correctionOrdered refusal = true ↔
      (funeral = true ∨ memorial = true) ∧ (listedAct = true ∧ (correctionOrdered = true ∧ refusal = true)) := by
  simp [branch_5de90f8ca7f2_72]
example : branch_5de90f8ca7f2_72 true false true true true = true := by decide
example : branch_5de90f8ca7f2_72 false false true true true = false := by decide
example : branch_5de90f8ca7f2_72 false true true true true = true := by decide
example : branch_5de90f8ca7f2_72 false true false true true = false := by decide
example : branch_5de90f8ca7f2_72 false true true false true = false := by decide
example : branch_5de90f8ca7f2_72 false true true true false = false := by decide

end LocalLaw.«天津市».Rev72

namespace LocalLaw.«天津市».Rev74

/- 原文 · 登记版本节选
第七十四条　……申请参加与文明行为促进工作相关的社会服务。行政执法部门可以根据违法行为和社会服务岗位设置的实际情况，安排违法行为人参加一定时长的社会服务；违法行为人参加并完成相应的社会……
-/
-- 应受罚款者可申请参加相关社会服务，申请不自动抵免罚款
def branch_5de90f8ca7f2_74 (violation fineDue applicant relevantService : Bool) : Bool :=
  violation && (fineDue && (applicant && relevantService))

theorem rule_5de90f8ca7f2_74 (violation fineDue applicant relevantService : Bool) :
    branch_5de90f8ca7f2_74 violation fineDue applicant relevantService = true ↔
      violation = true ∧ (fineDue = true ∧ (applicant = true ∧ relevantService = true)) := by
  simp [branch_5de90f8ca7f2_74]
example : branch_5de90f8ca7f2_74 true true true true = true := by decide
example : branch_5de90f8ca7f2_74 false true true true = false := by decide
example : branch_5de90f8ca7f2_74 true false true true = false := by decide
example : branch_5de90f8ca7f2_74 true true false true = false := by decide
example : branch_5de90f8ca7f2_74 true true true false = false := by decide

end LocalLaw.«天津市».Rev74

namespace LocalLaw.«天津市».Rev75
open LocalLaw.Conditional

/- 原文 · 登记版本节选
第七十五条　……不文明行为实施人对劝阻者进行辱骂、推搡、威胁的，相关行政执法部门应当对其不文明行为依法从重处罚。……
-/
-- 仅核对节选中的条件义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_75 : Clause := .duty "不文明行为实施人对劝阻者进行辱骂、推搡、威胁的" "相关行政执法部门" "对其不文明行为依法从重处罚"
theorem rule_5de90f8ca7f2_75 (f : Key → Fact) :
    evaluate check_5de90f8ca7f2_75 f = .opposed ↔ Opposed check_5de90f8ca7f2_75 f :=
  opposed_iff _ _
example : probes check_5de90f8ca7f2_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.«天津市».Rev75

namespace LocalLaw.«天津市».Rev76

/- 原文 · 登记版本节选
第七十六条　实施不文明行为屡教不改的，依法从重处罚;恶意连续或者多次实施不文明行为的，由公安机关依法处理……
-/
-- 恶意连续或多次实施不文明行为的公安处理分支
def branch_5de90f8ca7f2_76 (uncivil malicious consecutive repeated : Bool) : Bool :=
  uncivil && (malicious && (consecutive || repeated))

theorem rule_5de90f8ca7f2_76 (uncivil malicious consecutive repeated : Bool) :
    branch_5de90f8ca7f2_76 uncivil malicious consecutive repeated = true ↔
      uncivil = true ∧ (malicious = true ∧ (consecutive = true ∨ repeated = true)) := by
  simp [branch_5de90f8ca7f2_76]
example : branch_5de90f8ca7f2_76 true true false true = true := by decide
example : branch_5de90f8ca7f2_76 false true false true = false := by decide
example : branch_5de90f8ca7f2_76 true false false true = false := by decide
example : branch_5de90f8ca7f2_76 true true true false = true := by decide
example : branch_5de90f8ca7f2_76 true true false false = false := by decide

end LocalLaw.«天津市».Rev76

namespace LocalLaw.«天津市».Rev77
open LocalLaw.Conditional

/- 原文 · 登记版本节选
第七十七条　行政执法部门对不文明行为作出处罚的，应当按照规定将处罚情况录入信用信息系统。……
-/
-- 仅核对节选中的条件义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_77 : Clause := .duty "行政执法部门对不文明行为作出处罚的" "" "按照规定将处罚情况录入信用信息系统"
theorem rule_5de90f8ca7f2_77 (f : Key → Fact) :
    evaluate check_5de90f8ca7f2_77 f = .opposed ↔ Opposed check_5de90f8ca7f2_77 f :=
  opposed_iff _ _
example : probes check_5de90f8ca7f2_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.«天津市».Rev77

namespace LocalLaw.«天津市».Rev78
open LocalLaw.CrossReferences

/- 原文 · 登记版本节选
第七十八条　违反本条例的其他行为，法律法规有处罚规定的，从其规定。
-/
-- 仅核对节选中的处罚转致核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_78 : Rule := ⟨"违反本条例的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_5de90f8ca7f2_78 (e : Evidence) :
    review check_5de90f8ca7f2_78 e = .refer ↔ directs check_5de90f8ca7f2_78 e :=
  refer_iff check_5de90f8ca7f2_78 e
example : tests check_5de90f8ca7f2_78 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.«天津市».Rev78

namespace LocalLaw.«天津市».Rev79
open LocalLaw.Permissions

/- 原文 · 登记版本节选
第七十九条　被处罚人对行政执法部门作出的处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
-/
-- 仅核对节选中的条件许可行为。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_79 : Rule := ⟨.may, some "被处罚人对行政执法部门作出的处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_5de90f8ca7f2_79 (x : Request) :
    basis check_5de90f8ca7f2_79 x = .allowed ↔ established check_5de90f8ca7f2_79 x :=
  basis_iff check_5de90f8ca7f2_79 x
example : tests check_5de90f8ca7f2_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.«天津市».Rev79

namespace LocalLaw.«天津市».Rev80
open LocalLaw.Referrals

/- 原文 · 登记版本节选
第八十条　……构成犯罪的，依法追究刑事责任。
-/
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_80 : Rule := ⟨"5de90f8ca7f2_80", .criminal, "构成犯罪的"⟩
theorem rule_5de90f8ca7f2_80 (x : Evidence) :
    review check_5de90f8ca7f2_80 x = .criminal ↔ supported check_5de90f8ca7f2_80 x :=
  supported_iff check_5de90f8ca7f2_80 x
example : tests check_5de90f8ca7f2_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.«天津市».Rev80

namespace LocalLaw.«天津市».Rev81
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第八十一条　本条例自2019年5月1日起施行。
-/
-- 只比较所引起算日，公布事件由外部提供。起算日不代表修正时间或现行效力。
def check_5de90f8ca7f2_81 := reached 20190501
theorem rule_5de90f8ca7f2_81 (d : Nat) (h : check_5de90f8ca7f2_81 d) (later : Nat) (le : d ≤ later) :
    check_5de90f8ca7f2_81 later := reached_later h le
example : ¬ check_5de90f8ca7f2_81 20190430 ∧ check_5de90f8ca7f2_81 20190501 := by
  unfold check_5de90f8ca7f2_81 reached
  decide

end LocalLaw.«天津市».Rev81
