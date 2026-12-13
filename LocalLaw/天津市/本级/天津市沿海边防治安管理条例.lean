import Std

/- 《天津市沿海边防治安管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2016-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
-/

namespace LocalLaw.«天津市».«本级».«天津市沿海边防治安管理条例»

/- 原文
第十六条　公安边防部门对船舶所有人和出海作业人员，应当进行治安防范和相关法律知识的宣传教育活动。
-/

/- 公安边防宣传教育职责。公安边防部门对船舶所有人及出海作业人员开展治安防范和法律知识教育 -/
def coastalLegalEducationDuty (publicSecurityBorderAuthority vesselOwner seaWorker legalAndPreventionEducation : Bool) : Bool :=
  publicSecurityBorderAuthority && (vesselOwner || seaWorker) && legalAndPreventionEducation

theorem coastalLegalEducationDutyBoundary :
    coastalLegalEducationDuty true true true true = true ∧ coastalLegalEducationDuty true true true false = false := by decide

example : coastalLegalEducationDuty true true true true = true := by decide
example : coastalLegalEducationDuty true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市沿海边防治安管理条例»
