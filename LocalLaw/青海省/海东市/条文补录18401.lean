import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十九条（节选）　对县（区）城市管理主管部门和有关部门应当查处而未查处的案件，
首项明确行为的履行义务
-/
def check_acc75c4018f7_49 : Rule :=
  ⟨"本条适用范围与共同条件", "对县（区）城市管理主管部门和有关部门", "", "查处而未查处的案件", .duty⟩
theorem rule_acc75c4018f7_49 (e : Evidence) :
    review check_acc75c4018f7_49 e = outcome check_acc75c4018f7_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc75c4018f7_49.context = .yes ∧ e.party check_acc75c4018f7_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc75c4018f7_49.action = .yes ∧ qualification check_acc75c4018f7_49 e = .yes :=
  review_iff check_acc75c4018f7_49 e
example : tests check_acc75c4018f7_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第五十二条（节选）　城市管理行政执法部门采取行政强制措施，应当按照法律法规规定的程序执行，
首项明确行为的履行义务
-/
def check_acc75c4018f7_52 : Rule :=
  ⟨"城市管理行政执法部门采取行政强制措施，", "本分句依上下文确定的适用主体", "", "按照法律法规规定的程序执行", .duty⟩
theorem rule_acc75c4018f7_52 (e : Evidence) :
    review check_acc75c4018f7_52 e = outcome check_acc75c4018f7_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc75c4018f7_52.context = .yes ∧ e.party check_acc75c4018f7_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc75c4018f7_52.action = .yes ∧ qualification check_acc75c4018f7_52 e = .yes :=
  review_iff check_acc75c4018f7_52 e
example : tests check_acc75c4018f7_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
