import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第二十二条（节选）　禁止向人民防空工程内部及其孔口附近排放废水、废气和倾倒废弃物。
分项核对（环境污染禁令）
-/
-- 只译第一句。地点须属工程内部或孔口附近，三个行为分别为排放废水、排放废气、倾倒废弃物。
def appliesTo_02d3bc83e797_22 (coveredLocation wasteWater wasteGas dumpsWaste : Bool) : Bool :=
  coveredLocation && (wasteWater || (wasteGas || dumpsWaste))
theorem rule_02d3bc83e797_22 (coveredLocation wasteWater wasteGas dumpsWaste : Bool) :
    appliesTo_02d3bc83e797_22 coveredLocation wasteWater wasteGas dumpsWaste = true ↔ coveredLocation = true ∧ (wasteWater = true ∨ (wasteGas = true ∨ dumpsWaste = true)) := by
  simp [appliesTo_02d3bc83e797_22]
example : appliesTo_02d3bc83e797_22 true true true true = true := by decide
example : appliesTo_02d3bc83e797_22 true true true false = true := by decide
example : appliesTo_02d3bc83e797_22 true true false true = true := by decide
example : appliesTo_02d3bc83e797_22 true true false false = true := by decide
example : appliesTo_02d3bc83e797_22 true false true true = true := by decide
example : appliesTo_02d3bc83e797_22 true false false false = false := by decide
example : appliesTo_02d3bc83e797_22 false true true true = false := by decide
example : appliesTo_02d3bc83e797_22 false true true false = false := by decide
example : appliesTo_02d3bc83e797_22 false true false true = false := by decide
example : appliesTo_02d3bc83e797_22 false true false false = false := by decide

end LocalLaw.Supplement
