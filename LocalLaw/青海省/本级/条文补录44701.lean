import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十一条（节选）　献血者捐献单采血小板的，每捐献一人份血小板按照献血全血四百毫升计算。
血小板捐献权益的全血折算记账
-/
-- 血小板捐献权益的全血折算记账。限已捐献的正整数人份与折算毫升数核对，仅表示条例计入的权益额度。
def donationCredit_cb302f924219_21 (units creditedMl : Nat) : Bool :=
  decide (0 < units) && creditedMl == units * 400
theorem rule_cb302f924219_21 : donationCredit_cb302f924219_21 1 400 = true ∧ donationCredit_cb302f924219_21 0 0 = false := by decide
example : donationCredit_cb302f924219_21 1 400 = true := by decide
example : donationCredit_cb302f924219_21 2 800 = true := by decide
example : donationCredit_cb302f924219_21 3 1200 = true := by decide
example : donationCredit_cb302f924219_21 0 0 = false := by decide
example : donationCredit_cb302f924219_21 1 399 = false := by decide
example : donationCredit_cb302f924219_21 1 401 = false := by decide
example : donationCredit_cb302f924219_21 2 400 = false := by decide

end LocalLaw.Supplement
