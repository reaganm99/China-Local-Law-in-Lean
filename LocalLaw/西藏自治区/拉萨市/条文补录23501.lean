import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第十九条（节选）　（三）不得扰乱社会秩序、生产秩序、工作秩序和教学科研秩序；
同一事项的主体范围与禁止行为
-/
def check_4ea976024e74_19 : Rule :=
  ⟨"（三）", "依原条核实的行为主体或事项", "", "扰乱社会秩序、生产秩序、工作秩序和教学科研秩序", .ban⟩
theorem rule_4ea976024e74_19 (e : Evidence) :
    review check_4ea976024e74_19 e = outcome check_4ea976024e74_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea976024e74_19.context = .yes ∧ e.party check_4ea976024e74_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea976024e74_19.action = .yes ∧ qualification check_4ea976024e74_19 e = .yes :=
  review_iff check_4ea976024e74_19 e
example : tests check_4ea976024e74_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二十四条（节选）　老城区内应当按照国家现行消防技术标准建设完善消防给水、消防通道、消防通信等公共消防设施。
同一事项的主体范围与履行义务
-/
def check_f03be32c6508_24 : Rule :=
  ⟨"老城区内", "依原条核实的行为主体或事项", "", "按照国家现行消防技术标准建设完善消防给水、消防通道、消防通信等公共消防设施", .duty⟩
theorem rule_f03be32c6508_24 (e : Evidence) :
    review check_f03be32c6508_24 e = outcome check_f03be32c6508_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f03be32c6508_24.context = .yes ∧ e.party check_f03be32c6508_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f03be32c6508_24.action = .yes ∧ qualification check_f03be32c6508_24 e = .yes :=
  review_iff check_f03be32c6508_24 e
example : tests check_f03be32c6508_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
