import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第七条（节选）　使用土地的单位和个人，有防止该土地沙化的义务。使用已经沙化的土地的单位和个人，有治理该沙化土地的义务。
沙化土地治理义务
-/
-- 使用者指使用该地的单位或个人，第二句治理义务与一般预防义务分开。
def appliesTo_25760ed43daa_7 (landUser alreadyDesertified : Bool) : Bool :=
  landUser && alreadyDesertified
theorem rule_25760ed43daa_7 : appliesTo_25760ed43daa_7 true true = true ∧ appliesTo_25760ed43daa_7 false true = false := by decide
example : appliesTo_25760ed43daa_7 true true = true := by decide
example : appliesTo_25760ed43daa_7 false true = false := by decide
example : appliesTo_25760ed43daa_7 true false = false := by decide

end LocalLaw.Supplement
