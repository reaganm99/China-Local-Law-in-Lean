import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十二条（节选）　老城区改造应当同步建设公共消防设施，并满足灭火救援工作的需要。
同一事项的主体范围与履行义务
-/
def check_d236f17a97c9_22 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "老城区改造", "同步", "建设公共消防设施，并满足灭火救援工作的需要", .duty⟩
theorem rule_d236f17a97c9_22 (e : Evidence) :
    review check_d236f17a97c9_22 e = outcome check_d236f17a97c9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d236f17a97c9_22.context = .yes ∧ e.party check_d236f17a97c9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d236f17a97c9_22.action = .yes ∧ qualification check_d236f17a97c9_22 e = .yes :=
  review_iff check_d236f17a97c9_22 e
example : tests check_d236f17a97c9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第三十五条（节选）　市、县（市）区城乡建设行政主管部门应当会同有关部门，建立燃气监测预警系统和燃气安全监测预警联动机制。
同一事项的主体范围与履行义务
-/
def check_4025f028eb97_35 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "市、县（市）区城乡建设行政主管部门", "", "会同有关部门，建立燃气监测预警系统和燃气安全监测预警联动机制", .duty⟩
theorem rule_4025f028eb97_35 (e : Evidence) :
    review check_4025f028eb97_35 e = outcome check_4025f028eb97_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_4025f028eb97_35.context = .yes ∧ e.party check_4025f028eb97_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4025f028eb97_35.action = .yes ∧ qualification check_4025f028eb97_35 e = .yes :=
  review_iff check_4025f028eb97_35 e
example : tests check_4025f028eb97_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
