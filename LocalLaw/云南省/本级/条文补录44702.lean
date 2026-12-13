import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第四十二条（节选）　机动车在道路上发生交通事故以及其他原因妨碍交通又难以移动，或者泼漏油污等物质影响道路交通安全的，驾驶人应当持续开启危险报警闪光灯，并在有来车方向50米至100米处设置警告标志等设施扩大示警距离，夜间还应当同时开启示廓灯和后位灯，并迅速报警。
道路交通警告标志的方向和距离
-/
-- 道路交通警告标志的方向和距离。仅按条列事件和来车方向核对整米区间，妨碍交通且难移动与泼漏影响安全分列，灯光及报警另计。
def roadWarningSign_3448b42a8954_42 (vehicleObstructedAndImmobile spillAffectsSafety approachingDirection : Bool) (distanceMeters : Nat) : Bool :=
  (vehicleObstructedAndImmobile || spillAffectsSafety) && approachingDirection && decide (50 ≤ distanceMeters ∧ distanceMeters ≤ 100)
theorem rule_3448b42a8954_42 : roadWarningSign_3448b42a8954_42 true false true 50 = true ∧ roadWarningSign_3448b42a8954_42 true false true 49 = false := by decide
example : roadWarningSign_3448b42a8954_42 true false true 50 = true := by decide
example : roadWarningSign_3448b42a8954_42 false true true 100 = true := by decide
example : roadWarningSign_3448b42a8954_42 true false true 49 = false := by decide
example : roadWarningSign_3448b42a8954_42 false true true 101 = false := by decide
example : roadWarningSign_3448b42a8954_42 true false false 80 = false := by decide
example : roadWarningSign_3448b42a8954_42 false false true 75 = false := by decide

end LocalLaw.Supplement
