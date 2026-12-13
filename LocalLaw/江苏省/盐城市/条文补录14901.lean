import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十一条（节选）　市、县（市、区）人民政府及其卫生健康、民政、医疗保障、体育、教育等部门应当在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，保障老年人基本健康养老服务需求。
明示主体的整句履行义务
-/
def check_b2f8fe3a0bd9_41 : Rule :=
  ⟨"市、县（市、区）人民政府及其卫生健康、民政、医疗保障、体育、教育等部门", "市、县（市、区）人民政府及其卫生健康、民政、医疗保障、体育、教育等部门", "", "在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，保障老年人基本健康养老服务需求", .duty⟩
theorem rule_b2f8fe3a0bd9_41 (e : Evidence) :
    review check_b2f8fe3a0bd9_41 e = outcome check_b2f8fe3a0bd9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2f8fe3a0bd9_41.context = .yes ∧ e.party check_b2f8fe3a0bd9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2f8fe3a0bd9_41.action = .yes ∧ qualification check_b2f8fe3a0bd9_41 e = .yes :=
  review_iff check_b2f8fe3a0bd9_41 e
example : tests check_b2f8fe3a0bd9_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十二条（节选）　卫生健康、民政部门应当支持医疗机构和养老服务机构通过签约等形式开展合作，开设绿色通道，为老年人提供医疗巡诊、保健咨询、预约就诊、急诊急救等服务。
明示主体的整句履行义务
-/
def check_b2f8fe3a0bd9_42 : Rule :=
  ⟨"卫生健康、民政部门", "卫生健康、民政部门", "", "支持医疗机构和养老服务机构通过签约等形式开展合作，开设绿色通道，为老年人提供医疗巡诊、保健咨询、预约就诊、急诊急救等服务", .duty⟩
theorem rule_b2f8fe3a0bd9_42 (e : Evidence) :
    review check_b2f8fe3a0bd9_42 e = outcome check_b2f8fe3a0bd9_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2f8fe3a0bd9_42.context = .yes ∧ e.party check_b2f8fe3a0bd9_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2f8fe3a0bd9_42.action = .yes ∧ qualification check_b2f8fe3a0bd9_42 e = .yes :=
  review_iff check_b2f8fe3a0bd9_42 e
example : tests check_b2f8fe3a0bd9_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
