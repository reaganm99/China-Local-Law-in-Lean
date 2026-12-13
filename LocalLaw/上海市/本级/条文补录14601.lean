import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第二十二条（节选）　市渔业行政主管部门应当加强与司法机关的工作衔接，依法及时打击危害中华鲟保护的违法犯罪行为。
适用语境与履行义务
-/
def check_33c7f98e845e_22 : Rule :=
  ⟨"市渔业行政主管部门", "市渔业行政主管部门", "", "加强与司法机关的工作衔接，依法及时打击危害中华鲟保护的违法犯罪行为", .duty⟩
theorem rule_33c7f98e845e_22 (e : Evidence) :
    review check_33c7f98e845e_22 e = outcome check_33c7f98e845e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_33c7f98e845e_22.context = .yes ∧ e.party check_33c7f98e845e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33c7f98e845e_22.action = .yes ∧ qualification check_33c7f98e845e_22 e = .yes :=
  review_iff check_33c7f98e845e_22 e
example : tests check_33c7f98e845e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十七条（节选）　学校应当为学生开展预防犯罪的同伴教育提供支持、创造条件。
适用语境与履行义务
-/
def check_861079669184_27 : Rule :=
  ⟨"学校", "学校", "", "为学生开展预防犯罪的同伴教育提供支持、创造条件", .duty⟩
theorem rule_861079669184_27 (e : Evidence) :
    review check_861079669184_27 e = outcome check_861079669184_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_861079669184_27.context = .yes ∧ e.party check_861079669184_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861079669184_27.action = .yes ∧ qualification check_861079669184_27 e = .yes :=
  review_iff check_861079669184_27 e
example : tests check_861079669184_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十条（节选）　人民检察院、人民法院应当确定专门机构或者指定专门人员，负责办理涉及未成年人的案件。
适用语境与履行义务
-/
def check_861079669184_50 : Rule :=
  ⟨"人民检察院、人民法院", "人民检察院、人民法院", "", "确定专门机构或者指定专门人员，负责办理涉及未成年人的案件", .duty⟩
theorem rule_861079669184_50 (e : Evidence) :
    review check_861079669184_50 e = outcome check_861079669184_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_861079669184_50.context = .yes ∧ e.party check_861079669184_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861079669184_50.action = .yes ∧ qualification check_861079669184_50 e = .yes :=
  review_iff check_861079669184_50 e
example : tests check_861079669184_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
