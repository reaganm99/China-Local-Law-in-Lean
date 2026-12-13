import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进本市经济发展和社会建设提供法治保障。
适用语境与履行义务
-/
def check_644c50a64345_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进本市经济发展和社会建设提供法治保障", .duty⟩
theorem rule_644c50a64345_3 (e : Evidence) :
    review check_644c50a64345_3 e = outcome check_644c50a64345_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_644c50a64345_3.context = .yes ∧ e.party check_644c50a64345_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_644c50a64345_3.action = .yes ∧ qualification check_644c50a64345_3 e = .yes :=
  review_iff check_644c50a64345_3 e
example : tests check_644c50a64345_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十九条（节选）　综合治理和生态修复应当以保留或者恢复原有自然风貌为原则，遵循自然规律，科学有序组织实施。
适用语境与履行义务
-/
def check_52b38420a9d9_29 : Rule :=
  ⟨"综合治理和生态修复", "综合治理和生态修复", "", "以保留或者恢复原有自然风貌为原则，遵循自然规律，科学有序组织实施", .duty⟩
theorem rule_52b38420a9d9_29 (e : Evidence) :
    review check_52b38420a9d9_29 e = outcome check_52b38420a9d9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b38420a9d9_29.context = .yes ∧ e.party check_52b38420a9d9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b38420a9d9_29.action = .yes ∧ qualification check_52b38420a9d9_29 e = .yes :=
  review_iff check_52b38420a9d9_29 e
example : tests check_52b38420a9d9_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第十条（节选）　储备单位应当从定点经营单位中通过公开招投标的方式确定。
适用语境与履行义务
-/
def check_0f345feee653_10 : Rule :=
  ⟨"储备单位", "储备单位", "", "从定点经营单位中通过公开招投标的方式确定", .duty⟩
theorem rule_0f345feee653_10 (e : Evidence) :
    review check_0f345feee653_10 e = outcome check_0f345feee653_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f345feee653_10.context = .yes ∧ e.party check_0f345feee653_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f345feee653_10.action = .yes ∧ qualification check_0f345feee653_10 e = .yes :=
  review_iff check_0f345feee653_10 e
example : tests check_0f345feee653_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
原文节选
第四条（节选）　镇人民政府、街道办事处应当明确承担防汛抗旱工作的机构和人员。
适用语境与履行义务
-/
def check_a186eceadbeb_4 : Rule :=
  ⟨"镇人民政府、街道办事处", "镇人民政府、街道办事处", "", "明确承担防汛抗旱工作的机构和人员", .duty⟩
theorem rule_a186eceadbeb_4 (e : Evidence) :
    review check_a186eceadbeb_4 e = outcome check_a186eceadbeb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a186eceadbeb_4.context = .yes ∧ e.party check_a186eceadbeb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a186eceadbeb_4.action = .yes ∧ qualification check_a186eceadbeb_4 e = .yes :=
  review_iff check_a186eceadbeb_4 e
example : tests check_a186eceadbeb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
