import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第七条（节选）　凡是条件具备的地方，履行植树义务的公民，平原地区每人每年植树不少于三棵，山区、丘陵区、沙荒区每人每年植树不少于五棵；或者参加相应的育苗、整地、管护和其他绿化劳动。
年度绿化劳动的地域差异
-/
-- 按同一公民同一年度输入。其他方式须已认定属于相应的绿化劳动。
def regionalTrees_cc9f9c34a959_7 (feasible obligated : Bool) (area : String) (trees : Nat) (otherWork : Bool) : Bool :=
  feasible && obligated && (otherWork || (area == "平原" && decide (3 ≤ trees)) ||
    ((area == "山区" || area == "丘陵区" || area == "沙荒区") && decide (5 ≤ trees)))
theorem rule_cc9f9c34a959_7 : regionalTrees_cc9f9c34a959_7 true true "平原" 3 false = true ∧ regionalTrees_cc9f9c34a959_7 true true "沙荒区" 4 false = false := by decide
example : regionalTrees_cc9f9c34a959_7 true true "平原" 3 false = true := by decide
example : regionalTrees_cc9f9c34a959_7 true true "山区" 5 false = true := by decide
example : regionalTrees_cc9f9c34a959_7 true true "丘陵区" 0 true = true := by decide
example : regionalTrees_cc9f9c34a959_7 true true "沙荒区" 4 false = false := by decide
example : regionalTrees_cc9f9c34a959_7 true true "平原" 2 false = false := by decide
example : regionalTrees_cc9f9c34a959_7 false true "平原" 3 false = false := by decide

end LocalLaw.Supplement
