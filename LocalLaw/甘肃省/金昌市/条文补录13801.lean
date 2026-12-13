import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第十三条（节选）　广播、电视、网络、报刊等媒体应当加强养犬管理宣传教育，引导犬只饲养人、管理人形成良好的养犬习惯。
适用语境与履行义务
-/
def check_2f4a81e183ee_13 : Rule :=
  ⟨"广播、电视、网络、报刊等媒体", "广播、电视、网络、报刊等媒体", "", "加强养犬管理宣传教育，引导犬只饲养人、管理人形成良好的养犬习惯", .duty⟩
theorem rule_2f4a81e183ee_13 (e : Evidence) :
    review check_2f4a81e183ee_13 e = outcome check_2f4a81e183ee_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f4a81e183ee_13.context = .yes ∧ e.party check_2f4a81e183ee_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f4a81e183ee_13.action = .yes ∧ qualification check_2f4a81e183ee_13 e = .yes :=
  review_iff check_2f4a81e183ee_13 e
example : tests check_2f4a81e183ee_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第三十六条（节选）　市、县（区）人民政府及有关部门应当建立不文明行为举报、投诉、查处制度，向社会公布举报、投诉不文明行为的方式和途径。
适用语境与履行义务
-/
def check_50a9c0b106b1_36 : Rule :=
  ⟨"市、县（区）人民政府及有关部门", "市、县（区）人民政府及有关部门", "", "建立不文明行为举报、投诉、查处制度，向社会公布举报、投诉不文明行为的方式和途径", .duty⟩
theorem rule_50a9c0b106b1_36 (e : Evidence) :
    review check_50a9c0b106b1_36 e = outcome check_50a9c0b106b1_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_50a9c0b106b1_36.context = .yes ∧ e.party check_50a9c0b106b1_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50a9c0b106b1_36.action = .yes ∧ qualification check_50a9c0b106b1_36 e = .yes :=
  review_iff check_50a9c0b106b1_36 e
example : tests check_50a9c0b106b1_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
