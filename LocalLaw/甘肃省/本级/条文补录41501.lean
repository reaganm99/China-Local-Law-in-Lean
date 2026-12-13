import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十四条（节选）　除医疗、药品、医疗器械广告外，禁止其他任何广告涉及疾病治疗功能，并不得使用医疗用语或者易使推销的商品与药品、医疗器械相混淆的用语。
广告内容限制的非例外分支
-/
-- 限治疗功能及医疗或混淆用语禁令，不推论三类例外广告一律合法。
def appliesTo_78669e779933_14 (medicalAd drugAd deviceAd treatmentClaim medicalTerms confusingLanguage : Bool) : Bool :=
  !medicalAd && !drugAd && !deviceAd && (treatmentClaim || medicalTerms || confusingLanguage)
theorem rule_78669e779933_14 : appliesTo_78669e779933_14 false false false false false true = true ∧ appliesTo_78669e779933_14 true false false false false true = false := by decide
example : appliesTo_78669e779933_14 false false false false false true = true := by decide
example : appliesTo_78669e779933_14 false false false false true false = true := by decide
example : appliesTo_78669e779933_14 false false false true false false = true := by decide
example : appliesTo_78669e779933_14 true false false false false true = false := by decide
example : appliesTo_78669e779933_14 false true false false false true = false := by decide
example : appliesTo_78669e779933_14 false false true false false true = false := by decide
example : appliesTo_78669e779933_14 false false false false false false = false := by decide

end LocalLaw.Supplement
