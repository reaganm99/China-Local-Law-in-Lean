import Std

/- 《辽宁省中医药条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省中医药条例»

/- 原文
第三十四条　市、县人民政府结合本地区实际，发挥道地中药材资源优势，推动中医药产业集聚区建设，培育中医药全产业链发展的产业集群。
省、市、县人民政府应当发展中药材现代商贸服务，加强中药材流通集散体系建设，支持有条件的地方建设集标准化加工、包装、仓储、质量检验、电子商务、物流配送于一体的中药材仓储中心及现代中药材物流基地。
-/

/- 两款中的地方政府产业和商贸职责。市县适用产业集聚建设职责；省市县承担商贸和流通体系职责，对有条件地方承担仓储及物流基地建设支持职责 -/
inductive IndustryGovernment where
  | province | city | county | other

structure IndustryDuties where
  industryCluster : Bool
  commerceAndDistribution : Bool
  storageAndLogisticsSupport : Bool
  deriving DecidableEq

def industryDuties (level : IndustryGovernment) (eligibleLocality : Bool) : IndustryDuties :=
  match level with
  | .province => ⟨false, true, eligibleLocality⟩
  | .city | .county => ⟨true, true, eligibleLocality⟩
  | .other => ⟨false, false, false⟩

theorem countyIndustryAndTradeDuties (eligibleLocality : Bool) :
    industryDuties .county eligibleLocality = ⟨true, true, eligibleLocality⟩ := rfl

example : industryDuties .city true = ⟨true, true, true⟩ := by decide
example : industryDuties .province false = ⟨false, true, false⟩ := by decide

/- 原文
第三十九条　省、市科技部门应当将中医药科学研究和技术研发纳入科技创新规划，支持建设中医药技术创新中心、重点实验室等科技创新平台。
省科技部门应当会同中医药主管部门完善中医药科技管理机制和科研评价体系，对中医药科研项目立项、评审、奖励给予扶持。
中医药主管部门应当会同科技等部门健全中医药科技成果的评价和转化机制，促进中医药科技成果转化和推广。
-/

/- 前三款中的科技部门和中医药主管部门职责。省市科技部门承担创新规划与平台支持职责；省科技部门承担会同完善科研管理等职责；中医药主管部门承担会同健全成果评价转化机制的职责 -/
inductive ScienceOffice where
  | provincialScience | cityScience | medicineAuthority | other

inductive ScienceDuty where
  | innovationPlanningAndPlatforms | jointResearchManagement | jointResultsEvaluationAndTransfer
  deriving DecidableEq

def scienceDuties : ScienceOffice → List ScienceDuty
  | .provincialScience => [.innovationPlanningAndPlatforms, .jointResearchManagement]
  | .cityScience => [.innovationPlanningAndPlatforms]
  | .medicineAuthority => [.jointResultsEvaluationAndTransfer]
  | .other => []

theorem cityScienceDepartmentPlanningDuties :
    ScienceDuty.innovationPlanningAndPlatforms ∈ scienceDuties .cityScience ∧
    ScienceDuty.jointResearchManagement ∉ scienceDuties .cityScience := by
  simp [scienceDuties]

example : scienceDuties .provincialScience =
    [.innovationPlanningAndPlatforms, .jointResearchManagement] := by decide
example : ScienceDuty.innovationPlanningAndPlatforms ∉ scienceDuties .medicineAuthority := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省中医药条例»
