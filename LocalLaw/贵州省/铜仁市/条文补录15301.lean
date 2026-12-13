import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第二十二条（节选）　在农村饮用水供水设施的地面和地下，任何单位和个人不得擅自从事挖坑、挖沟、取土、打桩等影响其正常运行的活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d65ba0f938fb_22 : Rule :=
  ⟨"在农村饮用水供水设施的地面和地下", "任何单位和个人", "擅自", "从事挖坑、挖沟、取土、打桩等影响其正常运行的活动", .ban⟩
theorem rule_d65ba0f938fb_22 (e : Evidence) :
    review check_d65ba0f938fb_22 e = outcome check_d65ba0f938fb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d65ba0f938fb_22.context = .yes ∧ e.party check_d65ba0f938fb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d65ba0f938fb_22.action = .yes ∧ qualification check_d65ba0f938fb_22 e = .yes :=
  review_iff check_d65ba0f938fb_22 e
example : tests check_d65ba0f938fb_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
