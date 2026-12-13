import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第四十二条（节选）　集体合同期满前三个月内，任何一方均可向对方提出重新订立的要求。
集体合同的有效期限和续签时点
-/
-- 窗口首日按到期日前三个月的日历规则另行给定。
def newTerms_7912c8cb29ce_42 (party : Bool) (first today expiry : Nat) : Bool :=
  decide (party = true ∧ first ≤ today ∧ today < expiry)
theorem rule_7912c8cb29ce_42 (a b : Nat) : newTerms_7912c8cb29ce_42 true a b b = false := by simp [newTerms_7912c8cb29ce_42]
example : newTerms_7912c8cb29ce_42 true 1 1 92 = true := by decide
example : newTerms_7912c8cb29ce_42 true 1 92 92 = false := by decide
example : newTerms_7912c8cb29ce_42 false 1 2 92 = false := by decide

end LocalLaw.Supplement
