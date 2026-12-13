import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第八条（节选）　饮用水源一级保护区、二级保护区的水质，分别适用国家《地表水环境质量标准》的Ⅱ类、Ⅲ类标准。
饮用水水源保护分区与标准
-/
-- 分区与待核适用标准各自唯一，判断法定标准对应，不判断水质达标。
def appliesTo_af61c35e1ea6_8 (primaryZone classTwo secondaryZone classThree : Bool) : Bool :=
  (primaryZone && classTwo) || (secondaryZone && classThree)
theorem rule_af61c35e1ea6_8 : appliesTo_af61c35e1ea6_8 false false true true = true ∧ appliesTo_af61c35e1ea6_8 false true false false = false := by decide
example : appliesTo_af61c35e1ea6_8 false false true true = true := by decide
example : appliesTo_af61c35e1ea6_8 true true false false = true := by decide
example : appliesTo_af61c35e1ea6_8 false true false false = false := by decide
example : appliesTo_af61c35e1ea6_8 true false false false = false := by decide
example : appliesTo_af61c35e1ea6_8 false false false true = false := by decide
example : appliesTo_af61c35e1ea6_8 false false true false = false := by decide

end LocalLaw.Supplement
