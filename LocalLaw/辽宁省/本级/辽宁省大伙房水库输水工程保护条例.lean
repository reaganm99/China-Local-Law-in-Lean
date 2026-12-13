import Std

/- 《辽宁省大伙房水库输水工程保护条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fafed03be3
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省大伙房水库输水工程保护条例»

/- 原文
第十六条　在大伙房水库输水工程保护范围内，沿线群众可以从事农业生产等活动，但不得影响输水工程安全。
-/

/- 沿线群众的农业生产。在保护范围内从事农业生产须符合不影响输水工程安全的限制 -/
def agricultureAuthorized (localResident inProtectedArea impactsSafety : Bool) : Bool :=
  localResident && inProtectedArea && !impactsSafety

theorem unsafeAgricultureNotAuthorized (resident protectedArea : Bool) :
    agricultureAuthorized resident protectedArea true = false := by
  cases resident <;> cases protectedArea <;> decide

example : agricultureAuthorized true true false = true := by decide
example : agricultureAuthorized true true true = false := by decide

/- 原文
第十八条　在大伙房水库输水工程管理范围以及输水隧洞、地下输水管道保护范围内埋设供水、供电、供气和光缆等地下管线以及新建、扩建、改建道路、桥梁等工程设施，应当经省水行政主管部门审查同意。
对前款规定的地下管线以及工程设施进行维修的，应当事先通知省水行政主管部门，并采取安全防护措施，确保输水工程安全。
-/

/- 省水行政主管部门审查同意。在管理范围或指定保护范围埋设地下管线或新扩改建设施须经省水行政主管部门审查同意 -/
inductive Work where
  | layUtility
  | build
  | expand
  | modify
  | repair

def approvalRequired (managementArea specifiedProtectionArea : Bool) : Work → Bool
  | .layUtility | .build | .expand | .modify => managementArea || specifiedProtectionArea
  | .repair => false

theorem eitherAreaTriggersApproval (management protection : Bool)
    (work : Work) (newWork : work ≠ .repair) :
    approvalRequired management protection work = (management || protection) := by
  cases work with
  | repair => exact False.elim (newWork rfl)
  | layUtility | build | expand | modify => rfl

example : approvalRequired false true .expand = true := by decide
example : approvalRequired true true .repair = false := by decide
example : approvalRequired false false .layUtility = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省大伙房水库输水工程保护条例»
