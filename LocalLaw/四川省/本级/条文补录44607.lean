import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十一条（节选）　生产、销售、使用放射性同位素和射线装置的单位和其他生产经营者，应当按照国务院有关放射性同位素与射线装置放射防护的规定取得许可证。未取得许可证的，不得从事放射性同位素和射线装置生产、销售、使用活动。
未经许可生产销售使用的禁止分支
-/
-- 限单位和其他生产经营者从事条列活动，对许可是否缺失须已明确，其他转让或网络销售条款另计。
def appliesTo_a693e8884dc3_11 (coveredOperator isotope rayDevice producing selling usingDeviceOrIsotope licensed : Bool) : Bool :=
  coveredOperator && (isotope || rayDevice) && (producing || selling || usingDeviceOrIsotope) && !licensed
theorem rule_a693e8884dc3_11 : appliesTo_a693e8884dc3_11 true false true false false true false = true ∧ appliesTo_a693e8884dc3_11 false false true false false true false = false := by decide
example : appliesTo_a693e8884dc3_11 true false true false false true false = true := by decide
example : appliesTo_a693e8884dc3_11 true false true false true false false = true := by decide
example : appliesTo_a693e8884dc3_11 true false true true false false false = true := by decide
example : appliesTo_a693e8884dc3_11 true true false false false true false = true := by decide
example : appliesTo_a693e8884dc3_11 true true false false true false false = true := by decide
example : appliesTo_a693e8884dc3_11 true true false true false false false = true := by decide
example : appliesTo_a693e8884dc3_11 false false true false false true false = false := by decide
example : appliesTo_a693e8884dc3_11 true false false false false true false = false := by decide
example : appliesTo_a693e8884dc3_11 true false true false false false false = false := by decide
example : appliesTo_a693e8884dc3_11 true false true false false true true = false := by decide

end LocalLaw.Supplement
