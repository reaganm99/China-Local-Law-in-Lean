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
第三十七条（节选）　乡、镇人民代表大会代表应当与原选区人民群众保持密切联系，听取和反映群众的意见和要求，向原选区选民报告履职情况，充分发挥在发展全过程人民民主中的作用。
整句前提与履行义务
-/
def check_2cc02d9c2927_37 : Rule :=
  ⟨"乡、镇人民代表大会代表", "乡、镇人民代表大会代表", "", "与原选区人民群众保持密切联系，听取和反映群众的意见和要求，向原选区选民报告履职情况，充分发挥在发展全过程人民民主中的作用", .duty⟩
theorem rule_2cc02d9c2927_37 (e : Evidence) :
    review check_2cc02d9c2927_37 e = outcome check_2cc02d9c2927_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cc02d9c2927_37.context = .yes ∧ e.party check_2cc02d9c2927_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cc02d9c2927_37.action = .yes ∧ qualification check_2cc02d9c2927_37 e = .yes :=
  review_iff check_2cc02d9c2927_37 e
example : tests check_2cc02d9c2927_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十二条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，回答询问；
整句前提与履行义务
-/
def check_0d2d23e4876d_22 : Rule :=
  ⟨"常务委员会分组会议审议法规案时", "提案人", "", "派人听取意见，回答询问", .duty⟩
theorem rule_0d2d23e4876d_22 (e : Evidence) :
    review check_0d2d23e4876d_22 e = outcome check_0d2d23e4876d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_22.context = .yes ∧ e.party check_0d2d23e4876d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_22.action = .yes ∧ qualification check_0d2d23e4876d_22 e = .yes :=
  review_iff check_0d2d23e4876d_22 e
example : tests check_0d2d23e4876d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十二条（节选）　有关专门委员会、常务委员会工作机构应当提前参与法规草案起草工作；
整句前提与履行义务
-/
def check_0d2d23e4876d_42 : Rule :=
  ⟨"有关专门委员会、常务委员会工作机构", "有关专门委员会、常务委员会工作机构", "", "提前参与法规草案起草工作", .duty⟩
theorem rule_0d2d23e4876d_42 (e : Evidence) :
    review check_0d2d23e4876d_42 e = outcome check_0d2d23e4876d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_42.context = .yes ∧ e.party check_0d2d23e4876d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_42.action = .yes ∧ qualification check_0d2d23e4876d_42 e = .yes :=
  review_iff check_0d2d23e4876d_42 e
example : tests check_0d2d23e4876d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
