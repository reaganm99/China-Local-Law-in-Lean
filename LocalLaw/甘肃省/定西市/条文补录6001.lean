import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第五十条（节选）　物业共用部位、共用设施设备的大修、中修和更新、改造费用，应当通过专项维修资金予以列支，不得计入物业服务支出或者物业服务成本。
同案履行及禁止核对
-/
def check_a5538cdc7801_50 : Rule :=
  ⟨"物业共用部位、共用设施设备的大修、中修和更新、改造费用，应当", "通过专项维修资金予以列支", "不得", "计入物业服务支出或者物业服务成本", .mustNot⟩
theorem rule_a5538cdc7801_50 (e : Evidence) :
    review check_a5538cdc7801_50 e = .met ↔ complete check_a5538cdc7801_50 e :=
  met_iff check_a5538cdc7801_50 e
example : tests check_a5538cdc7801_50 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
