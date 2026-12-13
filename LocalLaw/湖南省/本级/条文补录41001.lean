import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十七条（节选）　同方向划有二条以上机动车道且没有限速标志、标线的，城市道路最高时速为七十公里，封闭的机动车专用道路和公路最高时速为九十公里。
同向多车道的法定最高时速
-/
-- 同向多车道的法定最高时速。仅核对无标志也无标线的情形，真为城市道路，假限原文所指封闭机动车专用道路和公路。
def roadLimit_bd2f37a387fe_27 (urban unmarked : Bool) (lanes kmPerHour : Nat) : Bool :=
  unmarked && decide (2 ≤ lanes) && kmPerHour == (if urban then 70 else 90)
theorem rule_bd2f37a387fe_27 : roadLimit_bd2f37a387fe_27 true true 2 70 = true ∧ roadLimit_bd2f37a387fe_27 true true 1 70 = false := by decide
example : roadLimit_bd2f37a387fe_27 true true 2 70 = true := by decide
example : roadLimit_bd2f37a387fe_27 false true 3 90 = true := by decide
example : roadLimit_bd2f37a387fe_27 true true 1 70 = false := by decide
example : roadLimit_bd2f37a387fe_27 true false 2 70 = false := by decide
example : roadLimit_bd2f37a387fe_27 false true 2 70 = false := by decide

end LocalLaw.Supplement
