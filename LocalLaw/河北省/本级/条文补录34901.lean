import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十五条（节选）　本条例所称的"以上"含本数在内，"以下"不含本数在内。
地方条文的数额用语与边界
-/
def quotedLimit_993d59fb52a0_25 (above : Bool) (v n : Nat) : Bool :=
  if above then decide (n ≤ v) else decide (v < n)
theorem rule_993d59fb52a0_25 (n : Nat) :
    quotedLimit_993d59fb52a0_25 true n n = true ∧ quotedLimit_993d59fb52a0_25 false n n = false := by simp [quotedLimit_993d59fb52a0_25]
example : quotedLimit_993d59fb52a0_25 true 3 3 = true := by decide
example : quotedLimit_993d59fb52a0_25 false 3 3 = false := by decide
example : quotedLimit_993d59fb52a0_25 false 4 3 = false := by decide

end LocalLaw.Supplement
