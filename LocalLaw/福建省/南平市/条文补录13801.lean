import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三条（节选）　科技特派员工作应当遵循人才下沉、科技下乡、服务“三农”、高位嫁接、重心下移的原则，突出服务公益性，实行党委统领、政府主导、部门协同、社会参与的工作机制，提高科技服务和创新创业成效。
适用语境与履行义务
-/
def check_1337f75b0e61_3 : Rule :=
  ⟨"科技特派员工作", "科技特派员工作", "", "遵循人才下沉、科技下乡、服务“三农”、高位嫁接、重心下移的原则，突出服务公益性，实行党委统领、政府主导、部门协同、社会参与的工作机制，提高科技服务和创新创业成效", .duty⟩
theorem rule_1337f75b0e61_3 (e : Evidence) :
    review check_1337f75b0e61_3 e = outcome check_1337f75b0e61_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1337f75b0e61_3.context = .yes ∧ e.party check_1337f75b0e61_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1337f75b0e61_3.action = .yes ∧ qualification check_1337f75b0e61_3 e = .yes :=
  review_iff check_1337f75b0e61_3 e
example : tests check_1337f75b0e61_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
