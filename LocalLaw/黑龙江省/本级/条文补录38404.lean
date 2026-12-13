import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十六条（节选）　在道路上方安设的牌匾、横幅、管、线等，其净空高度为：车行道不得低于五点五米，人行道不得低于四点五米。
道路上方安设物净空
-/
-- 道路上方安设物净空。真为车行道，假为人行道，按分米比较。
def clearance_d3f68cd1e21b_56 (roadway : Bool) (decimetres : Nat) : Bool :=
  decide ((if roadway then 55 else 45) ≤ decimetres)
theorem rule_d3f68cd1e21b_56 : clearance_d3f68cd1e21b_56 true 55 = true ∧ clearance_d3f68cd1e21b_56 true 54 = false := by decide
example : clearance_d3f68cd1e21b_56 true 55 = true := by decide
example : clearance_d3f68cd1e21b_56 false 45 = true := by decide
example : clearance_d3f68cd1e21b_56 true 54 = false := by decide
example : clearance_d3f68cd1e21b_56 false 44 = false := by decide

end LocalLaw.Supplement
