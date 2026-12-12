import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第八条（节选）　新强制性国家标准实施后销售的电动自行车因未获得强制性产品认证而不能登记上牌的，销售者应当履行退货或者换货义务，并依法承担其他相应责任。
同案两步履行核对
-/
def check_7637e0731276_8 : Rule :=
  ⟨"新强制性国家标准实施后销售的电动自行车因未获得强制性产品认证而不能登记上牌的，销售者应当", "履行退货或者换货义务", "并", "依法承担其他相应责任", .must⟩
theorem rule_7637e0731276_8 (e : Evidence) :
    review check_7637e0731276_8 e = .met ↔ complete check_7637e0731276_8 e :=
  met_iff check_7637e0731276_8 e
example : tests check_7637e0731276_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
