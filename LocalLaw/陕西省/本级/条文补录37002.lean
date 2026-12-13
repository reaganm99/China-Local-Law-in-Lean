import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十三条（节选）　农村村民每户只能有一处宅基地，城市郊区、平原每户不超过一百三十三平方米，川地、塬地每户不超过二百平方米，山地、丘陵地每户不超过二百六十七平方米。
农村宅基地处数与各区面积上限
-/
-- 以已经有宅基地的农村村民户为前提，按一户一处和整平方米数核对面积上限。
def housePlot_1882bff3fd14_53 (count : Nat) (area : String) (squareMetres : Nat) : Bool :=
  count == 1 && (((area == "城市郊区" || area == "平原") && decide (squareMetres ≤ 133)) ||
    ((area == "川地" || area == "塬地") && decide (squareMetres ≤ 200)) ||
    ((area == "山地" || area == "丘陵地") && decide (squareMetres ≤ 267)))
theorem rule_1882bff3fd14_53 : housePlot_1882bff3fd14_53 1 "平原" 133 = true ∧ housePlot_1882bff3fd14_53 2 "山地" 1 = false := by decide
example : housePlot_1882bff3fd14_53 1 "平原" 133 = true := by decide
example : housePlot_1882bff3fd14_53 1 "川地" 200 = true := by decide
example : housePlot_1882bff3fd14_53 1 "山地" 267 = true := by decide
example : housePlot_1882bff3fd14_53 2 "山地" 1 = false := by decide
example : housePlot_1882bff3fd14_53 1 "城市郊区" 134 = false := by decide
example : housePlot_1882bff3fd14_53 1 "塬地" 201 = false := by decide
example : housePlot_1882bff3fd14_53 1 "丘陵地" 268 = false := by decide

end LocalLaw.Supplement
