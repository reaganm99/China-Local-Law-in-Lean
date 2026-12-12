import Std

/- 《绍兴市“枫桥经验”传承发展条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市“枫桥经验”传承发展条例»

/- 原文
第五条　市、县（市、区）人民政府应当将"枫桥经验"传承发展纳入国民经济和社会发展规划纲要，完善工作落实机制，建立基层创新激励制度，并将相关经费列入同级财政预算。
乡镇人民政府、街道办事处按照职责做好辖区内"枫桥经验"传承发展工作。
村（居）民委员会协助乡镇人民政府、街道办事处开展"枫桥经验"传承发展工作。
-/

/- 市与县（市、区）人民政府的工作和财政安排。市与县（市、区）人民政府应同时纳入规划纲要、完善落实机制、建立创新激励制度和列入同级预算。 -/
def article5MunicipalCountyMeasures (includedInPlan implementationImproved
    incentivesEstablished fundedInSameLevelBudget : Bool) : Bool :=
  includedInPlan && implementationImproved && incentivesEstablished && fundedInSameLevelBudget

theorem article5_budget_required (fundedInSameLevelBudget : Bool) :
    article5MunicipalCountyMeasures true true true fundedInSameLevelBudget =
      fundedInSameLevelBudget := rfl

example : article5MunicipalCountyMeasures true true true true = true := rfl
example : article5MunicipalCountyMeasures true true true false = false := rfl
example : article5MunicipalCountyMeasures true false true true = false := rfl

/- 原文
第二十条　党校、干部教育培训机构应当将"枫桥经验"纳入主体班次教学计划，组织开展教学活动。
高等学校、中小学校应当组织开展传承发展"枫桥经验"相关活动，赓续优秀传统文化。
-/

/- 教育培训机构和学校的不同义务。党校及干部教育培训机构须纳入主体班次教学计划并组织教学，高校及中小学校须组织相关传承发展活动。 -/
inductive Article20Institution where
  | partySchoolOrCadreTraining
  | higherOrPrimarySecondarySchool

def article20EducationDutiesMet (institution : Article20Institution)
    (inPrimaryClassPlan teachingOrganized relatedActivitiesOrganized : Bool) : Bool :=
  match institution with
  | .partySchoolOrCadreTraining => inPrimaryClassPlan && teachingOrganized
  | .higherOrPrimarySecondarySchool => relatedActivitiesOrganized

theorem article20_primary_class_plan_required
    (inPrimaryClassPlan relatedActivitiesOrganized : Bool) :
    article20EducationDutiesMet .partySchoolOrCadreTraining
      inPrimaryClassPlan true relatedActivitiesOrganized = inPrimaryClassPlan := by
  cases inPrimaryClassPlan <;> rfl

example : article20EducationDutiesMet .higherOrPrimarySecondarySchool false false true = true := rfl
example : article20EducationDutiesMet .partySchoolOrCadreTraining false true true = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市“枫桥经验”传承发展条例»
