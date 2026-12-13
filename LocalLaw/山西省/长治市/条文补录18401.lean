import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第三十三条（节选）　举办犬只展览展示、表演、比赛等大型活动的，举办者应当按照国家和省、市有关规定办理相关手续，
首项明确行为的履行义务
-/
def check_9dc1ad2a1490_33 : Rule :=
  ⟨"举办犬只展览展示、表演、比赛等大型活动的，举办者", "本分句依上下文确定的适用主体", "", "按照国家和省、市有关规定办理相关手续", .duty⟩
theorem rule_9dc1ad2a1490_33 (e : Evidence) :
    review check_9dc1ad2a1490_33 e = outcome check_9dc1ad2a1490_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc1ad2a1490_33.context = .yes ∧ e.party check_9dc1ad2a1490_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc1ad2a1490_33.action = .yes ∧ qualification check_9dc1ad2a1490_33 e = .yes :=
  review_iff check_9dc1ad2a1490_33 e
example : tests check_9dc1ad2a1490_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十九条（节选）　立法规划和年度计划在实施过程中需要调整的，有关机关或者组织应当提出报告，
首项明确行为的履行义务
-/
def check_ff67299ea24b_19 : Rule :=
  ⟨"立法规划和年度计划在实施过程中需要调整的", "有关机关或者组织", "", "提出报告", .duty⟩
theorem rule_ff67299ea24b_19 (e : Evidence) :
    review check_ff67299ea24b_19 e = outcome check_ff67299ea24b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff67299ea24b_19.context = .yes ∧ e.party check_ff67299ea24b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff67299ea24b_19.action = .yes ∧ qualification check_ff67299ea24b_19 e = .yes :=
  review_iff check_ff67299ea24b_19 e
example : tests check_ff67299ea24b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
