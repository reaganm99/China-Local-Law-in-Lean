import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十五条（节选）　市、县（区）人民政府应当采取下列措施，降低企业生产经营物流成本：（一）编制多式联运发展专项规划，统筹推进公路、铁路、水运、通用航空基础设施无缝衔接，完善多式联运体系与物流园区配套；（二）支持“互联网+货运”新业态发展，建立统一的物流信息平台，探索城市共同配送模式；（三）支持物流企业发展，鼓励使用节能运输车辆、标准化载具；（四）有序发展低空物流。
按项核对办理要求
-/
def check_d43d648e1cc1_15 : Rule :=
  ⟨"市、县（区）人民政府应当采取下列措施，降低企业生产经营物流成本：", .duty, ["编制多式联运发展专项规划，统筹推进公路、铁路、水运、通用航空基础设施无缝衔接，完善多式联运体系与物流园区配套", "支持“互联网+货运”新业态发展，建立统一的物流信息平台，探索城市共同配送模式", "支持物流企业发展，鼓励使用节能运输车辆、标准化载具", "有序发展低空物流"]⟩
theorem rule_d43d648e1cc1_15 (i : Nat) (e : Evidence) :
    review check_d43d648e1cc1_15 i e = positive check_d43d648e1cc1_15.mode ↔
    e.scope check_d43d648e1cc1_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d43d648e1cc1_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d43d648e1cc1_15 i e
example : tests check_d43d648e1cc1_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
