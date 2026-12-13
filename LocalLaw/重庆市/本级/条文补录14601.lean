import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十五条（节选）　信访部门应当推进信访工作法治化，建立健全信访工作责任体系，依法分类处理信访诉求，建立健全访调对接机制，跟踪、督促和协调信访事项的办理，及时有效化解信访问题，推动解决群众合法合理诉求。
适用语境与履行义务
-/
def check_0efdf1de99bd_25 : Rule :=
  ⟨"信访部门", "信访部门", "", "推进信访工作法治化，建立健全信访工作责任体系，依法分类处理信访诉求，建立健全访调对接机制，跟踪、督促和协调信访事项的办理，及时有效化解信访问题，推动解决群众合法合理诉求", .duty⟩
theorem rule_0efdf1de99bd_25 (e : Evidence) :
    review check_0efdf1de99bd_25 e = outcome check_0efdf1de99bd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efdf1de99bd_25.context = .yes ∧ e.party check_0efdf1de99bd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efdf1de99bd_25.action = .yes ∧ qualification check_0efdf1de99bd_25 e = .yes :=
  review_iff check_0efdf1de99bd_25 e
example : tests check_0efdf1de99bd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十七条（节选）　承担有组织犯罪预防和治理职责的部门应当开展反有组织犯罪宣传教育，增强公民反有组织犯罪意识和能力。
适用语境与履行义务
-/
def check_0efdf1de99bd_27 : Rule :=
  ⟨"承担有组织犯罪预防和治理职责的部门", "承担有组织犯罪预防和治理职责的部门", "", "开展反有组织犯罪宣传教育，增强公民反有组织犯罪意识和能力", .duty⟩
theorem rule_0efdf1de99bd_27 (e : Evidence) :
    review check_0efdf1de99bd_27 e = outcome check_0efdf1de99bd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efdf1de99bd_27.context = .yes ∧ e.party check_0efdf1de99bd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efdf1de99bd_27.action = .yes ∧ qualification check_0efdf1de99bd_27 e = .yes :=
  review_iff check_0efdf1de99bd_27 e
example : tests check_0efdf1de99bd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第二十三条（节选）　港航管理机构应当在接到报告后二十四小时内作出是否同意作业的决定，通知报告人，并通报海事管理机构。
适用语境与履行义务
-/
def check_cc0e1a55e400_23 : Rule :=
  ⟨"港航管理机构", "港航管理机构", "", "在接到报告后二十四小时内作出是否同意作业的决定，通知报告人，并通报海事管理机构", .duty⟩
theorem rule_cc0e1a55e400_23 (e : Evidence) :
    review check_cc0e1a55e400_23 e = outcome check_cc0e1a55e400_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc0e1a55e400_23.context = .yes ∧ e.party check_cc0e1a55e400_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc0e1a55e400_23.action = .yes ∧ qualification check_cc0e1a55e400_23 e = .yes :=
  review_iff check_cc0e1a55e400_23 e
example : tests check_cc0e1a55e400_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
