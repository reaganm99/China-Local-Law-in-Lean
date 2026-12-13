import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二十条（节选）　中小学校、幼儿园周边应当有良好的交通条件。
适用语境与履行义务
-/
def check_07ae270b0e0c_20 : Rule :=
  ⟨"中小学校、幼儿园周边", "中小学校、幼儿园周边", "", "有良好的交通条件", .duty⟩
theorem rule_07ae270b0e0c_20 (e : Evidence) :
    review check_07ae270b0e0c_20 e = outcome check_07ae270b0e0c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_07ae270b0e0c_20.context = .yes ∧ e.party check_07ae270b0e0c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07ae270b0e0c_20.action = .yes ∧ qualification check_07ae270b0e0c_20 e = .yes :=
  review_iff check_07ae270b0e0c_20 e
example : tests check_07ae270b0e0c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十七条（节选）　市、县、区人民政府应当依托开封古都文化、红色文化，以及本市生态、旅游、特色美食等资源，开发旅居休闲、田园康养、文化养老等地方特色品牌项目，满足老年人多样化养老服务需求。
适用语境与履行义务
-/
def check_31f37b2dcf2a_27 : Rule :=
  ⟨"市、县、区人民政府", "市、县、区人民政府", "", "依托开封古都文化、红色文化，以及本市生态、旅游、特色美食等资源，开发旅居休闲、田园康养、文化养老等地方特色品牌项目，满足老年人多样化养老服务需求", .duty⟩
theorem rule_31f37b2dcf2a_27 (e : Evidence) :
    review check_31f37b2dcf2a_27 e = outcome check_31f37b2dcf2a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_31f37b2dcf2a_27.context = .yes ∧ e.party check_31f37b2dcf2a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31f37b2dcf2a_27.action = .yes ∧ qualification check_31f37b2dcf2a_27 e = .yes :=
  review_iff check_31f37b2dcf2a_27 e
example : tests check_31f37b2dcf2a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
