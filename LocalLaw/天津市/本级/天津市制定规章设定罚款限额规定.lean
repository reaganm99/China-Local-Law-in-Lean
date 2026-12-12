import Std

/- 《天津市制定规章设定罚款限额规定》
天津市人民代表大会常务委员会 · 索引公布日 1996-10-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87
-/

namespace LocalLaw.«天津市».«天津市制定规章设定罚款限额规定»

/- 原文
第二条　在尚未制定法律、法规的情况下，市人民政府制定规章需要设定罚款的，其罚款限额按照下列规定执行：
（一）对非经营活动中违反行政管理秩序的行为设定罚款不得超过1000元；
（二）对经营活动中违反行政管理秩序的行为设定罚款，有违法所得的，不得超过30000元；无违法所得的，不得超过10000元。
-/

/- 法律、法规尚未制定时市政府规章罚款上限。非经营行为上限一千元，经营行为无违法所得上限一万元，有违法所得上限三万元。 -/
def fineCapYuan (commercial hasUnlawfulProceeds : Bool) : Nat :=
  if commercial then
    if hasUnlawfulProceeds then 30000 else 10000
  else 1000

def fineWithinCap (commercial hasUnlawfulProceeds : Bool) (amountYuan : Nat) : Prop :=
  amountYuan ≤ fineCapYuan commercial hasUnlawfulProceeds

theorem commercialFineWithoutProceedsHasTenThousandCap (amountYuan : Nat) :
    fineWithinCap true false amountYuan ↔ amountYuan ≤ 10000 := by
  rfl

example : fineWithinCap true true 30000 := by unfold fineWithinCap fineCapYuan; decide
example : ¬ fineWithinCap true false 10001 := by unfold fineWithinCap fineCapYuan; decide
example : ¬ fineWithinCap false true 1001 := by unfold fineWithinCap fineCapYuan; decide

end LocalLaw.«天津市».«天津市制定规章设定罚款限额规定»
