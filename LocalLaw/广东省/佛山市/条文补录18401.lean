import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第十一条（节选）　区、镇人民政府（街道办事处）应当采取便民措施，
首项明确行为的履行义务
-/
def check_f5c7de060190_11 : Rule :=
  ⟨"区、镇人民政府（街道办事处）", "本分句依上下文确定的适用主体", "", "采取便民措施", .duty⟩
theorem rule_f5c7de060190_11 (e : Evidence) :
    review check_f5c7de060190_11 e = outcome check_f5c7de060190_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c7de060190_11.context = .yes ∧ e.party check_f5c7de060190_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c7de060190_11.action = .yes ∧ qualification check_f5c7de060190_11 e = .yes :=
  review_iff check_f5c7de060190_11 e
example : tests check_f5c7de060190_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第十七条（节选）　区人民政府城市管理和综合执法部门应当建立犬只管理电子档案，
首项明确行为的履行义务
-/
def check_f5c7de060190_17 : Rule :=
  ⟨"本条适用范围与共同条件", "区人民政府城市管理和综合执法部门", "", "建立犬只管理电子档案", .duty⟩
theorem rule_f5c7de060190_17 (e : Evidence) :
    review check_f5c7de060190_17 e = outcome check_f5c7de060190_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c7de060190_17.context = .yes ∧ e.party check_f5c7de060190_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c7de060190_17.action = .yes ∧ qualification check_f5c7de060190_17 e = .yes :=
  review_iff check_f5c7de060190_17 e
example : tests check_f5c7de060190_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第十九条（节选）　烈性犬和三年内有伤人行为记录的犬只，应当实行圈养或者拴养，
首项明确行为的履行义务
-/
def check_f5c7de060190_19 : Rule :=
  ⟨"烈性犬和三年内有伤人行为记录的犬只，", "本分句依上下文确定的适用主体", "", "实行圈养或者拴养", .duty⟩
theorem rule_f5c7de060190_19 (e : Evidence) :
    review check_f5c7de060190_19 e = outcome check_f5c7de060190_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c7de060190_19.context = .yes ∧ e.party check_f5c7de060190_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c7de060190_19.action = .yes ∧ qualification check_f5c7de060190_19 e = .yes :=
  review_iff check_f5c7de060190_19 e
example : tests check_f5c7de060190_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第三十五条（节选）　从事犬只销售经营活动的，应当依法办理商事登记手续，
首项明确行为的履行义务
-/
def check_f5c7de060190_35 : Rule :=
  ⟨"从事犬只销售经营活动的，", "本分句依上下文确定的适用主体", "依法", "办理商事登记手续", .duty⟩
theorem rule_f5c7de060190_35 (e : Evidence) :
    review check_f5c7de060190_35 e = outcome check_f5c7de060190_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c7de060190_35.context = .yes ∧ e.party check_f5c7de060190_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c7de060190_35.action = .yes ∧ qualification check_f5c7de060190_35 e = .yes :=
  review_iff check_f5c7de060190_35 e
example : tests check_f5c7de060190_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
