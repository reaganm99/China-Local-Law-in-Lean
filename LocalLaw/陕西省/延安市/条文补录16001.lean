import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第十九条（节选）　任何单位和个人不得买卖、加工、随意弃置病死犬只。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72b2bba249e7_19 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "买卖、加工、随意弃置病死犬只", .ban⟩
theorem rule_72b2bba249e7_19 (e : Evidence) :
    review check_72b2bba249e7_19 e = outcome check_72b2bba249e7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b2bba249e7_19.context = .yes ∧ e.party check_72b2bba249e7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b2bba249e7_19.action = .yes ∧ qualification check_72b2bba249e7_19 e = .yes :=
  review_iff check_72b2bba249e7_19 e
example : tests check_72b2bba249e7_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
