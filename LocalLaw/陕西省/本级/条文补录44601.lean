import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第十九条（节选）　禁止屠宰、经营、运输下列动物和生产、经营、加工、贮藏、运输下列动物产品：（一）封锁疫区内与所发生动物疫病有关的；（二）疫区内易感染的；（三）依法应当检疫而未经检疫或者检疫不合格的；（四）染疫或者疑似染疫的；（五）病死或者死因不明的；（六）其他不符合国家有关动物防疫规定的。因实施集中无害化处理需要暂存、运输动物和动物产品并按照规定采取防疫措施的，不适用前款规定。
集中无害化处理所需暂存运输的法定例外
-/
-- 仅检查前款禁令的例外，暂存或运输须因实施集中无害化处理而必要且已按规定采取防疫措施。
def appliesTo_ea4629deffd2_19 (coveredAnimalOrProduct requiredForCentralizedTreatment temporaryStorage transportation preventionCompliant : Bool) : Bool :=
  coveredAnimalOrProduct && requiredForCentralizedTreatment && (temporaryStorage || transportation) && preventionCompliant
theorem rule_ea4629deffd2_19 : appliesTo_ea4629deffd2_19 true true false true true = true ∧ appliesTo_ea4629deffd2_19 false true false true true = false := by decide
example : appliesTo_ea4629deffd2_19 true true false true true = true := by decide
example : appliesTo_ea4629deffd2_19 true true true false true = true := by decide
example : appliesTo_ea4629deffd2_19 false true false true true = false := by decide
example : appliesTo_ea4629deffd2_19 true false false true true = false := by decide
example : appliesTo_ea4629deffd2_19 true true false false true = false := by decide
example : appliesTo_ea4629deffd2_19 true true false true false = false := by decide

end LocalLaw.Supplement
