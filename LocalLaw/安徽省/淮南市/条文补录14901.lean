import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第十七条（节选）　电梯使用单位、维护保养单位应当根据实际需要，对公众聚集场所和人员密集场所的电梯、使用十五年以上的电梯、多次发生故障或者困人事故的电梯，增加维护保养频次和保养项目，确保使用安全。
明示主体的整句履行义务
-/
def check_36bb9d6bc32e_17 : Rule :=
  ⟨"电梯使用单位、维护保养单位", "电梯使用单位、维护保养单位", "", "根据实际需要，对公众聚集场所和人员密集场所的电梯、使用十五年以上的电梯、多次发生故障或者困人事故的电梯，增加维护保养频次和保养项目，确保使用安全", .duty⟩
theorem rule_36bb9d6bc32e_17 (e : Evidence) :
    review check_36bb9d6bc32e_17 e = outcome check_36bb9d6bc32e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_36bb9d6bc32e_17.context = .yes ∧ e.party check_36bb9d6bc32e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36bb9d6bc32e_17.action = .yes ∧ qualification check_36bb9d6bc32e_17 e = .yes :=
  review_iff check_36bb9d6bc32e_17 e
example : tests check_36bb9d6bc32e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
