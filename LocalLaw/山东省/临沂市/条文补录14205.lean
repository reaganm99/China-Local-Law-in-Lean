import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第四十条（节选）　市、县（区）热线工作机构应当对诉求受理与办理数据进行统计汇总，运用大数据、云计算、人工智能等技术手段，对社情民意和事关经济社会发展的信息等进行动态监测和综合分析，形成工作简报、专报和个性化数据展现等，为政务服务和社会治理提供决策参考。
适用语境与履行义务
-/
def check_40881c0ebe39_40 : Rule :=
  ⟨"市、县（区）热线工作机构", "市、县（区）热线工作机构", "", "对诉求受理与办理数据进行统计汇总，运用大数据、云计算、人工智能等技术手段，对社情民意和事关经济社会发展的信息等进行动态监测和综合分析，形成工作简报、专报和个性化数据展现等，为政务服务和社会治理提供决策参考", .duty⟩
theorem rule_40881c0ebe39_40 (e : Evidence) :
    review check_40881c0ebe39_40 e = outcome check_40881c0ebe39_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_40881c0ebe39_40.context = .yes ∧ e.party check_40881c0ebe39_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40881c0ebe39_40.action = .yes ∧ qualification check_40881c0ebe39_40 e = .yes :=
  review_iff check_40881c0ebe39_40 e
example : tests check_40881c0ebe39_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
