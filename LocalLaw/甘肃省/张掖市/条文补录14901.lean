import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十五条（节选）　市、县区住房和城乡建设、交通运输部门应当同步规划、设计、建设、验收、移交和使用城市道路及交通安全管理设施、公共交通设施和道路附属设施，并会同公安机关交通管理部门在城市主次干道增加指路标牌数量，增设路线图和电子显示屏等设施，清晰标注本市重要景区、建筑物、停车场、车站、机场、高速公路出入口等信息。
明示主体的整句履行义务
-/
def check_36941edfa4e5_15 : Rule :=
  ⟨"市、县区住房和城乡建设、交通运输部门", "市、县区住房和城乡建设、交通运输部门", "", "同步规划、设计、建设、验收、移交和使用城市道路及交通安全管理设施、公共交通设施和道路附属设施，并会同公安机关交通管理部门在城市主次干道增加指路标牌数量，增设路线图和电子显示屏等设施，清晰标注本市重要景区、建筑物、停车场、车站、机场、高速公路出入口等信息", .duty⟩
theorem rule_36941edfa4e5_15 (e : Evidence) :
    review check_36941edfa4e5_15 e = outcome check_36941edfa4e5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_36941edfa4e5_15.context = .yes ∧ e.party check_36941edfa4e5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36941edfa4e5_15.action = .yes ∧ qualification check_36941edfa4e5_15 e = .yes :=
  review_iff check_36941edfa4e5_15 e
example : tests check_36941edfa4e5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十七条（节选）　市、县区公安机关交通管理部门可以在机动车、非机动车以及行人混合通行且存在交通安全隐患的城市道路，设置隔离设施，保障各行其道，有序通行。
明示主体的整句选择办理
-/
def check_36941edfa4e5_17 : Rule :=
  ⟨"市、县区公安机关交通管理部门", "市、县区公安机关交通管理部门", "", "在机动车、非机动车以及行人混合通行且存在交通安全隐患的城市道路，设置隔离设施，保障各行其道，有序通行", .choice⟩
theorem rule_36941edfa4e5_17 (e : Evidence) :
    review check_36941edfa4e5_17 e = outcome check_36941edfa4e5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_36941edfa4e5_17.context = .yes ∧ e.party check_36941edfa4e5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36941edfa4e5_17.action = .yes ∧ qualification check_36941edfa4e5_17 e = .yes :=
  review_iff check_36941edfa4e5_17 e
example : tests check_36941edfa4e5_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第四十七条（节选）　公安机关、城市管理综合执法等部门应当依法履行职责，严格、规范、公正、文明执法，自觉接受社会和人民群众的监督。
明示主体的整句履行义务
-/
def check_36941edfa4e5_47 : Rule :=
  ⟨"公安机关、城市管理综合执法等部门", "公安机关、城市管理综合执法等部门", "", "依法履行职责，严格、规范、公正、文明执法，自觉接受社会和人民群众的监督", .duty⟩
theorem rule_36941edfa4e5_47 (e : Evidence) :
    review check_36941edfa4e5_47 e = outcome check_36941edfa4e5_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_36941edfa4e5_47.context = .yes ∧ e.party check_36941edfa4e5_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36941edfa4e5_47.action = .yes ∧ qualification check_36941edfa4e5_47 e = .yes :=
  review_iff check_36941edfa4e5_47 e
example : tests check_36941edfa4e5_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
