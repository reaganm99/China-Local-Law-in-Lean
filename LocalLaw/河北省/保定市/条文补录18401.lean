import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第二十一条（节选）　科学技术部门应当建立健全源头创新、技术创新、成果转化、企业培育等产学研用创新体系，
首项明确行为的履行义务
-/
def check_d4e44bd3c51c_21 : Rule :=
  ⟨"本条适用范围与共同条件", "科学技术部门", "", "建立健全源头创新、技术创新、成果转化、企业培育等产学研用创新体系", .duty⟩
theorem rule_d4e44bd3c51c_21 (e : Evidence) :
    review check_d4e44bd3c51c_21 e = outcome check_d4e44bd3c51c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4e44bd3c51c_21.context = .yes ∧ e.party check_d4e44bd3c51c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4e44bd3c51c_21.action = .yes ∧ qualification check_d4e44bd3c51c_21 e = .yes :=
  review_iff check_d4e44bd3c51c_21 e
example : tests check_d4e44bd3c51c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第五条（节选）　养犬管理工作相关部门应当公布投诉、举报方式，
首项明确行为的履行义务
-/
def check_6bfb76cfe082_5 : Rule :=
  ⟨"本条适用范围与共同条件", "养犬管理工作相关部门", "", "公布投诉、举报方式", .duty⟩
theorem rule_6bfb76cfe082_5 (e : Evidence) :
    review check_6bfb76cfe082_5 e = outcome check_6bfb76cfe082_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_5.context = .yes ∧ e.party check_6bfb76cfe082_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_5.action = .yes ∧ qualification check_6bfb76cfe082_5 e = .yes :=
  review_iff check_6bfb76cfe082_5 e
example : tests check_6bfb76cfe082_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
