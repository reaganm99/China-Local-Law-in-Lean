import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，保障在法治轨道上全面推进中国式现代化泰州新实践。
适用语境与履行义务
-/
def check_d069e9d7b926_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，保障在法治轨道上全面推进中国式现代化泰州新实践", .duty⟩
theorem rule_d069e9d7b926_3 (e : Evidence) :
    review check_d069e9d7b926_3 e = outcome check_d069e9d7b926_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069e9d7b926_3.context = .yes ∧ e.party check_d069e9d7b926_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069e9d7b926_3.action = .yes ∧ qualification check_d069e9d7b926_3 e = .yes :=
  review_iff check_d069e9d7b926_3 e
example : tests check_d069e9d7b926_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第二十七条（节选）　对表现突出的无偿献血者和自愿捐献者，市、县级市（区）人民政府和红十字会应当依法给予表彰、奖励。
适用语境与履行义务
-/
def check_d81e3b84bb66_27 : Rule :=
  ⟨"对表现突出的无偿献血者和自愿捐献者", "市、县级市（区）人民政府和红十字会", "", "依法给予表彰、奖励", .duty⟩
theorem rule_d81e3b84bb66_27 (e : Evidence) :
    review check_d81e3b84bb66_27 e = outcome check_d81e3b84bb66_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d81e3b84bb66_27.context = .yes ∧ e.party check_d81e3b84bb66_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d81e3b84bb66_27.action = .yes ∧ qualification check_d81e3b84bb66_27 e = .yes :=
  review_iff check_d81e3b84bb66_27 e
example : tests check_d81e3b84bb66_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第二十七条（节选）　人民法院应当提高知识产权审判质效，依法落实知识产权侵权惩罚性赔偿等制度，防止和纠正恶意诉讼、虚假诉讼等行为。
适用语境与履行义务
-/
def check_d96ca45a26fa_27 : Rule :=
  ⟨"人民法院", "人民法院", "", "提高知识产权审判质效，依法落实知识产权侵权惩罚性赔偿等制度，防止和纠正恶意诉讼、虚假诉讼等行为", .duty⟩
theorem rule_d96ca45a26fa_27 (e : Evidence) :
    review check_d96ca45a26fa_27 e = outcome check_d96ca45a26fa_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d96ca45a26fa_27.context = .yes ∧ e.party check_d96ca45a26fa_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d96ca45a26fa_27.action = .yes ∧ qualification check_d96ca45a26fa_27 e = .yes :=
  review_iff check_d96ca45a26fa_27 e
example : tests check_d96ca45a26fa_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
