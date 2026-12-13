import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十一条（节选）　交付自治州人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人可以在六个月后就同一事项重新提出议案，
首项明确行为的选择办理
-/
def check_995ca5643240_61 : Rule :=
  ⟨"交付自治州人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人", "本分句依上下文确定的适用主体", "", "在六个月后就同一事项重新提出议案", .choice⟩
theorem rule_995ca5643240_61 (e : Evidence) :
    review check_995ca5643240_61 e = outcome check_995ca5643240_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_995ca5643240_61.context = .yes ∧ e.party check_995ca5643240_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_995ca5643240_61.action = .yes ∧ qualification check_995ca5643240_61 e = .yes :=
  review_iff check_995ca5643240_61 e
example : tests check_995ca5643240_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十二条（节选）　物业管理区域内的供水、供电、供气、供热、通讯、有线电视等专业经营单位，应当向最终用户提供服务并收取费用，
首项明确行为的履行义务
-/
def check_7544b42e8e33_22 : Rule :=
  ⟨"物业管理区域内的供水、供电、供气、供热、通讯、有线电视等专业经营单位，", "本分句依上下文确定的适用主体", "", "向最终用户提供服务并收取费用", .duty⟩
theorem rule_7544b42e8e33_22 (e : Evidence) :
    review check_7544b42e8e33_22 e = outcome check_7544b42e8e33_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7544b42e8e33_22.context = .yes ∧ e.party check_7544b42e8e33_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7544b42e8e33_22.action = .yes ∧ qualification check_7544b42e8e33_22 e = .yes :=
  review_iff check_7544b42e8e33_22 e
example : tests check_7544b42e8e33_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十九条（节选）　优势红枣产区县级人民政府应当鼓励和引导有机红枣种植，
首项明确行为的履行义务
-/
def check_81d2a4ff27d0_19 : Rule :=
  ⟨"本条适用范围与共同条件", "优势红枣产区县级人民政府", "", "鼓励和引导有机红枣种植", .duty⟩
theorem rule_81d2a4ff27d0_19 (e : Evidence) :
    review check_81d2a4ff27d0_19 e = outcome check_81d2a4ff27d0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_19.context = .yes ∧ e.party check_81d2a4ff27d0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_19.action = .yes ∧ qualification check_81d2a4ff27d0_19 e = .yes :=
  review_iff check_81d2a4ff27d0_19 e
example : tests check_81d2a4ff27d0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十六条（节选）　红枣产业主管部门应当加强种植技术指导和农药、化肥等投入品的监督管理，
首项明确行为的履行义务
-/
def check_81d2a4ff27d0_26 : Rule :=
  ⟨"本条适用范围与共同条件", "红枣产业主管部门", "", "加强种植技术指导和农药、化肥等投入品的监督管理", .duty⟩
theorem rule_81d2a4ff27d0_26 (e : Evidence) :
    review check_81d2a4ff27d0_26 e = outcome check_81d2a4ff27d0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_26.context = .yes ∧ e.party check_81d2a4ff27d0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_26.action = .yes ∧ qualification check_81d2a4ff27d0_26 e = .yes :=
  review_iff check_81d2a4ff27d0_26 e
example : tests check_81d2a4ff27d0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
