import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第四条（节选）　消防救援、公安、自然资源和规划、住房城乡建设、城市管理、应急管理、市场监督管理等有关部门应当按照职责分工共同做好居民住宅区消防安全工作。
明示主体的整句履行义务
-/
def check_3a3abd587f2f_4 : Rule :=
  ⟨"消防救援、公安、自然资源和规划、住房城乡建设、城市管理、应急管理、市场监督管理等有关部门", "消防救援、公安、自然资源和规划、住房城乡建设、城市管理、应急管理、市场监督管理等有关部门", "", "按照职责分工共同做好居民住宅区消防安全工作", .duty⟩
theorem rule_3a3abd587f2f_4 (e : Evidence) :
    review check_3a3abd587f2f_4 e = outcome check_3a3abd587f2f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a3abd587f2f_4.context = .yes ∧ e.party check_3a3abd587f2f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a3abd587f2f_4.action = .yes ∧ qualification check_3a3abd587f2f_4 e = .yes :=
  review_iff check_3a3abd587f2f_4 e
example : tests check_3a3abd587f2f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
