import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十一条（节选）　下列恐怖活动罪犯、极端主义罪犯由监狱、看守所单独关押：（一）恐怖活动、极端主义犯罪组织中的首要分子、共同犯罪中的主犯和罪行重大的；（二）服刑期间又犯罪或煽动、教唆其他罪犯违法犯罪的；（三）对抗教育改造且有暴力倾向的。
分项核对（单独关押第三项）
-/
-- 仅译本条两类罪犯对抗教育改造且有暴力倾向的分支，由外部认定事实，前两项另计。
def appliesTo_e68acf1bd3be_41 (specifiedOffender resistsEducation violentTendency : Bool) : Bool :=
  specifiedOffender && (resistsEducation && violentTendency)
theorem rule_e68acf1bd3be_41 (specifiedOffender resistsEducation violentTendency : Bool) :
    appliesTo_e68acf1bd3be_41 specifiedOffender resistsEducation violentTendency = true ↔ specifiedOffender = true ∧ (resistsEducation = true ∧ violentTendency = true) := by
  simp [appliesTo_e68acf1bd3be_41]
example : appliesTo_e68acf1bd3be_41 true true true = true := by decide
example : appliesTo_e68acf1bd3be_41 true true false = false := by decide
example : appliesTo_e68acf1bd3be_41 true false true = false := by decide
example : appliesTo_e68acf1bd3be_41 true false false = false := by decide
example : appliesTo_e68acf1bd3be_41 false true true = false := by decide
example : appliesTo_e68acf1bd3be_41 false true false = false := by decide

end LocalLaw.Supplement
