import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八十二条（节选）　禁止危害国家安全、损害社会公共利益、危害人体健康、危害生物安全、危害生态环境安全、违背科研诚信和科技伦理的科学技术研究开发和应用活动。
禁止研发应用活动的公益与伦理分支
-/
-- 限科学技术研究开发或应用，列举部分独立禁止事由，危害和违反均由外部认定。
def appliesTo_1ee820d50066_82 (researchDevelopment application harmsPublicInterest harmsHealth violatesIntegrity violatesTechEthics : Bool) : Bool :=
  (researchDevelopment || application) && (harmsPublicInterest || harmsHealth || violatesIntegrity || violatesTechEthics)
theorem rule_1ee820d50066_82 : appliesTo_1ee820d50066_82 false true false false false true = true ∧ appliesTo_1ee820d50066_82 false false false false false true = false := by decide
example : appliesTo_1ee820d50066_82 false true false false false true = true := by decide
example : appliesTo_1ee820d50066_82 false true false false true false = true := by decide
example : appliesTo_1ee820d50066_82 false true false true false false = true := by decide
example : appliesTo_1ee820d50066_82 false true true false false false = true := by decide
example : appliesTo_1ee820d50066_82 true false false false false true = true := by decide
example : appliesTo_1ee820d50066_82 true false false false true false = true := by decide
example : appliesTo_1ee820d50066_82 true false false true false false = true := by decide
example : appliesTo_1ee820d50066_82 true false true false false false = true := by decide
example : appliesTo_1ee820d50066_82 false false false false false true = false := by decide
example : appliesTo_1ee820d50066_82 false true false false false false = false := by decide

end LocalLaw.Supplement
