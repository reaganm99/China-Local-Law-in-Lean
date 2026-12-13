import Std

/- 《山西省供热管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2026-04-14，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
-/

namespace LocalLaw.«山西省».«本级».«山西省供热管理条例»

/- 原文
第十六条　热用户最迟应当在采暖供热期开始十五日内向供热单位或者供热单位委托的收费机构预先交纳热费。
-/

/- 预交热费的期限和收款方。在采暖供热期开始后，以第十五日为期限，并限于供热单位或其委托的收费机构。 -/
inductive HeatFeeRecipient where
  | heatingProvider
  | commissionedCollector
  | other

def timelyHeatFeePayment (daysSinceStart : Nat) (recipient : HeatFeeRecipient) : Bool :=
  decide (daysSinceStart ≤ 15) &&
    match recipient with
    | .heatingProvider | .commissionedCollector => true
    | .other => false

theorem authorizedCollectionOnDayFifteen :
    timelyHeatFeePayment 15 .commissionedCollector = true := by decide

example : timelyHeatFeePayment 16 .heatingProvider = false := by decide
example : timelyHeatFeePayment 10 .other = false := by decide
example : timelyHeatFeePayment 10 .heatingProvider = true := by decide

/- 原文
第二十八条　设区的市、县级人民政府供热主管部门应当建立并实施供热单位服务质量评价制度，评价结果可以作为发放供热补贴的依据。
-/

/- 供热服务质量评价制度的责任机关及履行要求。设区的市和县级人民政府的供热主管部门应建立并实施该评价制度。 -/
inductive HeatingAuthority where
  | cityWithDistricts
  | countyLevel
  | other

def serviceEvaluationDutyApplies (authority : HeatingAuthority) : Prop :=
  match authority with
  | .cityWithDistricts | .countyLevel => True
  | .other => False

def serviceEvaluationDutyMet (authority : HeatingAuthority)
    (established implemented : Bool) : Prop :=
  serviceEvaluationDutyApplies authority → established = true ∧ implemented = true

theorem evaluationRequiresEstablishmentAndImplementation
    (authority : HeatingAuthority) (established implemented : Bool)
    (duty : serviceEvaluationDutyApplies authority)
    (met : serviceEvaluationDutyMet authority established implemented) :
    established = true ∧ implemented = true := met duty

example : serviceEvaluationDutyMet .cityWithDistricts true true := by
  intro _
  exact ⟨rfl, rfl⟩

example : ¬ serviceEvaluationDutyMet .countyLevel true false := by
  intro met
  cases (met True.intro).2

end LocalLaw.«山西省».«本级».«山西省供热管理条例»
