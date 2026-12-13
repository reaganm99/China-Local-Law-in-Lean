import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十五条（节选）　市、县（市）、区人民政府及有关部门应当采取奖励补助等措施，
首项明确行为的履行义务
-/
def check_06d138934ef5_15 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）、区人民政府及有关部门", "", "采取奖励补助等措施", .duty⟩
theorem rule_06d138934ef5_15 (e : Evidence) :
    review check_06d138934ef5_15 e = outcome check_06d138934ef5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d138934ef5_15.context = .yes ∧ e.party check_06d138934ef5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d138934ef5_15.action = .yes ∧ qualification check_06d138934ef5_15 e = .yes :=
  review_iff check_06d138934ef5_15 e
example : tests check_06d138934ef5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十二条（节选）　汝瓷研究、设计、生产单位，应当加强对职工进行汝瓷传统工艺和烧制技艺的培训，
首项明确行为的履行义务
-/
def check_501c16c9925d_22 : Rule :=
  ⟨"汝瓷研究、设计、生产单位，", "本分句依上下文确定的适用主体", "", "加强对职工进行汝瓷传统工艺和烧制技艺的培训", .duty⟩
theorem rule_501c16c9925d_22 (e : Evidence) :
    review check_501c16c9925d_22 e = outcome check_501c16c9925d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_501c16c9925d_22.context = .yes ∧ e.party check_501c16c9925d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501c16c9925d_22.action = .yes ∧ qualification check_501c16c9925d_22 e = .yes :=
  review_iff check_501c16c9925d_22 e
example : tests check_501c16c9925d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
