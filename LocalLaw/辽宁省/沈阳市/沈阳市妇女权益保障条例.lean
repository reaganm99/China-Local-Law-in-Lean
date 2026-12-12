import Std

/- 《沈阳市妇女权益保障条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2015-08-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市妇女权益保障条例»

/- 原文
第七条　市和区、县（市）人民政府应当建立和完善分性别统计指标体系，将教育、卫生和计划生育、人力资源和社会保障等相关部门的性别统计数据纳入指标体系，定期监测妇女发展状况，并作出科学评估。
-/

/- 分性别统计。指标体系须纳入相关部门性别统计数据，并定期监测和科学评估妇女发展状况 -/
def statisticalProcessComplete (departmentData regularMonitoring scientificEvaluation : Bool) : Bool :=
  departmentData && regularMonitoring && scientificEvaluation

theorem departmentDataAndMonitoringInsufficient (scientificEvaluation : Bool) :
    statisticalProcessComplete true true scientificEvaluation = scientificEvaluation := by
  cases scientificEvaluation <;> decide

example : statisticalProcessComplete true true true = true := by decide
example : statisticalProcessComplete true true false = false := by decide

/- 原文
第八条　市和区、县（市）、乡（镇）人民代表大会换届选举时，妇女代表候选人应当不低于提名人数的百分之二十八。
-/

/- 人大换届候选人比例。各列举层级人大换届选举时，妇女代表候选人不得低于提名总人数的百分之二十八 -/
def candidateShareMet (nominations womenCandidates : Nat) : Prop :=
  womenCandidates ≤ nominations ∧ 28 * nominations ≤ 100 * womenCandidates

theorem sevenOfTwentyFive (womenCandidates : Nat) :
    candidateShareMet 25 womenCandidates ↔ 7 ≤ womenCandidates ∧ womenCandidates ≤ 25 := by
  unfold candidateShareMet
  omega

example : candidateShareMet 25 7 := by unfold candidateShareMet; decide
example : ¬ candidateShareMet 25 6 := by unfold candidateShareMet; decide

/- 原文
第九条　市和区、县（市）人民政府领导成员中应当有一名以上的女性成员；其它国家机关领导成员中，应当有一定比例的女性成员。
社会团体、企业事业单位领导成员中，妇女应当有适当名额。
女性比较集中的单位和部门，领导成员中女性成员的比例应当适度提高。
-/

/- 政府领导成员及女性集中单位。市和区、县（市）政府领导成员须至少有一名女性，女性较集中的单位和部门须适度提高领导成员中的女性比例 -/
def leadershipRequirements
    (coveredGovernment concentratedWorkforce : Bool) (womenLeaders : Nat)
    (appropriateIncrease : Bool) : Prop :=
  (coveredGovernment = true → 1 ≤ womenLeaders) ∧
    (concentratedWorkforce = true → appropriateIncrease = true)

theorem concentratedGovernmentLeadershipConditions (womenLeaders : Nat) (appropriateIncrease : Bool) :
    leadershipRequirements true true womenLeaders appropriateIncrease ↔
      1 ≤ womenLeaders ∧ appropriateIncrease = true := by
  simp [leadershipRequirements]

example : leadershipRequirements true true 1 true := by unfold leadershipRequirements; decide
example : ¬ leadershipRequirements true true 1 false := by unfold leadershipRequirements; decide

/- 原文
第十条　市和区、县（市）人民政府应当采取措施，对高中阶段家庭经济困难女生和残疾女生给予资助，保障女生不因家庭经济困难和个人生活困难辍学；保障未升入高中的女性在就业前接受必要的职业教育。
-/

/- 教育资助与就业前职业教育。高中阶段家庭经济困难女生或残疾女生适用资助要求，未升入高中的女性适用就业前必要职业教育保障 -/
inductive EducationStage where
  | inHighSchool
  | didNotEnterHighSchool
  | other

def educationSupport (stage : EducationStage) (economicHardship disabled : Bool) : Bool × Bool :=
  match stage with
  | .inHighSchool => (economicHardship || disabled, false)
  | .didNotEnterHighSchool => (false, true)
  | .other => (false, false)

theorem educationSupportRoutes (economicHardship disabled : Bool) :
    educationSupport .inHighSchool economicHardship disabled = (economicHardship || disabled, false) ∧
      educationSupport .didNotEnterHighSchool economicHardship disabled = (false, true) := by
  exact ⟨rfl, rfl⟩

example : educationSupport .inHighSchool false true = (true, false) := by decide
example : educationSupport .inHighSchool false false = (false, false) := by decide
example : educationSupport .didNotEnterHighSchool true true = (false, true) := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市妇女权益保障条例»
