import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十八条（节选）　县（市、区）人民政府物业管理主管部门应当会同公安机关、城市管理主管部门对被投诉较多的物业服务人开展物业服务质量检查和满意度测评，对存在严重违法行为的物业服务人依法处理和实施联合惩戒。
明示主体的整句履行义务
-/
def check_9f4dbcbcf9e2_38 : Rule :=
  ⟨"县（市、区）人民政府物业管理主管部门", "县（市、区）人民政府物业管理主管部门", "", "会同公安机关、城市管理主管部门对被投诉较多的物业服务人开展物业服务质量检查和满意度测评，对存在严重违法行为的物业服务人依法处理和实施联合惩戒", .duty⟩
theorem rule_9f4dbcbcf9e2_38 (e : Evidence) :
    review check_9f4dbcbcf9e2_38 e = outcome check_9f4dbcbcf9e2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4dbcbcf9e2_38.context = .yes ∧ e.party check_9f4dbcbcf9e2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4dbcbcf9e2_38.action = .yes ∧ qualification check_9f4dbcbcf9e2_38 e = .yes :=
  review_iff check_9f4dbcbcf9e2_38 e
example : tests check_9f4dbcbcf9e2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
