import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十五条（节选）　除医疗、药品、医疗器械广告外，食品、保健用品、消毒产品、化妆品、美容美体服务等其他任何广告不得涉及疾病治疗功能，并不得使用医疗用语或者易使推销的商品与药品、医疗器械相混淆的用语。
非豁免广告禁用内容
-/
-- 判断本条的内容禁令是否命中，排除三类广告。
def appliesTo_48cf6f57df5d_15 (medicalAd drugAd deviceAd claimsTreatment medicalTerms confusingTerms : Bool) : Bool :=
  !medicalAd && !drugAd && !deviceAd && (claimsTreatment || medicalTerms || confusingTerms)
theorem rule_48cf6f57df5d_15 : appliesTo_48cf6f57df5d_15 false false false false false true = true ∧ appliesTo_48cf6f57df5d_15 true false false false false true = false := by decide
example : appliesTo_48cf6f57df5d_15 false false false false false true = true := by decide
example : appliesTo_48cf6f57df5d_15 false false false false true false = true := by decide
example : appliesTo_48cf6f57df5d_15 false false false true false false = true := by decide
example : appliesTo_48cf6f57df5d_15 true false false false false true = false := by decide
example : appliesTo_48cf6f57df5d_15 false true false false false true = false := by decide
example : appliesTo_48cf6f57df5d_15 false false true false false true = false := by decide
example : appliesTo_48cf6f57df5d_15 false false false false false false = false := by decide

end LocalLaw.Supplement
