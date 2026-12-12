import Std

/- 《甘南藏族自治州公共文化服务促进条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2021-04-27，施行日 2021-04-27
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州公共文化服务促进条例»

/- 原文
第十四条　自治州、县（市）人民政府自然资源部门应当将公共文化设施建设用地纳入本级国土空间规划。
任何单位和个人不得侵占公共文化设施建设用地或者擅自改变其用途。因特殊情况需要调整公共文化设施建设用地的，应当重新确定建设用地再依法依规进行调整。调整后的公共文化设施建设用地不得少于原有面积。
-/

/- 公共文化设施建设用地调整。因特殊情况需调整时，先重新确定建设用地，再依法依规调整，调整后的面积不得减少。 -/
def culturalLandAdjustment (specialNeed designatedBefore lawful : Bool)
    (oldArea newArea : Nat) : Bool :=
  specialNeed && designatedBefore && lawful && decide (oldArea ≤ newArea)

theorem smallerReplacementLandFailsAdjustment (oldArea newArea : Nat)
    (smaller : newArea < oldArea) :
    culturalLandAdjustment true true true oldArea newArea = false := by
  simp [culturalLandAdjustment, Nat.not_le_of_lt smaller]

example : culturalLandAdjustment true true true 500 500 = true := by decide
example : culturalLandAdjustment true false true 500 600 = false := by decide

/- 原文
第三十三条　公共文化设施管理单位应当建立服务项目、开放时间等公示制度；公共文化设施因维修等原因需要暂时停止开放，应当提前七日向公众公告，因突发性原因需要暂时停止开放的除外。
公共文化设施开放时间应当与公众工作时间、学习时间适当错开。学生寒暑假期间，公共文化设施应当适当延长开放时间。承担基本公共文化服务的公益性文化单位应当在公休日开放，在其他国家法定节假日应当安排适当的开放时间。
-/

/- 公共文化设施暂时停止开放的公告。维修等原因临时停开须至少提前七日向公众公告，突发性原因停开适用例外。 -/
def temporaryClosureNotice (suddenReason publicNotice : Bool)
    (advanceDays : Nat) : Bool :=
  suddenReason || (publicNotice && decide (7 ≤ advanceDays))

theorem sixDaysFailsForOrdinaryTemporaryClosure :
    temporaryClosureNotice false true 6 = false := by decide

example : temporaryClosureNotice false true 7 = true := by decide
example : temporaryClosureNotice false false 8 = false := by decide
example : temporaryClosureNotice true false 0 = true := by decide

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州公共文化服务促进条例»
