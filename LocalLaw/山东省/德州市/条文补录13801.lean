import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治德州建设。
适用语境与履行义务
-/
def check_36473c9b213a_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治德州建设", .duty⟩
theorem rule_36473c9b213a_3 (e : Evidence) :
    review check_36473c9b213a_3 e = outcome check_36473c9b213a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_36473c9b213a_3.context = .yes ∧ e.party check_36473c9b213a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36473c9b213a_3.action = .yes ∧ qualification check_36473c9b213a_3 e = .yes :=
  review_iff check_36473c9b213a_3 e
example : tests check_36473c9b213a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第七条（节选）　市、县（市、区）人民政府应当将文物保护经费纳入本级财政预算。
适用语境与履行义务
-/
def check_493a620375db_7 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "将文物保护经费纳入本级财政预算", .duty⟩
theorem rule_493a620375db_7 (e : Evidence) :
    review check_493a620375db_7 e = outcome check_493a620375db_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_493a620375db_7.context = .yes ∧ e.party check_493a620375db_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_493a620375db_7.action = .yes ∧ qualification check_493a620375db_7 e = .yes :=
  review_iff check_493a620375db_7 e
example : tests check_493a620375db_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三十条（节选）　博物馆、纪念馆、文物保护单位等应当发挥社会教育功能，传播有益于社会进步的思想道德、科学技术和文化知识，弘扬社会主义核心价值观。
适用语境与履行义务
-/
def check_493a620375db_30 : Rule :=
  ⟨"博物馆、纪念馆、文物保护单位等", "博物馆、纪念馆、文物保护单位等", "", "发挥社会教育功能，传播有益于社会进步的思想道德、科学技术和文化知识，弘扬社会主义核心价值观", .duty⟩
theorem rule_493a620375db_30 (e : Evidence) :
    review check_493a620375db_30 e = outcome check_493a620375db_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_493a620375db_30.context = .yes ∧ e.party check_493a620375db_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_493a620375db_30.action = .yes ∧ qualification check_493a620375db_30 e = .yes :=
  review_iff check_493a620375db_30 e
example : tests check_493a620375db_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
