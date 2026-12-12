import Std

/- 《宁夏回族自治区电动自行车管理规定》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区电动自行车管理规定»

/- 原文
第八条　电动自行车所有权发生转移的，受让人应当自车辆交付之日起三十日内向公安机关交通管理部门申请转移登记；电动自行车登记内容发生变更的，所有人应当及时申请变更登记；电动自行车遗失、灭失的，所有人应当申请注销登记。
电动自行车号牌损坏、遗失的，所有人应当及时申请补办。
-/

/- 所有权转移登记。受让人自车辆交付之日起三十日内向公安机关交通管理部门申请。 -/
def TransferApplicationCompliant (elapsedDays : Nat) (toTrafficPolice : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ toTrafficPolice = true

theorem transferWithinDeadline (elapsedDays : Nat) (toTrafficPolice : Bool)
    (timely : elapsedDays ≤ 30) (correctAuthority : toTrafficPolice = true) :
    TransferApplicationCompliant elapsedDays toTrafficPolice :=
  ⟨timely, correctAuthority⟩

example : TransferApplicationCompliant 30 true := by unfold TransferApplicationCompliant; decide
example : ¬ TransferApplicationCompliant 31 true := by unfold TransferApplicationCompliant; decide
example : ¬ TransferApplicationCompliant 29 false := by unfold TransferApplicationCompliant; decide

/- 原文
第二十九条　公安机关交通管理部门依法扣留的拼装、改装、加装的电动自行车，应当当场出具凭证并告知当事人在规定期限内接受处理。当事人接受处理的，应当及时返还被扣留的电动自行车，逾期未接受处理且经公告三个月仍未接受处理的，公安机关交通管理部门依法处理。
-/

/- 扣留车辆逾期未处理。当事人逾期未接受处理且经公告三个月仍未接受处理的，由公安机关交通管理部门依法处理。 -/
def DispositionRequired (overdue announced stillUnresolved : Bool) (noticeMonths : Nat) : Prop :=
  overdue = true ∧ announced = true ∧ 3 ≤ noticeMonths ∧ stillUnresolved = true

theorem dispositionAfterNotice (overdue announced stillUnresolved : Bool) (noticeMonths : Nat)
    (late : overdue = true) (notice : announced = true) (elapsed : 3 ≤ noticeMonths)
    (pending : stillUnresolved = true) :
    DispositionRequired overdue announced stillUnresolved noticeMonths :=
  ⟨late, notice, elapsed, pending⟩

example : DispositionRequired true true true 3 := by unfold DispositionRequired; decide
example : ¬ DispositionRequired true true true 2 := by unfold DispositionRequired; decide
example : ¬ DispositionRequired true true false 3 := by unfold DispositionRequired; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区电动自行车管理规定»
