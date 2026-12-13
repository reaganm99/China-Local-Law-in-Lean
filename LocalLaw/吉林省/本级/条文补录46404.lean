import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三十一条（节选）　不得采集或者使用未经艾滋病检测或者艾滋病检测阳性的人体组织、器官、细胞、骨髓、精液等，但是用于艾滋病防治科研、教学的除外。
分项核对（科研教学例外）
-/
-- 仅核对采集或使用本条所列材料的禁令，未经检测或检测阳性均属该分支，原文明确例外限于艾滋病防治科研、教学用途，其他规范另计。
def appliesTo_5bf8b144e547_31 (coveredMaterial collectionOrUse untested positive specifiedResearchOrTeaching : Bool) : Bool :=
  coveredMaterial && (collectionOrUse && ((untested || positive) && !specifiedResearchOrTeaching))
theorem rule_5bf8b144e547_31 (coveredMaterial collectionOrUse untested positive specifiedResearchOrTeaching : Bool) :
    appliesTo_5bf8b144e547_31 coveredMaterial collectionOrUse untested positive specifiedResearchOrTeaching = true ↔ coveredMaterial = true ∧ (collectionOrUse = true ∧ ((untested = true ∨ positive = true) ∧ specifiedResearchOrTeaching = false)) := by
  simp [appliesTo_5bf8b144e547_31]
example : appliesTo_5bf8b144e547_31 true true true true false = true := by decide
example : appliesTo_5bf8b144e547_31 true true true false false = true := by decide
example : appliesTo_5bf8b144e547_31 true true false true false = true := by decide
example : appliesTo_5bf8b144e547_31 true true true true true = false := by decide
example : appliesTo_5bf8b144e547_31 true true true false true = false := by decide
example : appliesTo_5bf8b144e547_31 true true false true true = false := by decide
example : appliesTo_5bf8b144e547_31 true true false false true = false := by decide
example : appliesTo_5bf8b144e547_31 true true false false false = false := by decide

end LocalLaw.Supplement
