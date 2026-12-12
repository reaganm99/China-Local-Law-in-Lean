import Std

/- 《苏州市电梯安全条例》
苏州市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市电梯安全条例»

/- 原文
第二十八条　在本市从事电梯检验、检测的机构应当在首次开展业务前，报告市特种设备安全监督管理部门。
-/

/- 电梯检验、检测机构首次在本市开展业务的报告程序。首次在本市开展检验或检测业务前须向市特种设备安全监督管理部门报告。 -/
def firstInspectionBusinessProcedure
    (startsLocalBusiness reportsToCityAuthority : Bool) (reportedAt startsAt : Nat) : Prop :=
  startsLocalBusiness = true → reportsToCityAuthority = true ∧ reportedAt < startsAt

theorem sameTimeReportFailsFirstBusinessProcedure (time : Nat) :
    ¬ firstInspectionBusinessProcedure true true time time := by
  intro procedure
  exact (Nat.lt_irrefl time) (procedure rfl).2

example : firstInspectionBusinessProcedure true true 2 3 := by
  unfold firstInspectionBusinessProcedure
  decide

example : ¬ firstInspectionBusinessProcedure true false 2 3 := by
  unfold firstInspectionBusinessProcedure
  decide

/- 原文
第三十二条　特种设备安全监督管理部门应当完善电梯安全公共服务平台，汇集电梯运行监测、维护保养、检验、检测、应急处置等数据，实现电梯基础信息查询、运行状态监测、故障预警、数据统计分析等功能。
电梯生产、使用、维护保养单位和检验、检测机构，应当按照特种设备安全监督管理部门要求提供相关数据。
除法律、法规另有规定外，特种设备安全监督管理部门和电梯使用、维护保养单位不得向其他任何单位或者个人提供电梯乘用人的个人信息。
-/

/- 特种设备安全监督管理部门及电梯使用、维护保养单位向外提供乘用人个人信息。有关主体不得向其他单位或个人提供乘用人个人信息，法律、法规另有规定时除外。 -/
def passengerDataDisclosureProhibited
    (coveredEntity externalPassengerDataDisclosure statutoryException : Bool) : Bool :=
  coveredEntity && externalPassengerDataDisclosure && !statutoryException

theorem coveredDisclosureNeedsStatutoryException (statutoryException : Bool) :
    passengerDataDisclosureProhibited true true statutoryException = !statutoryException := by
  rfl

example : passengerDataDisclosureProhibited true true false = true := by decide
example : passengerDataDisclosureProhibited true true true = false := by decide
example : passengerDataDisclosureProhibited true false false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市电梯安全条例»
