import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第十九条（节选）　市、区（市）人民政府可以结合种业发展实际，推进具有特色优势、产业集聚的现代种业产业园区建设，为园区内的单位开展种质资源研究、育种研发、繁育生产、科研成果展示交易等提供服务和保障。
明示主体的整句选择办理
-/
def check_1136f1144e33_19 : Rule :=
  ⟨"市、区（市）人民政府", "市、区（市）人民政府", "", "结合种业发展实际，推进具有特色优势、产业集聚的现代种业产业园区建设，为园区内的单位开展种质资源研究、育种研发、繁育生产、科研成果展示交易等提供服务和保障", .choice⟩
theorem rule_1136f1144e33_19 (e : Evidence) :
    review check_1136f1144e33_19 e = outcome check_1136f1144e33_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1136f1144e33_19.context = .yes ∧ e.party check_1136f1144e33_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1136f1144e33_19.action = .yes ∧ qualification check_1136f1144e33_19 e = .yes :=
  review_iff check_1136f1144e33_19 e
example : tests check_1136f1144e33_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十七条（节选）　种业主管部门、市场监管部门应当为植物新品种权、育种方法发明专利权等种业知识产权的创造、运用、保护等活动提供指导和服务。
明示主体的整句履行义务
-/
def check_1136f1144e33_27 : Rule :=
  ⟨"种业主管部门、市场监管部门", "种业主管部门、市场监管部门", "", "为植物新品种权、育种方法发明专利权等种业知识产权的创造、运用、保护等活动提供指导和服务", .duty⟩
theorem rule_1136f1144e33_27 (e : Evidence) :
    review check_1136f1144e33_27 e = outcome check_1136f1144e33_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1136f1144e33_27.context = .yes ∧ e.party check_1136f1144e33_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1136f1144e33_27.action = .yes ∧ qualification check_1136f1144e33_27 e = .yes :=
  review_iff check_1136f1144e33_27 e
example : tests check_1136f1144e33_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
