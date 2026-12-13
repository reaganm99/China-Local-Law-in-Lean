import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第二十五条（节选）　集体合同期限为一至三年。
集体合同的有效期限和续签时点
-/
def termMonths_88b13df21348_25 (m : Nat) : Bool := decide (12 ≤ m ∧ m ≤ 36)
theorem rule_88b13df21348_25 (m : Nat) : termMonths_88b13df21348_25 m = true ↔ 12 ≤ m ∧ m ≤ 36 := by simp [termMonths_88b13df21348_25]
example : termMonths_88b13df21348_25 12 = true := by decide
example : termMonths_88b13df21348_25 36 = true := by decide
example : termMonths_88b13df21348_25 37 = false := by decide

end LocalLaw.Supplement
