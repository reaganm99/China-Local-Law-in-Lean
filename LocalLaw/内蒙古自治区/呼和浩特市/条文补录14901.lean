import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第二十条（节选）　电动自行车集中充电设施产权人、管理人应当做好充电设施设备的消防安全管理和维护工作。
明示主体的整句履行义务
-/
def check_fd4f3347fa18_20 : Rule :=
  ⟨"电动自行车集中充电设施产权人、管理人", "电动自行车集中充电设施产权人、管理人", "", "做好充电设施设备的消防安全管理和维护工作", .duty⟩
theorem rule_fd4f3347fa18_20 (e : Evidence) :
    review check_fd4f3347fa18_20 e = outcome check_fd4f3347fa18_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd4f3347fa18_20.context = .yes ∧ e.party check_fd4f3347fa18_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd4f3347fa18_20.action = .yes ∧ qualification check_fd4f3347fa18_20 e = .yes :=
  review_iff check_fd4f3347fa18_20 e
example : tests check_fd4f3347fa18_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第二十九条（节选）　行业主管部门应当对行业领域内有组织犯罪情况进行监测分析，对有组织犯罪易发的行业领域加强监督管理。
明示主体的整句履行义务
-/
def check_926fa9078f70_29 : Rule :=
  ⟨"行业主管部门", "行业主管部门", "", "对行业领域内有组织犯罪情况进行监测分析，对有组织犯罪易发的行业领域加强监督管理", .duty⟩
theorem rule_926fa9078f70_29 (e : Evidence) :
    review check_926fa9078f70_29 e = outcome check_926fa9078f70_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_926fa9078f70_29.context = .yes ∧ e.party check_926fa9078f70_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_926fa9078f70_29.action = .yes ∧ qualification check_926fa9078f70_29 e = .yes :=
  review_iff check_926fa9078f70_29 e
example : tests check_926fa9078f70_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第二十七条（节选）　市、旗县区人民政府应当设立院前医疗急救专项经费，并列入本级财政预算，予以保障。
明示主体的整句履行义务
-/
def check_46212efc5109_27 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "设立院前医疗急救专项经费，并列入本级财政预算，予以保障", .duty⟩
theorem rule_46212efc5109_27 (e : Evidence) :
    review check_46212efc5109_27 e = outcome check_46212efc5109_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_46212efc5109_27.context = .yes ∧ e.party check_46212efc5109_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46212efc5109_27.action = .yes ∧ qualification check_46212efc5109_27 e = .yes :=
  review_iff check_46212efc5109_27 e
example : tests check_46212efc5109_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
