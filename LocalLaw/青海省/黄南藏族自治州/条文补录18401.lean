import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十六条（节选）　州、县（市）人民政府应急管理主管部门、消防救援机构应当加强传统村落消防安全工作，
首项明确行为的履行义务
-/
def check_7bc50d582a7c_26 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府应急管理主管部门、消防救援机构", "", "加强传统村落消防安全工作", .duty⟩
theorem rule_7bc50d582a7c_26 (e : Evidence) :
    review check_7bc50d582a7c_26 e = outcome check_7bc50d582a7c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc50d582a7c_26.context = .yes ∧ e.party check_7bc50d582a7c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc50d582a7c_26.action = .yes ∧ qualification check_7bc50d582a7c_26 e = .yes :=
  review_iff check_7bc50d582a7c_26 e
example : tests check_7bc50d582a7c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十七条（节选）　教育、公安、城市管理、市场监管、卫生健康、文体旅游广电、应急管理等部门应当依法开展学校周边安全综合治理，
首项明确行为的履行义务
-/
def check_f6c8d4063a37_17 : Rule :=
  ⟨"本条适用范围与共同条件", "教育、公安、城市管理、市场监管、卫生健康、文体旅游广电、应急管理等部门", "依法", "开展学校周边安全综合治理", .duty⟩
theorem rule_f6c8d4063a37_17 (e : Evidence) :
    review check_f6c8d4063a37_17 e = outcome check_f6c8d4063a37_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_17.context = .yes ∧ e.party check_f6c8d4063a37_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_17.action = .yes ∧ qualification check_f6c8d4063a37_17 e = .yes :=
  review_iff check_f6c8d4063a37_17 e
example : tests check_f6c8d4063a37_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十五条（节选）　单位和个人应当遵守消防安全相关法律、法规，
首项明确行为的履行义务
-/
def check_f6c8d4063a37_25 : Rule :=
  ⟨"本条适用范围与共同条件", "单位和个人", "", "遵守消防安全相关法律、法规", .duty⟩
theorem rule_f6c8d4063a37_25 (e : Evidence) :
    review check_f6c8d4063a37_25 e = outcome check_f6c8d4063a37_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_25.context = .yes ∧ e.party check_f6c8d4063a37_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_25.action = .yes ∧ qualification check_f6c8d4063a37_25 e = .yes :=
  review_iff check_f6c8d4063a37_25 e
example : tests check_f6c8d4063a37_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十七条（节选）　自治州、县（市）人民政府应当加强基层治理，
首项明确行为的履行义务
-/
def check_f6c8d4063a37_37 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州、县（市）人民政府", "", "加强基层治理", .duty⟩
theorem rule_f6c8d4063a37_37 (e : Evidence) :
    review check_f6c8d4063a37_37 e = outcome check_f6c8d4063a37_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_37.context = .yes ∧ e.party check_f6c8d4063a37_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_37.action = .yes ∧ qualification check_f6c8d4063a37_37 e = .yes :=
  review_iff check_f6c8d4063a37_37 e
example : tests check_f6c8d4063a37_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
