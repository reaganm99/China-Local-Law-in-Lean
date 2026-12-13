import Std

/- 《黑河市反餐饮浪费条例》
黑河市人民代表大会常务委员会 · 索引公布日 2022-11-11，施行日 2022-11-11
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市反餐饮浪费条例»

/- 原文
第二十五条　违反本条例规定，机关、事业单位、人民团体、国有企业及其工作人员公务接待、会议、培训、出差等公务活动用餐中未执行标准，造成餐饮浪费的，由有权机关对相关责任人员依法追究责任。
-/

/- 公务活动用餐责任。在列明的主体公务活动用餐中，未执行标准并造成浪费时，有权机关依法追究相关责任人员责任 -/
def OfficialMealAccountabilityTrigger (coveredOfficialMeal failedStandards causedWaste : Bool) : Prop :=
  coveredOfficialMeal = true ∧ failedStandards = true ∧ causedWaste = true

theorem standardsComplianceOrNoWastePrecludesArticle25Trigger
    (meal failedStandards causedWaste : Bool)
    (missingCondition : failedStandards = false ∨ causedWaste = false) :
    ¬ OfficialMealAccountabilityTrigger meal failedStandards causedWaste := by
  rintro ⟨_, failed, waste⟩
  rcases missingCondition with standardsOk | noWaste
  · simp [standardsOk] at failed
  · simp [noWaste] at waste

example : OfficialMealAccountabilityTrigger true true true := by
  unfold OfficialMealAccountabilityTrigger
  decide

example : ¬ OfficialMealAccountabilityTrigger true true false := by
  unfold OfficialMealAccountabilityTrigger
  decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市反餐饮浪费条例»
