import Std

/- 《河北省全民健身条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-03-27，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
-/

namespace LocalLaw.«河北省».«本级».«河北省全民健身条例»

/- 原文
第四十三条　各级人民政府应当对向公众开放体育设施的管理单位给予支持，可以采取政府购买服务等方式促进全民健身活动开展。符合条件的体育场馆，其用于体育活动的房产、土地，可以按照政策规定享受房产税和城镇土地使用税优惠。体育场馆等健身场所的水、电、气、热价格按照不高于一般工业标准执行，属于特种行业取用水的除外。
-/

/- 健身场所的公用事业价格。健身场所水电气热价格按不高于一般工业标准执行，其中特种行业取用水除外。 -/
inductive FitnessUtility where
  | water | electricity | gas | heat
  deriving DecidableEq

def industrialPriceCapApplies (utility : FitnessUtility) (specialIndustryWaterUse : Bool) : Bool :=
  match utility with
  | .water => !specialIndustryWaterUse
  | .electricity | .gas | .heat => true

theorem industrialPriceCapExemption_iff
    (utility : FitnessUtility) (specialIndustryWaterUse : Bool) :
    industrialPriceCapApplies utility specialIndustryWaterUse = false ↔
      utility = .water ∧ specialIndustryWaterUse = true := by
  cases utility <;> cases specialIndustryWaterUse <;> decide

example : industrialPriceCapApplies .water true = false := by decide
example : industrialPriceCapApplies .water false = true := by decide
example : industrialPriceCapApplies .heat true = true := by decide

/- 原文
第五十三条　学校违反本条例规定的，由县级以上人民政府教育主管部门按照管理权限责令改正；拒不改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。
-/

/- 学校违反条例后的责令改正与处分。学校违反条例时，由县级以上教育主管部门按管理权限责令改正。拒不改正的，依法处分负有责任的主管人员和其他直接责任人员。 -/
inductive SchoolEnforcementStage where
  | noActionUnderArticle
  | orderCorrection
  | disciplineResponsiblePersonnel
  deriving DecidableEq

def schoolEnforcementStage (violatesRegulation correctionOrdered refusesCorrection : Bool) :
    SchoolEnforcementStage :=
  if !violatesRegulation then .noActionUnderArticle
  else if correctionOrdered && refusesCorrection then .disciplineResponsiblePersonnel
  else .orderCorrection

theorem schoolDisciplineAfterOrder_iff (refusesCorrection : Bool) :
    schoolEnforcementStage true true refusesCorrection = .disciplineResponsiblePersonnel ↔
      refusesCorrection = true := by
  cases refusesCorrection <;> decide

example : schoolEnforcementStage true true true = .disciplineResponsiblePersonnel := by decide
example : schoolEnforcementStage true true false = .orderCorrection := by decide
example : schoolEnforcementStage false true true = .noActionUnderArticle := by decide

end LocalLaw.«河北省».«本级».«河北省全民健身条例»
