import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第十七条（节选）　市、县（市、区）人民政府教育部门应当指导、监督农村学校建立健全校车安全管理制度，组织农村学校开展交通安全教育，并会同公安交管、交通运输等有关部门定期联合开展非法运营车辆专项整治。
明示主体的整句履行义务
-/
def check_909a72c6ec99_17 : Rule :=
  ⟨"市、县（市、区）人民政府教育部门", "市、县（市、区）人民政府教育部门", "", "指导、监督农村学校建立健全校车安全管理制度，组织农村学校开展交通安全教育，并会同公安交管、交通运输等有关部门定期联合开展非法运营车辆专项整治", .duty⟩
theorem rule_909a72c6ec99_17 (e : Evidence) :
    review check_909a72c6ec99_17 e = outcome check_909a72c6ec99_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_909a72c6ec99_17.context = .yes ∧ e.party check_909a72c6ec99_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_909a72c6ec99_17.action = .yes ∧ qualification check_909a72c6ec99_17 e = .yes :=
  review_iff check_909a72c6ec99_17 e
example : tests check_909a72c6ec99_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
