import Std

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2016-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国煤炭法》办法»

/- 原文
第八条　自治区人民政府煤炭行业管理部门根据全国矿产资源规划规定的煤炭资源，组织编制自治区煤炭生产开发规划，经自治区人民政府批准后实施，并报国务院煤炭管理部门备案。
煤炭生产开发规划一经批准不得擅自修改；确需修改的，应当按照原编制审批程序办理。
-/

/- 自治区煤炭生产开发规划审批、备案及修改。自治区煤炭生产开发规划经自治区政府批准后实施，并报国务院煤炭管理部门备案。确需修改已批准规划的，按原编制审批程序办理。 -/
def coalPlanImplementation (regionalApproval filedWithNationalDepartment : Bool) : Bool :=
  regionalApproval && filedWithNationalDepartment

def coalPlanRevision (revisionNecessary originalProcessFollowed : Bool) : Bool :=
  revisionNecessary && originalProcessFollowed

theorem approvedPlanRevisionFollowsOriginalProcess {necessary originalProcess : Bool}
    (h : coalPlanRevision necessary originalProcess = true) : originalProcess = true := by
  cases originalProcess <;> simp_all [coalPlanRevision]

example : coalPlanImplementation true true = true := by decide
example : coalPlanImplementation true false = false := by decide
example : coalPlanRevision true true = true := by decide
example : coalPlanRevision true false = false := by decide

/- 原文
第二十五条　煤炭经营企业在工商行政管理机关办理登记注册后，应于三十个工作日内向所在地的同级人民政府煤炭行业管理部门进行告知性备案。在国家工商行政管理总局登记注册的企业，向自治区人民政府煤炭行业管理部门进行告知性备案。
-/

/- 煤炭经营企业告知性备案机关和期限。登记后三十个工作日内向所在地同级煤炭行业管理部门备案。在国家工商行政管理总局登记的，向自治区煤炭行业管理部门备案。 -/
inductive CoalFilingAuthority where
  | localCounterpart
  | autonomousRegion
  deriving DecidableEq

def coalFiling (registeredNationally : Bool) (recipient : CoalFilingAuthority)
    (workdays : Nat) : Bool :=
  decide (workdays ≤ 30) &&
    decide (recipient = if registeredNationally then .autonomousRegion else .localCounterpart)

theorem nationalRegistrationRequiresRegionalFiling {recipient : CoalFilingAuthority} {days : Nat}
    (h : coalFiling true recipient days = true) : recipient = .autonomousRegion := by
  cases recipient <;> simp_all [coalFiling]

example : coalFiling true .autonomousRegion 30 = true := by decide
example : coalFiling true .localCounterpart 3 = false := by decide
example : coalFiling false .localCounterpart 31 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国煤炭法》办法»
