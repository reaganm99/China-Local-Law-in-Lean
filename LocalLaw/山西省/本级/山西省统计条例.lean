import Std

/- 《山西省统计条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
-/

namespace LocalLaw.«山西省».«本级».«山西省统计条例»

/- 原文
第二十二条　县级以上人民政府统计机构和有关部门对统计调查取得的统计资料，依据部门职责实行共享，用于统计分析、统计咨询、统计监测评价等工作。
-/

/- 统计资料部门共享。县级以上人民政府统计机构和有关部门对调查取得的资料依据职责实行共享，供统计分析、咨询、监测评价等工作使用 -/
def surveySharingRequired (countyOrHigherAgency relevantDepartment surveyData withinDuties : Bool) : Bool :=
  (countyOrHigherAgency || relevantDepartment) && surveyData && withinDuties

theorem sharingRequiresDepartmentDuties (agency department surveyData : Bool) :
    surveySharingRequired agency department surveyData false = false := by
  simp [surveySharingRequired]

example : surveySharingRequired true false true true = true := by decide
example : surveySharingRequired false true false true = false := by decide
example : surveySharingRequired false false true true = false := by decide

/- 原文
第三十二条　违反本条例规定，有关部门拒绝提供数据需求内容和资料的，依法责令改正，通报批评；造成严重后果的，依法对责任人给予处分。
-/

/- 拒绝提供统计资料的责任。有关部门违规拒绝提供数据需求内容和资料时，责令改正并通报批评，造成严重后果时另对责任人处分 -/
structure StatisticsRefusalResponse where
  correction : Bool
  publicCriticism : Bool
  discipline : Bool
  deriving DecidableEq

def statisticsRefusalResponse (relevantDepartment unlawfulRefusal seriousConsequences : Bool) :
    StatisticsRefusalResponse :=
  let violation := relevantDepartment && unlawfulRefusal
  ⟨violation, violation, violation && seriousConsequences⟩

theorem seriousConsequencesAddDiscipline :
    statisticsRefusalResponse true true true = ⟨true, true, true⟩ := by decide

example : statisticsRefusalResponse true true false = ⟨true, true, false⟩ := by decide
example : statisticsRefusalResponse true false true = ⟨false, false, false⟩ := by decide

end LocalLaw.«山西省».«本级».«山西省统计条例»
