import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十六条（节选）　与传统建筑毗邻的建（构）筑物的所有权人、使用权人应当对传统建筑的维护和修缮予以配合，并提供必要的便利。
适用语境与履行义务
-/
def check_1cb0576e86c9_16 : Rule :=
  ⟨"与传统建筑毗邻的建（构）筑物的所有权人、使用权人", "与传统建筑毗邻的建（构）筑物的所有权人、使用权人", "", "对传统建筑的维护和修缮予以配合，并提供必要的便利", .duty⟩
theorem rule_1cb0576e86c9_16 (e : Evidence) :
    review check_1cb0576e86c9_16 e = outcome check_1cb0576e86c9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cb0576e86c9_16.context = .yes ∧ e.party check_1cb0576e86c9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cb0576e86c9_16.action = .yes ∧ qualification check_1cb0576e86c9_16 e = .yes :=
  review_iff check_1cb0576e86c9_16 e
example : tests check_1cb0576e86c9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第四十五条（节选）　市、卫河流域县级防汛指挥机构应当在汛期前对卫河流域防御洪水预案落实情况及各类防汛设施进行检查。
适用语境与履行义务
-/
def check_83843349cb10_45 : Rule :=
  ⟨"市、卫河流域县级防汛指挥机构", "市、卫河流域县级防汛指挥机构", "", "在汛期前对卫河流域防御洪水预案落实情况及各类防汛设施进行检查", .duty⟩
theorem rule_83843349cb10_45 (e : Evidence) :
    review check_83843349cb10_45 e = outcome check_83843349cb10_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_83843349cb10_45.context = .yes ∧ e.party check_83843349cb10_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83843349cb10_45.action = .yes ∧ qualification check_83843349cb10_45 e = .yes :=
  review_iff check_83843349cb10_45 e
example : tests check_83843349cb10_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十七条（节选）　街道、广场、公园等公共场所管理者应当规定娱乐、健身等活动的区域、时段、音量，采取设置噪声自动监测和显示设施等措施加强管理。
适用语境与履行义务
-/
def check_7455332e5ef5_17 : Rule :=
  ⟨"街道、广场、公园等公共场所管理者", "街道、广场、公园等公共场所管理者", "", "规定娱乐、健身等活动的区域、时段、音量，采取设置噪声自动监测和显示设施等措施加强管理", .duty⟩
theorem rule_7455332e5ef5_17 (e : Evidence) :
    review check_7455332e5ef5_17 e = outcome check_7455332e5ef5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7455332e5ef5_17.context = .yes ∧ e.party check_7455332e5ef5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7455332e5ef5_17.action = .yes ∧ qualification check_7455332e5ef5_17 e = .yes :=
  review_iff check_7455332e5ef5_17 e
example : tests check_7455332e5ef5_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第六条（节选）　市、县（市）、区、乡镇、街道应当明确网格化服务管理机构，负责网格化服务管理工作的组织协调、指挥调度、联动处置、跟踪反馈、监督检查、宣传引导等工作。
适用语境与履行义务
-/
def check_b000c7a555cc_6 : Rule :=
  ⟨"市、县（市）、区、乡镇、街道", "市、县（市）、区、乡镇、街道", "", "明确网格化服务管理机构，负责网格化服务管理工作的组织协调、指挥调度、联动处置、跟踪反馈、监督检查、宣传引导等工作", .duty⟩
theorem rule_b000c7a555cc_6 (e : Evidence) :
    review check_b000c7a555cc_6 e = outcome check_b000c7a555cc_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b000c7a555cc_6.context = .yes ∧ e.party check_b000c7a555cc_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b000c7a555cc_6.action = .yes ∧ qualification check_b000c7a555cc_6 e = .yes :=
  review_iff check_b000c7a555cc_6 e
example : tests check_b000c7a555cc_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
