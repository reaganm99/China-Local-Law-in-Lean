import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十四条（节选）　自治州、县（市）人民政府应当建立健全燃气应急储备机制，完善燃气供应保障应急体系，组织编制燃气应急预案，采取综合措施提高燃气供应保障能力。
明示主体的整句履行义务
-/
def check_c0fb7ef6d5ce_14 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立健全燃气应急储备机制，完善燃气供应保障应急体系，组织编制燃气应急预案，采取综合措施提高燃气供应保障能力", .duty⟩
theorem rule_c0fb7ef6d5ce_14 (e : Evidence) :
    review check_c0fb7ef6d5ce_14 e = outcome check_c0fb7ef6d5ce_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_14.context = .yes ∧ e.party check_c0fb7ef6d5ce_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_14.action = .yes ∧ qualification check_c0fb7ef6d5ce_14 e = .yes :=
  review_iff check_c0fb7ef6d5ce_14 e
example : tests check_c0fb7ef6d5ce_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十六条（节选）　燃气管理部门应当会同有关部门制定燃气安全事故应急预案，建立应急工作机制，明确相关单位职责、应急行动方案等内容，并建立燃气事故统计分析制度，定期通报事故处理结果。
明示主体的整句履行义务
-/
def check_c0fb7ef6d5ce_36 : Rule :=
  ⟨"燃气管理部门", "燃气管理部门", "", "会同有关部门制定燃气安全事故应急预案，建立应急工作机制，明确相关单位职责、应急行动方案等内容，并建立燃气事故统计分析制度，定期通报事故处理结果", .duty⟩
theorem rule_c0fb7ef6d5ce_36 (e : Evidence) :
    review check_c0fb7ef6d5ce_36 e = outcome check_c0fb7ef6d5ce_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_36.context = .yes ∧ e.party check_c0fb7ef6d5ce_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_36.action = .yes ∧ qualification check_c0fb7ef6d5ce_36 e = .yes :=
  review_iff check_c0fb7ef6d5ce_36 e
example : tests check_c0fb7ef6d5ce_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十八条（节选）　燃气管理部门、公安机关和消防救援机构应当建立燃气安全预警联动机制，接到事故隐患报告后，立即处理。
明示主体的整句履行义务
-/
def check_c0fb7ef6d5ce_38 : Rule :=
  ⟨"燃气管理部门、公安机关和消防救援机构", "燃气管理部门、公安机关和消防救援机构", "", "建立燃气安全预警联动机制，接到事故隐患报告后，立即处理", .duty⟩
theorem rule_c0fb7ef6d5ce_38 (e : Evidence) :
    review check_c0fb7ef6d5ce_38 e = outcome check_c0fb7ef6d5ce_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_38.context = .yes ∧ e.party check_c0fb7ef6d5ce_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_38.action = .yes ∧ qualification check_c0fb7ef6d5ce_38 e = .yes :=
  review_iff check_c0fb7ef6d5ce_38 e
example : tests check_c0fb7ef6d5ce_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
