import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第三十四条（节选）　警务辅助人员不得有下列行为:（一）散布有损宪法权威、中国共产党领导和国家声誉的言论，组织或者参加旨在反对宪法、中国共产党领导和国家的集会、游行、示威等活动；（二）泄露国家秘密、工作秘密或者因工作知悉的商业秘密、个人隐私和信息；
警务辅助人员泄密禁令的适用分支
-/
-- 仅译第二项，商业秘密和个人隐私信息限因工作知悉，不判断信息密级及其他责任。
def appliesTo_0ee12b4ac75d_34 (auxiliaryOfficer disclosed stateSecret workSecret knownThroughWork businessSecret personalPrivacy personalInformation : Bool) : Bool :=
  auxiliaryOfficer && disclosed && (stateSecret || workSecret || (knownThroughWork && (businessSecret || personalPrivacy || personalInformation)))
theorem rule_0ee12b4ac75d_34 : appliesTo_0ee12b4ac75d_34 true true false false true false false true = true ∧ appliesTo_0ee12b4ac75d_34 false true false true false false false false = false := by decide
example : appliesTo_0ee12b4ac75d_34 true true false false true false false true = true := by decide
example : appliesTo_0ee12b4ac75d_34 true true false false true false true false = true := by decide
example : appliesTo_0ee12b4ac75d_34 true true false false true true false false = true := by decide
example : appliesTo_0ee12b4ac75d_34 true true false true false false false false = true := by decide
example : appliesTo_0ee12b4ac75d_34 true true true false false false false false = true := by decide
example : appliesTo_0ee12b4ac75d_34 false true false true false false false false = false := by decide
example : appliesTo_0ee12b4ac75d_34 true false false true false false false false = false := by decide
example : appliesTo_0ee12b4ac75d_34 true true false false false false false false = false := by decide
example : appliesTo_0ee12b4ac75d_34 true true false false false false false true = false := by decide
example : appliesTo_0ee12b4ac75d_34 true true false false true false false false = false := by decide

end LocalLaw.Supplement
