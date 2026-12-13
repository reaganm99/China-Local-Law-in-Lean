import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第六条（节选）　市、县（市、区）人民政府应当设立民族民间医药保护和促进专项资金，
首项明确行为的履行义务
-/
def check_64dc73caf45f_6 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "设立民族民间医药保护和促进专项资金", .duty⟩
theorem rule_64dc73caf45f_6 (e : Evidence) :
    review check_64dc73caf45f_6 e = outcome check_64dc73caf45f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_64dc73caf45f_6.context = .yes ∧ e.party check_64dc73caf45f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64dc73caf45f_6.action = .yes ∧ qualification check_64dc73caf45f_6 e = .yes :=
  review_iff check_64dc73caf45f_6 e
example : tests check_64dc73caf45f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第九条（节选）　市、县（市、区）人民政府中医药主管部门应当建立和完善民族民间医药师承教育制度，
首项明确行为的履行义务
-/
def check_64dc73caf45f_9 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府中医药主管部门", "", "建立和完善民族民间医药师承教育制度", .duty⟩
theorem rule_64dc73caf45f_9 (e : Evidence) :
    review check_64dc73caf45f_9 e = outcome check_64dc73caf45f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_64dc73caf45f_9.context = .yes ∧ e.party check_64dc73caf45f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64dc73caf45f_9.action = .yes ∧ qualification check_64dc73caf45f_9 e = .yes :=
  review_iff check_64dc73caf45f_9 e
example : tests check_64dc73caf45f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
