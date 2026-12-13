import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十条（节选）　下列恐怖活动罪犯、极端主义罪犯由监狱、看守所、社区矫正机构等分别进行教育改造、矫正：（一）被判处有期徒刑以上刑罚的；
分项核对（教育改造对象首项）
-/
-- 仅判断两类罪犯中被判处有期徒刑以上刑罚的第一项，具体执行机关与其他刑罚另核。
def appliesTo_e68acf1bd3be_40 (specifiedOffender fixedTermOrHigher : Bool) : Bool :=
  specifiedOffender && fixedTermOrHigher
theorem rule_e68acf1bd3be_40 (specifiedOffender fixedTermOrHigher : Bool) :
    appliesTo_e68acf1bd3be_40 specifiedOffender fixedTermOrHigher = true ↔ specifiedOffender = true ∧ fixedTermOrHigher = true := by
  simp [appliesTo_e68acf1bd3be_40]
example : appliesTo_e68acf1bd3be_40 true true = true := by decide
example : appliesTo_e68acf1bd3be_40 true false = false := by decide
example : appliesTo_e68acf1bd3be_40 false true = false := by decide
example : appliesTo_e68acf1bd3be_40 false false = false := by decide

end LocalLaw.Supplement
