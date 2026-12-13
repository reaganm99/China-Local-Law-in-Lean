import Std

/- 《白山市城市供水管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2019-04-04，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市供水管理条例»

/- 原文
第七条　城市供水工程建设，应当按照城市供水发展规划及其年度建设计划进行，与城市发展进度相匹配。
-/

/- 城市供水工程建设。城市供水工程建设应符合发展规划和年度建设计划，并与城市发展进度匹配 -/
def supplyConstructionCompliant (matchesPlan matchesAnnualPlan matchesCityProgress : Bool) : Bool :=
  matchesPlan && matchesAnnualPlan && matchesCityProgress

theorem supplyConstructionScheduleRequired (matchesPlan matchesAnnualPlan matchesCityProgress : Bool)
    (compliant : supplyConstructionCompliant matchesPlan matchesAnnualPlan matchesCityProgress = true) :
    matchesCityProgress = true := by
  simp [supplyConstructionCompliant] at compliant
  exact compliant.2

example : supplyConstructionCompliant true true true = true := by decide
example : supplyConstructionCompliant true true false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市供水管理条例»
