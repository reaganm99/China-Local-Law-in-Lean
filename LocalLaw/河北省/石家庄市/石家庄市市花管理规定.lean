import Std

/- 《石家庄市市花管理规定》
石家庄市人民代表大会常务委员会 · 索引公布日 2026-07-28，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市市花管理规定»

/- 原文
第三条　本规定适用于本市市、县中心城区及乡镇政府驻地内市花的规划、建设、保护、管理、推广等相关活动。
-/

/- 第三条市花相关活动的地域和事项范围。市、县中心城区及乡镇政府驻地内的市花相关活动适用本规定 -/
inductive FlowerArea where
  | municipalCenter | countyCenter | townshipSeat | outside

inductive FlowerActivity where
  | planning | construction | protection | management | promotion
  | otherFlowerRelated | unrelated

def flowerRuleApplies (area : FlowerArea) (activity : FlowerActivity) : Bool :=
  match area, activity with
  | .outside, _ | _, .unrelated => false
  | _, _ => true

theorem outsideScopeForListedActivities (activity : FlowerActivity) :
    flowerRuleApplies .outside activity = false := by
  cases activity <;> rfl

example : flowerRuleApplies .townshipSeat .promotion = true := by decide
example : flowerRuleApplies .outside .protection = false := by decide
example : flowerRuleApplies .countyCenter .unrelated = false := by decide

/- 原文
第十二条　市、县级人民政府应当支持市花科研项目试验研究，做好科技成果推广工作。
鼓励科研院所、高等学校等企业事业单位开展市花优良品种选育、栽培技术创新、病虫害绿色防控等研究，支持相关技术成果转化应用。
-/

/- 第十二条第一款政府支持与推广义务。市级、县级人民政府均应支持市花科研项目试验研究并做好科技成果推广 -/
inductive FlowerGovernmentLevel where
  | municipal | county | township

def flowerGovernmentDutiesSatisfied (level : FlowerGovernmentLevel)
    (researchSupport promotesResults : Bool) : Bool :=
  match level with
  | .municipal | .county => researchSupport && promotesResults
  | .township => true

theorem governmentStillOwesPromotion
    (level : FlowerGovernmentLevel)
    (covered : level = .municipal ∨ level = .county)
    (promotesResults : Bool) :
    flowerGovernmentDutiesSatisfied level true promotesResults = promotesResults := by
  rcases covered with h | h <;> rw [h] <;> rfl

example : flowerGovernmentDutiesSatisfied .county true true = true := by decide
example : flowerGovernmentDutiesSatisfied .municipal true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市市花管理规定»
