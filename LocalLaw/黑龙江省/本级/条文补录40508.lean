import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十九条（节选）　省内其他有关文物保护管理的规定，凡与本条例有抵触的以本条例为准。
本条例优先适用的条件
-/
-- 仅限省内其他文物保护管理规定与本条例抵触。
def appliesTo_68dcd8146f67_39 (otherInProvince heritageManagement conflictsWithThis : Bool) : Bool :=
  otherInProvince && heritageManagement && conflictsWithThis
theorem rule_68dcd8146f67_39 : appliesTo_68dcd8146f67_39 true true true = true ∧ appliesTo_68dcd8146f67_39 false true true = false := by decide
example : appliesTo_68dcd8146f67_39 true true true = true := by decide
example : appliesTo_68dcd8146f67_39 false true true = false := by decide
example : appliesTo_68dcd8146f67_39 true false true = false := by decide
example : appliesTo_68dcd8146f67_39 true true false = false := by decide

end LocalLaw.Supplement
