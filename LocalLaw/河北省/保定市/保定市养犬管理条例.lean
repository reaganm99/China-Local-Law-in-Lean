import Std

/-!
《保定市养犬管理条例》 · 2021年7月8日通过，2021年9月29日河北省人大常委会批准，2021年10月12日公布
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399

第19条　养犬人应在取得犬狂犬病免疫证明后十日内向县级公安机关申请登记，并按期年检。

取得免疫证明到提交登记申请的间隔以日计。受理机关是否为县级公安机关、是否按期年检由外部核定。
-/

namespace LocalLaw.«河北省».«保定市».«养犬管理»

/- 原文 · 第十九条（全文）
第十九条　本行政区域内实行养犬登记制度，养犬人应当在犬只取得犬狂犬病免疫证明后十日内，向县级公安机关申请办理养犬登记，养犬登记应当按期年检。
-/
def meetsRegistrationRequirements (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) : Prop :=
  daysSinceCertificate ≤ 10 ∧ appliedToCountyPolice = true ∧ inspectedOnTime = true

theorem late_application_precludes_compliance (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) (late : 10 < daysSinceCertificate) :
    ¬ meetsRegistrationRequirements daysSinceCertificate appliedToCountyPolice inspectedOnTime := by
  intro meets
  exact Nat.not_lt_of_ge meets.1 late

example : meetsRegistrationRequirements 10 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 11 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 false true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 true false := by
  unfold meetsRegistrationRequirements
  decide

end LocalLaw.«河北省».«保定市».«养犬管理»


/- 《保定市养犬管理条例》
保定市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
-/

namespace LocalLaw.«河北省».«保定市».«保定市养犬管理条例».Extra8

/- 原文
第八条　城市管理综合行政执法部门在养犬管理工作中，负责指导和监督公园、广场等公共场所设置犬只禁入标识，查处破坏城市市容和环境卫生的违法养犬行为。
-/

/- 城管执法职责。对公园、广场等公共场所指导监督设置犬只禁入标识，对破坏市容或环境卫生的违法养犬行为予以查处。 -/
inductive SignDuty where
  | guideInstallation | superviseInstallation
  deriving DecidableEq

def signOversight (publicPlace : Bool) : List SignDuty :=
  if publicPlace then [.guideInstallation, .superviseInstallation] else []
def investigates (unlawful harmsAppearance harmsSanitation : Bool) : Bool :=
  unlawful && (harmsAppearance || harmsSanitation)

theorem noInvestigationWithoutViolation (appearance sanitation : Bool) :
    investigates false appearance sanitation = false := rfl

example : signOversight true = [.guideInstallation, .superviseInstallation] ∧ investigates true false true = true := by decide
example : signOversight false = [] ∧ investigates true false false = false := by decide

/- 原文
第二十五条　重点管理区内个人养犬的，每户限养两只。接受临时寄养的犬只超过十五日的视同养犬。
母犬繁殖的幼犬超出前款规定饲养数量的犬只，养犬人应当在幼犬出生后的三个月之内自行妥善处理。
-/

/- 重点管理区个人家庭养犬。每户最多两只，临时寄养超过十五日计入。繁殖幼犬造成超额时，应于出生后三个月内自行妥善处理。 -/
def dogsCount (owned : Nat) (fosterDays : List Nat) : Nat :=
  owned + (fosterDays.filter (fun days => decide (15 < days))).length

def withinHouseholdLimit (owned : Nat) (fosterDays : List Nat) : Bool :=
  decide (dogsCount owned fosterDays ≤ 2)

def puppyDispositionCompliant (owned newborns : Nat) (fosterDays : List Nat)
    (daysSinceBirth daysUntilThreeMonthDeadline : Nat) (properlyHandled : Bool) : Bool :=
  let count := dogsCount owned fosterDays
  decide (count + newborns ≤ 2 ∨ newborns = 0) ||
    (properlyHandled && decide (daysSinceBirth ≤ daysUntilThreeMonthDeadline))

theorem fosteringThreshold :
    withinHouseholdLimit 2 [15] = true ∧ withinHouseholdLimit 2 [16] = false := by decide

example : withinHouseholdLimit 1 [15, 16] = true := by decide
example : puppyDispositionCompliant 1 2 [] 90 90 true = true := by decide
example : puppyDispositionCompliant 1 2 [] 91 90 true = false := by decide
example : puppyDispositionCompliant 1 2 [] 90 90 false = false := by decide

/- 原文
第五十条　无证无照从事犬只经营的，由农业农村和市场监督管理部门依据《中华人民共和国动物防疫法》《无证无照经营查处办法》等相关法律法规予以处罚。
-/

/- 无证无照犬只经营的处罚职责。依条文的无证无照情形，农业农村和市场监督管理部门依法处理。该模型仅列处罚触发条件及主管部门。 -/
inductive BusinessAuthority where
  | agricultureAndRuralAffairs
  | marketRegulation
  deriving DecidableEq

def businessEnforcement (operates hasPermit hasLicense : Bool) : List BusinessAuthority :=
  if operates && !hasPermit && !hasLicense then
    [.agricultureAndRuralAffairs, .marketRegulation]
  else []

theorem bothAuthoritiesForUnlicensedOperation :
    businessEnforcement true false false =
      [.agricultureAndRuralAffairs, .marketRegulation] := rfl

example : businessEnforcement false false false = [] := by decide
example : businessEnforcement true true true = [] := by decide

/- 原文
第五十五条　本条例实施前已经依法办理的犬只免疫和养犬登记继续有效，但纳入犬只禁养名录的除外。
-/

/- 既有手续的效力衔接。条例实施前依法办理的犬只免疫和养犬登记原则上继续有效，纳入禁养名录除外。仅处理手续效力。 -/
def priorProcedureContinues (completedBefore lawful listed : Bool) : Bool :=
  completedBefore && lawful && !listed

theorem prohibitedListingBarsContinuation (prior lawful : Bool) :
    priorProcedureContinues prior lawful true = false := by
  cases prior <;> cases lawful <;> rfl

example : priorProcedureContinues true true false = true := by decide
example : priorProcedureContinues false true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市养犬管理条例».Extra8
