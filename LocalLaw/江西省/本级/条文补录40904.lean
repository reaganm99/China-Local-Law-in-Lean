import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四十四条（节选）　禁止将国家禁用或者不符合质量标准的保鲜剂、防腐剂、添加剂等材料用于水产品加工、储存和运输，禁止含有有毒、有害物质等不符合质量安全标准的水产品上市销售。
水产品加工储运禁用材料
-/
-- 限保鲜剂防腐剂添加剂等材料，禁用与质量不合格是独立条件。
def appliesTo_1aa3b7c3a431_44 (processing storage transport listedMaterial nationallyBanned substandard : Bool) : Bool :=
  (processing || storage || transport) && listedMaterial && (nationallyBanned || substandard)
theorem rule_1aa3b7c3a431_44 : appliesTo_1aa3b7c3a431_44 false false true true false true = true ∧ appliesTo_1aa3b7c3a431_44 false false false true false true = false := by decide
example : appliesTo_1aa3b7c3a431_44 false false true true false true = true := by decide
example : appliesTo_1aa3b7c3a431_44 false false true true true false = true := by decide
example : appliesTo_1aa3b7c3a431_44 false true false true false true = true := by decide
example : appliesTo_1aa3b7c3a431_44 false true false true true false = true := by decide
example : appliesTo_1aa3b7c3a431_44 true false false true false true = true := by decide
example : appliesTo_1aa3b7c3a431_44 true false false true true false = true := by decide
example : appliesTo_1aa3b7c3a431_44 false false false true false true = false := by decide
example : appliesTo_1aa3b7c3a431_44 false false true false false true = false := by decide
example : appliesTo_1aa3b7c3a431_44 false false true true false false = false := by decide

end LocalLaw.Supplement
