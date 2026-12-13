import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第十六条（节选）　林业、农业农村和卫生健康主管部门应当根据各自职责，会同湿地保护管理机构加强对外来物种的管理，采取措施预防和遏制外来有害物种的危害。
明示主体的整句履行义务
-/
def check_721238442bfd_16 : Rule :=
  ⟨"林业、农业农村和卫生健康主管部门", "林业、农业农村和卫生健康主管部门", "", "根据各自职责，会同湿地保护管理机构加强对外来物种的管理，采取措施预防和遏制外来有害物种的危害", .duty⟩
theorem rule_721238442bfd_16 (e : Evidence) :
    review check_721238442bfd_16 e = outcome check_721238442bfd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_721238442bfd_16.context = .yes ∧ e.party check_721238442bfd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_721238442bfd_16.action = .yes ∧ qualification check_721238442bfd_16 e = .yes :=
  review_iff check_721238442bfd_16 e
example : tests check_721238442bfd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
