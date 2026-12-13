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
第四十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县市区人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求，
首项明确行为的选择办理
-/
def check_644c50a64345_48 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县市区人民代表大会常务委员会", "", "向市人民代表大会常务委员会提出地方性法规解释要求", .choice⟩
theorem rule_644c50a64345_48 (e : Evidence) :
    review check_644c50a64345_48 e = outcome check_644c50a64345_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_644c50a64345_48.context = .yes ∧ e.party check_644c50a64345_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_644c50a64345_48.action = .yes ∧ qualification check_644c50a64345_48 e = .yes :=
  review_iff check_644c50a64345_48 e
example : tests check_644c50a64345_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第二十条（节选）　进行占地二万平方米以上的大型基本建设工程或者在地下文物保护区、水下文物保护区和历史文化名城范围内进行工程建设的，工程项目立项前，建设单位应当依法向所在地县（市、区）文化和旅游部门提出申请，
首项明确行为的履行义务
-/
def check_5ff8c5397f83_20 : Rule :=
  ⟨"进行占地二万平方米以上的大型基本建设工程或者在地下文物保护区、水下文物保护区和历史文化名城范围内进行工程建设的，工程项目立项前", "建设单位", "依法", "向所在地县（市、区）文化和旅游部门提出申请", .duty⟩
theorem rule_5ff8c5397f83_20 (e : Evidence) :
    review check_5ff8c5397f83_20 e = outcome check_5ff8c5397f83_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ff8c5397f83_20.context = .yes ∧ e.party check_5ff8c5397f83_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ff8c5397f83_20.action = .yes ∧ qualification check_5ff8c5397f83_20 e = .yes :=
  review_iff check_5ff8c5397f83_20 e
example : tests check_5ff8c5397f83_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
