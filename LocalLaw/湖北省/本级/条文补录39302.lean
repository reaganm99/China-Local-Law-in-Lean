import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第六条（节选）　农村集体资产可以按照所有权和经营权分离的原则，采取多种经营方式，实行有偿使用。
农村集体资产的经营原则
-/
-- 仅核对本条允许的所有经营分离且有偿使用分支，未推定必须采用。
def appliesTo_bf2ee9bb75b2_6 (ruralCollectiveAsset separateOwnershipOperation paidUse : Bool) : Bool :=
  ruralCollectiveAsset && separateOwnershipOperation && paidUse
theorem rule_bf2ee9bb75b2_6 : appliesTo_bf2ee9bb75b2_6 true true true = true ∧ appliesTo_bf2ee9bb75b2_6 false true true = false := by decide
example : appliesTo_bf2ee9bb75b2_6 true true true = true := by decide
example : appliesTo_bf2ee9bb75b2_6 false true true = false := by decide
example : appliesTo_bf2ee9bb75b2_6 true false true = false := by decide
example : appliesTo_bf2ee9bb75b2_6 true true false = false := by decide

end LocalLaw.Supplement
