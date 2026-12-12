import Std

/-
《北京市见义勇为人员奖励和保护条例》 · 2000年4月21日通过，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
-/

namespace LocalLaw.«北京市».«见义勇为奖励和保护»

/- 原文
第十条　对事迹特别突出的见义勇为人员，经区人民政府推荐，由市人民政府决定授予"首都见义勇为好市民"称号。
-/

-- 限于已确认的见义勇为人员，记录本条称号授予的事迹及程序条件。
@[reducible]
def goodCitizenAwardMeetsArticle
    (especiallyOutstanding districtRecommended municipalAwardDecision : Bool) : Prop :=
  especiallyOutstanding = true ∧ districtRecommended = true ∧ municipalAwardDecision = true

theorem districtRecommendationIsNecessary {outstanding recommended decision : Bool}
    (h : goodCitizenAwardMeetsArticle outstanding recommended decision) :
    recommended = true := h.2.1

example : goodCitizenAwardMeetsArticle true true true := by decide
example : ¬ goodCitizenAwardMeetsArticle true false true := by decide
example : ¬ goodCitizenAwardMeetsArticle true true false := by decide

/- 原文
第十八条　见义勇为牺牲人员的家属、致残人员及其家属，在支付住房租金、医疗费、子女上学费用等方面有实际困难的，由所在区人民政府给予经济补助。
-/

-- 支出困难限于本条所指住房租金、医疗费、子女上学费用等方面。
@[reducible]
def districtSubsidyRequired
    (familyOfDeceased disabledPerson familyOfDisabled spendingHardship : Bool) : Prop :=
  (familyOfDeceased = true ∨ disabledPerson = true ∨ familyOfDisabled = true) ∧
    spendingHardship = true

theorem subsidyRequiresActualHardship {familyDeceased disabled familyDisabled hardship : Bool}
    (h : districtSubsidyRequired familyDeceased disabled familyDisabled hardship) :
    hardship = true := h.2

example : districtSubsidyRequired false false true true := by decide
example : ¬ districtSubsidyRequired false true false false := by decide
example : ¬ districtSubsidyRequired false false false true := by decide

end LocalLaw.«北京市».«见义勇为奖励和保护»
