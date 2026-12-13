import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第二条（节选）　本规定适用于本省管辖海域内非军事船舶大气污染防治。
船舶大气污染规定适用界限
-/
-- 按本省管辖海域、非军事船舶和大气污染防治事项共同判定。
def appliesTo_af2fb4a244c4_2 (provincialWaters nonMilitaryVessel airPollutionControl : Bool) : Bool :=
  provincialWaters && nonMilitaryVessel && airPollutionControl
theorem rule_af2fb4a244c4_2 : appliesTo_af2fb4a244c4_2 true true true = true ∧ appliesTo_af2fb4a244c4_2 false true true = false := by decide
example : appliesTo_af2fb4a244c4_2 true true true = true := by decide
example : appliesTo_af2fb4a244c4_2 false true true = false := by decide
example : appliesTo_af2fb4a244c4_2 true false true = false := by decide
example : appliesTo_af2fb4a244c4_2 true true false = false := by decide

end LocalLaw.Supplement
