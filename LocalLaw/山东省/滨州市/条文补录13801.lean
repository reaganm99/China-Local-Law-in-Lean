import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十一条（节选）　建设项目停车位配建标准应当每两年评估一次，并根据评估结果进行调整。
适用语境与履行义务
-/
def check_7656ce213235_11 : Rule :=
  ⟨"建设项目停车位配建标准", "建设项目停车位配建标准", "", "每两年评估一次，并根据评估结果进行调整", .duty⟩
theorem rule_7656ce213235_11 (e : Evidence) :
    review check_7656ce213235_11 e = outcome check_7656ce213235_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7656ce213235_11.context = .yes ∧ e.party check_7656ce213235_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7656ce213235_11.action = .yes ∧ qualification check_7656ce213235_11 e = .yes :=
  review_iff check_7656ce213235_11 e
example : tests check_7656ce213235_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面推进法治滨州建设。
适用语境与履行义务
-/
def check_de3dc0281809_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面推进法治滨州建设", .duty⟩
theorem rule_de3dc0281809_3 (e : Evidence) :
    review check_de3dc0281809_3 e = outcome check_de3dc0281809_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_de3dc0281809_3.context = .yes ∧ e.party check_de3dc0281809_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de3dc0281809_3.action = .yes ∧ qualification check_de3dc0281809_3 e = .yes :=
  review_iff check_de3dc0281809_3 e
example : tests check_de3dc0281809_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十六条（节选）　开展网格化服务管理工作，应当提升服务管理理念与特色文化内涵，发挥其凝聚共识、辐射认同、激励参与作用，加强网格化服务管理品牌建设。
适用语境与履行义务
-/
def check_bdce0a67b747_16 : Rule :=
  ⟨"开展网格化服务管理工作", "开展网格化服务管理工作", "", "提升服务管理理念与特色文化内涵，发挥其凝聚共识、辐射认同、激励参与作用，加强网格化服务管理品牌建设", .duty⟩
theorem rule_bdce0a67b747_16 (e : Evidence) :
    review check_bdce0a67b747_16 e = outcome check_bdce0a67b747_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdce0a67b747_16.context = .yes ∧ e.party check_bdce0a67b747_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdce0a67b747_16.action = .yes ∧ qualification check_bdce0a67b747_16 e = .yes :=
  review_iff check_bdce0a67b747_16 e
example : tests check_bdce0a67b747_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
