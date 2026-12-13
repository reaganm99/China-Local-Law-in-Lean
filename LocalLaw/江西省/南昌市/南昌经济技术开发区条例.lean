import Std

/- 《南昌经济技术开发区条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a948a5b96
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
-/

namespace LocalLaw.«江西省».«南昌市».«南昌经济技术开发区条例»

/- 原文
第二条　南昌经济技术开发区是国务院批准设立的以发展工业、利用外资、出口创汇为主，致力发展高新技术产业的国家级经济技术开发区。

-/

/- 开发区性质与发展方向。记录国务院批准和国家级定位，区分三项主要发展方向及高新技术产业任务 -/
inductive DevelopmentFocus where
  | industry | foreignInvestment | exportEarnings | highTechnology | fisheries
  deriving DecidableEq

inductive DevelopmentRole where
  | main | dedicated | unlisted
  deriving DecidableEq

def developmentRole (focus : DevelopmentFocus) : DevelopmentRole :=
  match focus with
  | .industry | .foreignInvestment | .exportEarnings => .main
  | .highTechnology => .dedicated
  | .fisheries => .unlisted

inductive ApprovalAuthority where
  | stateCouncil | municipalGovernment
  deriving DecidableEq

def approvalRecordedForZone (authority : ApprovalAuthority) (nationalLevel : Bool) : Bool :=
  decide (authority = .stateCouncil) && nationalLevel

theorem industrialAndEconomicMandate :
    developmentRole .industry = .main ∧ developmentRole .foreignInvestment = .main ∧
    developmentRole .exportEarnings = .main ∧ developmentRole .highTechnology = .dedicated := by decide
example : approvalRecordedForZone .stateCouncil true = true := by decide
example : approvalRecordedForZone .municipalGovernment true = false := by decide
example : developmentRole .fisheries = .unlisted := by decide

end LocalLaw.«江西省».«南昌市».«南昌经济技术开发区条例»
