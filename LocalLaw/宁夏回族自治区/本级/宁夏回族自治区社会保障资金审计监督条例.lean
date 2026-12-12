import Std

/- 《宁夏回族自治区社会保障资金审计监督条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2010-01-16，施行日 2010-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会保障资金审计监督条例»

/- 原文
第十二条　审计机关对被审计单位进行审计后，应当对审计事项出具审计报告或者作出审计决定。
审计机关应当在出具审计报告或者作出审计决定之日起五日内将审计报告或者审计决定送达被审计单位。审计决定自送达之日起生效。
-/

/- 审计报告或审计决定的送达。从出具报告或作出决定起算，五日以内送达。 -/
def article12TimelyDelivery (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ 5)
theorem article12_delivery_boundary :
    article12TimelyDelivery 5 = true ∧ article12TimelyDelivery 6 = false := by decide
example : article12TimelyDelivery 0 = true := by decide
example : article12TimelyDelivery 7 = false := by decide

/- 原文
第二十五条　对被审计单位违反社会保障资金管理规定的财务收支行为，由审计机关责令改正，可以通报批评，给予警告，并按照本条例第二十四条的规定对违法取得的资产作出处理；有违法所得的，处以违法所得一倍以上五倍以下罚款；没有违法所得的，处以五千元以上五万元以下罚款。
-/

/- 违规财务收支行为罚款幅度。有违法所得的按一至五倍计，无违法所得的按五千至五万元计，端点均计入。模型以零元表示无违法所得。 -/
def article25FineInRange (illegalIncome fine : Nat) : Bool :=
  if illegalIncome = 0 then decide (5000 ≤ fine ∧ fine ≤ 50000)
  else decide (illegalIncome ≤ fine ∧ fine ≤ 5 * illegalIncome)
theorem article25_income_cap (income : Nat) (h : income ≠ 0) :
    article25FineInRange income (5 * income) = true := by
  simp only [article25FineInRange, if_neg h, Nat.le_refl, and_true, decide_eq_true_eq]
  omega
example : article25FineInRange 0 50000 = true := by decide
example : article25FineInRange 0 4999 = false := by decide
example : article25FineInRange 2000 10001 = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会保障资金审计监督条例»
