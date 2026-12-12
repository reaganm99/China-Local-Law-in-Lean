import Std

/- 《佳木斯市城市机动车停车条例》
国家库镜像公布日 2024-11-06，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
公安机关交通管理部门和城市管理综合执法部门每年至少开展一次道路停车泊位评估。
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«道路停车泊位评估»

/- 原文 · 第十九条（全文）
第十九条　道路停车泊位位置和数量的设置规划应当由公安机关交通管理部门和城市管理综合执法部门依照各自管理权限，根据城市道路状况、区域停车需求、车辆通行条件和道路承载能力进行编制，依法履行相关法定程序后公布实施。
公安机关交通管理部门和城市管理综合执法部门应当对道路停车泊位每年开展至少一次的评估工作，根据道路交通条件和道路停车需求变化等情况及时对道路停车泊位进行调整，并向社会公示。
有下列情形之一的，应当撤除或者调整道路停车泊位：
（一）道路交通状况发生变化，已影响车辆、行人正常通行的；
（二）道路周边的公共停车场已能满足机动车停车需要的；
（三）道路状态发生变化不适合停放车辆的；
（四）应当撤除或者调整道路停车泊位的其他情形。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«道路停车泊位评估»
