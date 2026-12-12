import Std

/- 《吉林市工业节约能源条例》
吉林市人民代表大会常务委员会 · 索引公布日 2023-06-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市工业节约能源条例»

/- 原文
第十一条　市、县（市）区人民政府应当每年向本级人民代表大会或者其常务委员会报告工业节能目标完成情况。
县（市）区人民政府和开发区管委会应当每年向市人民政府报告工业节能目标完成情况。
市、县（市）区和开发区工业节能主管部门应当每季度向本级人民政府或者开发区管委会报告工业节能目标完成情况。
-/

/- 工业节能目标完成情况报告。市政府、县（市）区政府每年向本级人大或其常委会报告，县（市）区政府和开发区管委会还每年向市政府报告，主管部门每季度向本级政府或管委会报告。 -/
inductive ReportingBody where
  | cityGovernment | countyGovernment | developmentCommittee | energyDepartment
  deriving DecidableEq

inductive ReportRecipient where
  | localCongressOrStandingCommittee | cityGovernment | localGovernmentOrCommittee
  deriving DecidableEq

def reportDue (body : ReportingBody) (recipient : ReportRecipient)
    (quarterly : Bool) : Bool :=
  match body, recipient with
  | .cityGovernment, .localCongressOrStandingCommittee
  | .countyGovernment, .localCongressOrStandingCommittee
  | .countyGovernment, .cityGovernment
  | .developmentCommittee, .cityGovernment => !quarterly
  | .energyDepartment, .localGovernmentOrCommittee => quarterly
  | _, _ => false

theorem countyReportsAnnual (quarterly : Bool) :
    reportDue .countyGovernment .localCongressOrStandingCommittee quarterly = !quarterly ∧
    reportDue .countyGovernment .cityGovernment quarterly = !quarterly := by
  exact ⟨rfl, rfl⟩

example : reportDue .energyDepartment .localGovernmentOrCommittee true = true := by decide
example : reportDue .developmentCommittee .localCongressOrStandingCommittee false = false := by decide

/- 原文
第二十条　工业用能单位可以自行制定严于国家标准的内部节能标准，经市市场监督管理部门备案后执行。
-/

/- 工业用能单位自行制定的内部节能标准。工业用能单位可以自行制定严于国家标准的内部节能标准，经市市场监督管理部门备案后执行。 -/
def internalStandardMayApply (stricterThanNational filedWithMunicipalMarketRegulator : Bool) : Bool :=
  stricterThanNational && filedWithMunicipalMarketRegulator

theorem internalStandardRequiresFiling (stricter : Bool) :
    internalStandardMayApply stricter false = false := by
  cases stricter <;> decide

example : internalStandardMayApply true true = true := by decide
example : internalStandardMayApply false true = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市工业节约能源条例»
