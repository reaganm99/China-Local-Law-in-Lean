import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十条（节选）　取得预告登记的权利人，就预告登记的事项享有对抗第三人的权利，并就房屋交付享有优先请求的权利。
预告登记权利及其事项范围
-/
-- 给定预告登记权利人，第一项对抗第三人须系同一事项。第二项只核对应房屋交付的优先请求。
def advanceNotice_9305dbd0e8f0_50 (registered : Bool) (entry matter : Nat) (thirdParty deliveryPriority : Bool) : Bool :=
  registered && ((entry == matter && thirdParty) || deliveryPriority)
theorem rule_9305dbd0e8f0_50 : advanceNotice_9305dbd0e8f0_50 true 3 3 true false = true ∧ advanceNotice_9305dbd0e8f0_50 true 3 4 true false = false := by decide
example : advanceNotice_9305dbd0e8f0_50 true 3 3 true false = true := by decide
example : advanceNotice_9305dbd0e8f0_50 true 3 3 false true = true := by decide
example : advanceNotice_9305dbd0e8f0_50 true 3 4 true false = false := by decide
example : advanceNotice_9305dbd0e8f0_50 false 3 3 false true = false := by decide

end LocalLaw.Supplement
