import Std

/- 《辽宁省医疗废物管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省医疗废物管理条例»

/- 原文
第三条　省、市、县（含县级市、区，下同）人民政府应当将医疗废物管理工作纳入国民经济和社会发展规划、生态环境保护规划，建立健全医疗废物收集转运处置体系，并按照国家有关规定组织建设医疗废物集中处置设施。在重大传染病疫情等突发事件发生时，统筹协调医疗废物的收集、运送、贮存、处置等工作。
-/

/- 首句规划义务。省、市、县人民政府须将管理工作纳入国民经济和社会发展规划及生态环境保护规划 -/
inductive GovernmentLevel where
  | province | city | county | township
  deriving DecidableEq

def planningDutyMet (level : GovernmentLevel) (developmentPlan environmentPlan : Bool) : Bool :=
  match level with
  | .province | .city | .county => developmentPlan && environmentPlan
  | .township => true

theorem bothPlansRequired (level : GovernmentLevel) (covered : level ≠ .township)
    (developmentPlan environmentPlan : Bool)
    (met : planningDutyMet level developmentPlan environmentPlan = true) :
    developmentPlan = true ∧ environmentPlan = true := by
  cases level <;> simp_all [planningDutyMet]

example : planningDutyMet .province true true = true := by decide
example : planningDutyMet .county true false = false := by decide

/- 原文
第四条　省、市、县卫生健康主管部门（以下简称卫生健康主管部门）负责对本行政区域内医疗废物收集、运送、贮存、处置活动中的疾病防治工作实施统一监督管理。
省、市、县生态环境主管部门（以下简称生态环境主管部门）负责对本行政区域内医疗废物收集、运送、贮存、处置活动中的环境污染防治工作实施统一监督管理。
发展改革、住房城乡建设、交通运输等有关部门，按照各自职责，依法做好医疗废物管理的相关工作。
-/

/- 前两款统一监督管理分工。省、市、县按行政区域及事项分配统一监督管理职能 -/
inductive OversightSubject where
  | diseasePrevention | pollutionPrevention

inductive OversightOffice where
  | health | environment
  deriving DecidableEq

def unifiedOversight (level : GovernmentLevel) (inJurisdiction : Bool)
    (subject : OversightSubject) : Option OversightOffice :=
  if level = .township || !inJurisdiction then none
  else
    match subject with
    | .diseasePrevention => some .health
    | .pollutionPrevention => some .environment

theorem environmentOversightAssignment (level : GovernmentLevel) (covered : level ≠ .township) :
    unifiedOversight level true .pollutionPrevention = some .environment := by
  cases level <;> simp_all [unifiedOversight]

example : unifiedOversight .city true .diseasePrevention = some .health := by decide
example : unifiedOversight .county false .pollutionPrevention = none := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省医疗废物管理条例»
