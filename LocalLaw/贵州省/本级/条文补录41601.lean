import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第三十八条（节选）　本条例中的养殖场，是指养殖户常年存栏量为三百头以上的猪、羊，三千羽以上的鸡、鸭和五十头以上的牛的畜禽养殖场，以及其他类型的畜禽养殖场。
养殖场的明列规模条件
-/
-- 养殖场的明列规模条件。每次仅选择一种畜禽，按常年存栏头数或羽数比较，其他类型不作排除。
def livestockCounts_cc8208665eda_38 (pigOrSheep chickenOrDuck cattle : Bool) (count : Nat) : Bool :=
  (pigOrSheep && decide (300 ≤ count)) || (chickenOrDuck && decide (3000 ≤ count)) || (cattle && decide (50 ≤ count))
theorem rule_cc8208665eda_38 : livestockCounts_cc8208665eda_38 true false false 300 = true ∧ livestockCounts_cc8208665eda_38 true false false 299 = false := by decide
example : livestockCounts_cc8208665eda_38 true false false 300 = true := by decide
example : livestockCounts_cc8208665eda_38 false true false 3000 = true := by decide
example : livestockCounts_cc8208665eda_38 false false true 50 = true := by decide
example : livestockCounts_cc8208665eda_38 true false false 299 = false := by decide
example : livestockCounts_cc8208665eda_38 false true false 2999 = false := by decide
example : livestockCounts_cc8208665eda_38 false false true 49 = false := by decide

end LocalLaw.Supplement
