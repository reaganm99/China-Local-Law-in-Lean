import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第三十五条（节选）　市、县（区）人民政府应当在政策体系、设施布局、人才培养、合作机制等方面全面推进医养康养融合发展，逐步形成覆盖城乡、规模适宜、功能合理、综合连续的医养结合服务网络，为老年人提供多样化、多层次的医疗和康复服务。
明示主体的整句履行义务
-/
def check_2a31c16b0e0b_35 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "在政策体系、设施布局、人才培养、合作机制等方面全面推进医养康养融合发展，逐步形成覆盖城乡、规模适宜、功能合理、综合连续的医养结合服务网络，为老年人提供多样化、多层次的医疗和康复服务", .duty⟩
theorem rule_2a31c16b0e0b_35 (e : Evidence) :
    review check_2a31c16b0e0b_35 e = outcome check_2a31c16b0e0b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a31c16b0e0b_35.context = .yes ∧ e.party check_2a31c16b0e0b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a31c16b0e0b_35.action = .yes ∧ qualification check_2a31c16b0e0b_35 e = .yes :=
  review_iff check_2a31c16b0e0b_35 e
example : tests check_2a31c16b0e0b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第三十七条（节选）　市、县（区）人民政府卫生健康、行政审批和医疗保障部门应当支持在养老机构依法设立老年医院、康复医疗中心、护理中心等医疗机构，或者在其内部依法设置卫生室、医务室、护理站等医疗卫生服务场所，为入住老年人提供医疗卫生服务。
明示主体的整句履行义务
-/
def check_2a31c16b0e0b_37 : Rule :=
  ⟨"市、县（区）人民政府卫生健康、行政审批和医疗保障部门", "市、县（区）人民政府卫生健康、行政审批和医疗保障部门", "", "支持在养老机构依法设立老年医院、康复医疗中心、护理中心等医疗机构，或者在其内部依法设置卫生室、医务室、护理站等医疗卫生服务场所，为入住老年人提供医疗卫生服务", .duty⟩
theorem rule_2a31c16b0e0b_37 (e : Evidence) :
    review check_2a31c16b0e0b_37 e = outcome check_2a31c16b0e0b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a31c16b0e0b_37.context = .yes ∧ e.party check_2a31c16b0e0b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a31c16b0e0b_37.action = .yes ∧ qualification check_2a31c16b0e0b_37 e = .yes :=
  review_iff check_2a31c16b0e0b_37 e
example : tests check_2a31c16b0e0b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十四条（节选）　市、县（区）人民政府应当按照漳河流域生态修复与保护的实际，组织生态环境、水行政、农业农村、规划和自然资源（林草）、交通运输、公安、城市管理等相关部门联合执法，对影响和破坏流域生态修复与保护的违法行为，有关部门在各自职责范围内依法进行处理。
明示主体的整句履行义务
-/
def check_c4f8107887d8_44 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "按照漳河流域生态修复与保护的实际，组织生态环境、水行政、农业农村、规划和自然资源（林草）、交通运输、公安、城市管理等相关部门联合执法，对影响和破坏流域生态修复与保护的违法行为，有关部门在各自职责范围内依法进行处理", .duty⟩
theorem rule_c4f8107887d8_44 (e : Evidence) :
    review check_c4f8107887d8_44 e = outcome check_c4f8107887d8_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4f8107887d8_44.context = .yes ∧ e.party check_c4f8107887d8_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4f8107887d8_44.action = .yes ∧ qualification check_c4f8107887d8_44 e = .yes :=
  review_iff check_c4f8107887d8_44 e
example : tests check_c4f8107887d8_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
