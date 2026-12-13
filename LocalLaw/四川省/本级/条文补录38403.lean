import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第七条（节选）　义务消防队队员的条件是胜任消防工作、身体健康、十八岁至四十五周岁的男女公民。
义务消防队队员资格
-/
-- 义务消防队队员资格。按周岁比较两端，身体健康和胜任工作另行核定。
def volunteerFirefighter_98b3c83a6de2_7 (citizen fit qualified : Bool) (age : Nat) : Bool :=
  citizen && fit && qualified && decide (18 ≤ age ∧ age ≤ 45)
theorem rule_98b3c83a6de2_7 : volunteerFirefighter_98b3c83a6de2_7 true true true 18 = true ∧ volunteerFirefighter_98b3c83a6de2_7 true true true 17 = false := by decide
example : volunteerFirefighter_98b3c83a6de2_7 true true true 18 = true := by decide
example : volunteerFirefighter_98b3c83a6de2_7 true true true 45 = true := by decide
example : volunteerFirefighter_98b3c83a6de2_7 true true true 17 = false := by decide
example : volunteerFirefighter_98b3c83a6de2_7 true true true 46 = false := by decide
example : volunteerFirefighter_98b3c83a6de2_7 false true true 25 = false := by decide
example : volunteerFirefighter_98b3c83a6de2_7 true false true 25 = false := by decide

end LocalLaw.Supplement
