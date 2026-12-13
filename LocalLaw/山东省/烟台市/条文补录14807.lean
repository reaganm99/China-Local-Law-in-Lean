import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
适用语境与履行义务
-/
def check_77fa3048e858_31 : Rule :=
  ⟨"常务委员会分组会议审议地方性法规案时", "提案人", "", "派人听取意见，回答询问", .duty⟩
theorem rule_77fa3048e858_31 (e : Evidence) :
    review check_77fa3048e858_31 e = outcome check_77fa3048e858_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_77fa3048e858_31.context = .yes ∧ e.party check_77fa3048e858_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77fa3048e858_31.action = .yes ∧ qualification check_77fa3048e858_31 e = .yes :=
  review_iff check_77fa3048e858_31 e
example : tests check_77fa3048e858_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面提出的意见，对地方性法规案进行统一审议，提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明。
适用语境与履行义务
-/
def check_77fa3048e858_33 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面提出的意见，对地方性法规案进行统一审议，提出审议结果报告和地方性法规草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_77fa3048e858_33 (e : Evidence) :
    review check_77fa3048e858_33 e = outcome check_77fa3048e858_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_77fa3048e858_33.context = .yes ∧ e.party check_77fa3048e858_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77fa3048e858_33.action = .yes ∧ qualification check_77fa3048e858_33 e = .yes :=
  review_iff check_77fa3048e858_33 e
example : tests check_77fa3048e858_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
