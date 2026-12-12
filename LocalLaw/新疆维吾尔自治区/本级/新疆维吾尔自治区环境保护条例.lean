import Std

/- 《新疆维吾尔自治区环境保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2018-09-21
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区环境保护条例»

/- 原文
第十四条　任何单位和个人有权向环境保护主管部门和其他负有环境保护监督管理职责的部门，投诉和举报污染、破坏环境的行为；经核实投诉和举报内容属实的，县、市、区人民政府可以给予奖励。
县级以上人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门应当建立网络举报平台，公布举报电话、通信地址。
-/

/- 第一款奖励裁量。县、市、区人民政府可对经核实属实的投诉或举报给予奖励 -/
def mayRewardEnvironmentalReport (localGovernment complaint report verified : Bool) : Bool :=
  localGovernment && (complaint || report) && verified

theorem rewardRequiresVerification (localGovernment complaint report verified : Bool)
    (allowed : mayRewardEnvironmentalReport localGovernment complaint report verified = true) :
    verified = true :=
  (Bool.and_eq_true_iff.mp allowed).2

example : mayRewardEnvironmentalReport true false true true = true := by decide
example : mayRewardEnvironmentalReport true true false false = false := by decide

/- 原文
第十五条　县级以上人民政府将环境保护工作纳入国民经济和社会发展规划。
县级以上人民政府环境保护主管部门会同有关部门，根据国家环境保护规划的要求，编制本行政区域环境保护规划，报同级人民政府批准后公布实施。
环境保护规划一经批准，不得擅自修改；确需修改的，应当报经原批准机关批准。
-/

/- 第二、三款规划审批。本行政区域环境保护规划由同级人民政府批准后公布实施，确需修改时应取得原批准机关批准 -/
def mayModifyApprovedEnvironmentalPlan (necessary originalAuthorityApproved : Bool) : Bool :=
  necessary && originalAuthorityApproved

theorem approvedPlanCannotChangeWithoutOriginalApproval (necessary : Bool) :
    mayModifyApprovedEnvironmentalPlan necessary false = false := by
  cases necessary <;> decide

example : mayModifyApprovedEnvironmentalPlan true true = true := by decide
example : mayModifyApprovedEnvironmentalPlan true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区环境保护条例»
