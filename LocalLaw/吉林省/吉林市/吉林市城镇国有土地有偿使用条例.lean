import Std

/- 《吉林市城镇国有土地有偿使用条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市城镇国有土地有偿使用条例»

/- 原文
第二十五条　国有土地租赁，可采取招标、拍卖或者协议的方式。
采取协议租赁国有土地的租金，不得低于租赁底价和政府公布的基准地价折算的最低租金标准。
-/

/- 协议租赁国有土地的租金下限。协议租金同时受租赁底价和按政府公布基准地价折算的最低租金标准约束。 -/
def agreedRentMeetsFloors (rent leaseFloor convertedFloor : Nat) : Prop :=
  leaseFloor ≤ rent ∧ convertedFloor ≤ rent

theorem rent_meets_maximum_floor (rent leaseFloor convertedFloor : Nat) :
    agreedRentMeetsFloors rent leaseFloor convertedFloor ↔ max leaseFloor convertedFloor ≤ rent := by
  exact Nat.max_le.symm

example : agreedRentMeetsFloors 120 100 120 := by unfold agreedRentMeetsFloors; decide
example : ¬ agreedRentMeetsFloors 110 100 120 := by unfold agreedRentMeetsFloors; decide

/- 原文
第二十九条　因社会公共利益的需要，政府依照法律程序提前收回承租土地使用权的，应在收回前由自然资源主管部门以书面形式通知土地使用者，同时在租赁地块范围内进行公告，并对土地使用者给予相应补偿。
-/

/- 政府为公共利益依法提前收回承租土地使用权时的手续。自然资源主管部门须在收回前书面通知土地使用者，同时在地块内公告，并给予补偿。 -/
def recoveryProcedure (writtenNoticeBeforeRecovery simultaneousPostingInParcel compensation : Bool) : Prop :=
  writtenNoticeBeforeRecovery = true ∧ simultaneousPostingInParcel = true ∧ compensation = true

theorem recovery_requires_notice_and_posting {notice posting compensation : Bool}
    (h : recoveryProcedure notice posting compensation) : notice = true ∧ posting = true :=
  ⟨h.1, h.2.1⟩

example : recoveryProcedure true true true := by unfold recoveryProcedure; decide
example : ¬ recoveryProcedure true false true := by unfold recoveryProcedure; decide

end LocalLaw.«吉林省».«吉林市».«吉林市城镇国有土地有偿使用条例»
