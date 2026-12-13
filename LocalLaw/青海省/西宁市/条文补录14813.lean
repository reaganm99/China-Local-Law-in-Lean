import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第十五条（节选）　新开办服务项目需要配套建设环境保护设施的，必须与主体工程同时设计、同时施工、同时投产使用。
适用语境与履行义务
-/
def check_61f8618d7f65_15 : Rule :=
  ⟨"新开办服务项目需要配套建设环境保护设施的", "新开办服务项目需要配套建设环境保护设施的", "", "与主体工程同时设计、同时施工、同时投产使用", .duty⟩
theorem rule_61f8618d7f65_15 (e : Evidence) :
    review check_61f8618d7f65_15 e = outcome check_61f8618d7f65_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f8618d7f65_15.context = .yes ∧ e.party check_61f8618d7f65_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f8618d7f65_15.action = .yes ∧ qualification check_61f8618d7f65_15 e = .yes :=
  review_iff check_61f8618d7f65_15 e
example : tests check_61f8618d7f65_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
