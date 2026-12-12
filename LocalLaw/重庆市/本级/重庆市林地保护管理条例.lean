import Std

/- 《重庆市林地保护管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
-/

namespace LocalLaw.«重庆市».«重庆市林地保护管理条例»

/- 原文
第十二条　林地经营单位经林地所有权单位同意，可以将边远交错的林地与相邻单位的林地或其他土地相互调换。调换国有林地的，应取得当地区县（自治县、市）林业主管部门同意。林地调换单位凭调换协议书向有关部门办理权属变更手续。
-/

/- 边远交错林地相互调换的同意条件。林地经营单位与相邻单位调换边远交错林地须经所有权单位同意，国有林地还须经当地林业主管部门同意。 -/
def exchangeConsentsMet (stateOwned ownerConsent forestryConsent : Bool) : Bool :=
  ownerConsent && (!stateOwned || forestryConsent)

theorem stateForestExchangeNeedsForestryConsent (forestryConsent : Bool) :
    exchangeConsentsMet true true forestryConsent = forestryConsent := by
  cases forestryConsent <;> rfl

example : exchangeConsentsMet false true false = true := by decide
example : exchangeConsentsMet true true false = false := by decide
example : exchangeConsentsMet false false true = false := by decide

/- 原文
第十三条　林地所有权或使用权争议，由当事人依法协商解决，协商不成的，按以下规定处理：
（一）国有林地之间、国有林地与集体林地之间的权属争议，由所在区县（自治县、市）人民政府处理；跨区县（自治县、市）的，报市人民政府处理；
（二）集体林地的权属争议，由乡（民族乡、镇）人民政府调处；协调不成的，报区县（自治县、市）人民政府处理；跨区县（自治县、市）的，报市人民政府处理。
-/

/- 林地权属争议处理机关。先由当事人协商，协商不成时跨区县的报市政府，区县内涉及国有林地的由区县政府处理，纯集体林地先由乡镇政府调处，调处不成再报区县政府。 -/
inductive ForestDisputeRoute where
  | negotiated | township | district | municipality
  deriving DecidableEq

def forestDisputeRoute (negotiated crossDistrict involvesStateLand
    townshipMediationFailed : Bool) : ForestDisputeRoute :=
  if negotiated then .negotiated
  else if crossDistrict then .municipality
  else if involvesStateLand || townshipMediationFailed then .district
  else .township

theorem failedTownshipMediationGoesToDistrict :
    forestDisputeRoute false false false true = .district := rfl

example : forestDisputeRoute false false false false = .township := by decide
example : forestDisputeRoute false true false true ≠ .district := by decide
example : forestDisputeRoute false false true false = .district := by decide

/- 原文
第十六条　林业主管部门负责编制林地的保护和利用规划，经上一级林业主管部门审查，报同级人民政府批准。
林地的保护和利用规划，应当与土地利用总体规划相协调；在城市规划区的林地规划，应当符合城市总体规划的要求。
林地的保护和利用规划的变更，须经原批准机关同意。
-/

/- 林地保护利用规划的程序和规划衔接。须经上一级林业主管部门审查并报同级政府批准，且与土地利用总体规划协调。位于城市规划区的还须符合城市总体规划，变更须经原批准机关同意。 -/
def forestPlanRequirements (reviewed approved coordinated inUrbanArea
    conformsToUrbanPlan amended originalAuthorityConsents : Bool) : Bool :=
  reviewed && approved && coordinated && (!inUrbanArea || conformsToUrbanPlan) &&
    (!amended || originalAuthorityConsents)

theorem urbanPlanningAmendmentNeedsBoth (conforms consents : Bool) :
    forestPlanRequirements true true true true conforms true consents =
      (conforms && consents) := by
  cases conforms <;> cases consents <;> rfl

example : forestPlanRequirements true true true false false false false = true := by decide
example : forestPlanRequirements true true true true true true false = false := by decide

/- 原文
第二十四条　经批准征收、征用的林地，从正式交付之日起，六个月未破土动工的，视为荒芜土地，凡造成荒芜林地的单位和个人，应当交纳土地荒芜费。
-/

/- 已获批准征收征用林地的荒芜认定。获批林地从正式交付起满六个月而未破土动工的，视为荒芜土地。 -/
def deemedFallow (approved startedWork : Bool) (monthsSinceHandover : Nat) : Bool :=
  approved && !startedWork && decide (6 ≤ monthsSinceHandover)

theorem fallowAtSixMonths (startedWork : Bool) :
    deemedFallow true startedWork 6 = !startedWork := by
  cases startedWork <;> rfl

example : deemedFallow true false 7 = true := by decide
example : deemedFallow true false 5 = false := by decide
example : deemedFallow false false 9 = false := by decide

end LocalLaw.«重庆市».«重庆市林地保护管理条例»
