import Std

/- 《辽宁省地质环境保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2023-11-17
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省地质环境保护条例»

/- 原文
第八条　县以上人民政府自然资源主管部门在本行政区域内负责组织地质环境动态监测，完善地质环境监测网络。
-/

/- 主管部门和本行政区域内的两项职责。县级以上人民政府自然资源主管部门在本行政区域内组织动态监测并完善监测网络 -/
inductive MonitoringReview
  | outsideScope | complete | incomplete
  deriving DecidableEq

def monitoringReview (countyLevelOrHigher naturalResourcesDepartment
    withinJurisdiction organizesMonitoring improvesNetwork : Bool) : MonitoringReview :=
  if countyLevelOrHigher && naturalResourcesDepartment && withinJurisdiction then
    if organizesMonitoring && improvesNetwork then .complete else .incomplete
  else .outsideScope

theorem monitoringReview_iff (level department jurisdiction monitoring network : Bool) :
    monitoringReview level department jurisdiction monitoring network = .complete ↔
      (level = true ∧ department = true ∧ jurisdiction = true) ∧
      (monitoring = true ∧ network = true) := by
  cases level <;> cases department <;> cases jurisdiction <;> cases monitoring <;>
    cases network <;> decide

example : monitoringReview true true true true true = .complete := rfl
example : monitoringReview true true true true false = .incomplete := rfl
example : monitoringReview true true false true true = .outsideScope := rfl

/- 原文
第二十一条　下列地质遗迹应当予以保护：
（一）对追溯地质历史具有重大科学研究价值的典型层型剖面（含副层型剖面）、生物化石组合带地层剖面、岩性岩相建造剖面及其典型地质构造剖面和构造形迹；
（二）对地球演化和生物进化具有重要科学文化价值的古生物化石及其产地和重要古人类、古生物活动遗迹；
（三）具有重大科学研究和观赏价值的奇特地质景观；
（四）具有特殊学科研究和观赏价值的岩石、矿物、宝玉石及其典型产地；
（五）具有独特医疗、保健作用或者科学研究价值的温泉、矿泉、矿泥、地下水活动痕迹以及具有特殊地质意义的瀑布、湖泊、奇泉；
（六）具有科学研究意义的典型地质灾害遗迹；
（七）需要保护的其他地质遗迹。
-/

/- 第三项奇特地质景观。奇特地质景观同时具有重大科学研究价值和观赏价值时符合本项保护条件 -/
def landscapeProtection (unusualGeologicalLandscape majorResearchValue viewingValue : Bool) :
    Bool :=
  unusualGeologicalLandscape && majorResearchValue && viewingValue

theorem landscapeProtection_iff (landscape researchValue viewingValue : Bool) :
    landscapeProtection landscape researchValue viewingValue = true ↔
      landscape = true ∧ researchValue = true ∧ viewingValue = true := by
  simp [landscapeProtection, Bool.and_eq_true, and_assoc]

example : landscapeProtection true true true = true := rfl
example : landscapeProtection true true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省地质环境保护条例»
