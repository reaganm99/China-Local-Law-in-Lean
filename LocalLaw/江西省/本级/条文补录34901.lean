import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第二十二条（节选）　集体合同期限为一至三年，专项集体合同的期限为一年。
集体合同的有效期限和续签时点
-/
def termByKind_a9f5c93d8fb4_22 (special : Bool) (months : Nat) : Bool :=
  if special then decide (months = 12) else decide (12 ≤ months ∧ months ≤ 36)
theorem rule_a9f5c93d8fb4_22 (m : Nat) : termByKind_a9f5c93d8fb4_22 true m = true ↔ m = 12 := by simp [termByKind_a9f5c93d8fb4_22]
example : termByKind_a9f5c93d8fb4_22 true 12 = true := by decide
example : termByKind_a9f5c93d8fb4_22 true 36 = false := by decide
example : termByKind_a9f5c93d8fb4_22 false 36 = true := by decide
example : termByKind_a9f5c93d8fb4_22 false 37 = false := by decide

end LocalLaw.Supplement
