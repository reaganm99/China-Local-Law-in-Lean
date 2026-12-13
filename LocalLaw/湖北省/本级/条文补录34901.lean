import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第五十三条（节选）　本实施办法有关数额表述的"以上"、"以下"均含本数。
地方条文的数额用语与边界
-/
def quotedLimit_4631bcea6ac5_53 (above : Bool) (v n : Nat) : Bool :=
  if above then decide (n ≤ v) else decide (v ≤ n)
theorem rule_4631bcea6ac5_53 (n : Nat) :
    quotedLimit_4631bcea6ac5_53 true n n = true ∧ quotedLimit_4631bcea6ac5_53 false n n = true := by simp [quotedLimit_4631bcea6ac5_53]
example : quotedLimit_4631bcea6ac5_53 true 3 3 = true := by decide
example : quotedLimit_4631bcea6ac5_53 false 3 3 = true := by decide
example : quotedLimit_4631bcea6ac5_53 false 4 3 = false := by decide

end LocalLaw.Supplement
