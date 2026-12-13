import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十一条（节选）　在乡、镇人民代表大会审议议案的时候，代表可以向乡、镇人民政府提出询问，由乡、镇人民政府派人说明。
同一事项的主体范围与选择办理
-/
def check_2cc02d9c2927_21 : Rule :=
  ⟨"在乡、镇人民代表大会审议议案的时候，代表", "依原条核实的行为主体或事项", "", "向乡、镇人民政府提出询问，由乡、镇人民政府派人说明", .choice⟩
theorem rule_2cc02d9c2927_21 (e : Evidence) :
    review check_2cc02d9c2927_21 e = outcome check_2cc02d9c2927_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cc02d9c2927_21.context = .yes ∧ e.party check_2cc02d9c2927_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cc02d9c2927_21.action = .yes ∧ qualification check_2cc02d9c2927_21 e = .yes :=
  review_iff check_2cc02d9c2927_21 e
example : tests check_2cc02d9c2927_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十五条（节选）　根据工作需要，主席团可以邀请乡长、副乡长，镇长、副镇长及有关部门、有关代表和有关人员列席主席团会议。
同一事项的主体范围与选择办理
-/
def check_2cc02d9c2927_25 : Rule :=
  ⟨"根据工作需要", "主席团", "", "邀请乡长、副乡长，镇长、副镇长及有关部门、有关代表和有关人员列席主席团会议", .choice⟩
theorem rule_2cc02d9c2927_25 (e : Evidence) :
    review check_2cc02d9c2927_25 e = outcome check_2cc02d9c2927_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cc02d9c2927_25.context = .yes ∧ e.party check_2cc02d9c2927_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cc02d9c2927_25.action = .yes ∧ qualification check_2cc02d9c2927_25 e = .yes :=
  review_iff check_2cc02d9c2927_25 e
example : tests check_2cc02d9c2927_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，对法规草案的主要问题进行讨论。
同一事项的主体范围与选择办理
-/
def check_0d2d23e4876d_21 : Rule :=
  ⟨"常务委员会审议法规案时，根据需要", "依原条核实的行为主体或事项", "", "召开联组会议或者全体会议，对法规草案的主要问题进行讨论", .choice⟩
theorem rule_0d2d23e4876d_21 (e : Evidence) :
    review check_0d2d23e4876d_21 e = outcome check_0d2d23e4876d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_21.context = .yes ∧ e.party check_0d2d23e4876d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_21.action = .yes ∧ qualification check_0d2d23e4876d_21 e = .yes :=
  review_iff check_0d2d23e4876d_21 e
example : tests check_0d2d23e4876d_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十一条（节选）　自治区人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
同一事项的主体范围与选择办理
-/
def check_0d2d23e4876d_41 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会根据区域协调发展的需要", "依原条核实的行为主体或事项", "", "会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_0d2d23e4876d_41 (e : Evidence) :
    review check_0d2d23e4876d_41 e = outcome check_0d2d23e4876d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_41.context = .yes ∧ e.party check_0d2d23e4876d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_41.action = .yes ∧ qualification check_0d2d23e4876d_41 e = .yes :=
  review_iff check_0d2d23e4876d_41 e
example : tests check_0d2d23e4876d_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
