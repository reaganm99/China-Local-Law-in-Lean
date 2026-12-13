import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十九条（节选）　但因科学研究，确需网捕、电子诱捕的除外。
分项核对（科研例外）
-/
-- 仅译本条对因科学研究确需所列方式的除外条件，不推定满足其他许可。
def appliesTo_d9f667b498b0_19 (scientificResearch netsNecessary electronicCaptureNecessary : Bool) : Bool :=
  scientificResearch && (netsNecessary || electronicCaptureNecessary)
theorem rule_d9f667b498b0_19 (scientificResearch netsNecessary electronicCaptureNecessary : Bool) :
    appliesTo_d9f667b498b0_19 scientificResearch netsNecessary electronicCaptureNecessary = true ↔ scientificResearch = true ∧ (netsNecessary = true ∨ electronicCaptureNecessary = true) := by
  simp [appliesTo_d9f667b498b0_19]
example : appliesTo_d9f667b498b0_19 true true true = true := by decide
example : appliesTo_d9f667b498b0_19 true true false = true := by decide
example : appliesTo_d9f667b498b0_19 true false true = true := by decide
example : appliesTo_d9f667b498b0_19 true false false = false := by decide
example : appliesTo_d9f667b498b0_19 false true true = false := by decide
example : appliesTo_d9f667b498b0_19 false true false = false := by decide
example : appliesTo_d9f667b498b0_19 false false true = false := by decide
example : appliesTo_d9f667b498b0_19 false false false = false := by decide

end LocalLaw.Supplement
