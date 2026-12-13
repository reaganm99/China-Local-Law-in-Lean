import Std

/- 《承德市野外用火管理规定》
承德市人民代表大会常务委员会 · 索引公布日 2023-09-26，施行日 2023-09-30
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
-/

namespace LocalLaw.«河北省».«承德市».«承德市野外用火管理规定»

/- 原文
第六条　各级人民政府和林业草原、应急管理、民政、市场监管、农业农村、教育、文化旅游、新闻单位等有关部门以及公安机关应当组织经常性的防火宣传，宣传习近平生态文明思想，普及防火安全知识，加强对文明祭祀的宣传引导，增强公民对野外用火管理的知晓度，加强对森林、草原周边村民、中小学生、旅游人员和特殊人群监护人的宣传教育。
-/

/- 宣传教育的明确对象。条文明示加强对森林和草原周边村民、中小学生、旅游人员以及特殊人群监护人的宣传教育 -/
inductive OutreachAudience where
  | villager (nearForestOrGrassland : Bool)
  | schoolStudent | tourist | specialPopulationGuardian | other

def expresslyTargeted : OutreachAudience → Bool
  | .villager nearby => nearby
  | .schoolStudent | .tourist | .specialPopulationGuardian => true
  | .other => false

theorem outreachGroups :
    expresslyTargeted (.villager true) = true ∧
    expresslyTargeted .tourist = true ∧
    expresslyTargeted .specialPopulationGuardian = true := by
  exact ⟨rfl, rfl, rfl⟩

example : expresslyTargeted .schoolStudent = true := rfl
example : expresslyTargeted (.villager false) = false := rfl

/- 原文
第十九条　各级人民政府及有关部门应当加强对本区域内野外用火管理责任制落实情况的监督检查，严格目标责任考核；对责任落实不到位的有关部门和责任人员，依法依规给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 行政监督和责任考核。各级人民政府及有关部门加强本区域责任制落实监督检查并严格考核目标责任 -/
inductive OversightActor where
  | government | relevantDepartment | other

def oversightDuty (actor : OversightActor) (withinJurisdiction : Bool) : Bool :=
  match actor with
  | .government | .relevantDepartment => withinJurisdiction
  | .other => false

def assessmentDuty (actor : OversightActor) : Bool :=
  match actor with
  | .government | .relevantDepartment => true
  | .other => false

theorem localOversightAndAssessment :
    (oversightDuty .government true = true ∧ assessmentDuty .government = true) ∧
    (oversightDuty .relevantDepartment true = true ∧
      assessmentDuty .relevantDepartment = true) := by
  exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

example : oversightDuty .government false = false := rfl
example : assessmentDuty .relevantDepartment = true := rfl

end LocalLaw.«河北省».«承德市».«承德市野外用火管理规定»
