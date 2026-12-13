import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十八条（节选）　履带车、铁轮车或者超重、超高、超长、超宽车辆需要在城市道路行驶的，应当遵守限重、限高、限长、限宽和限速规定，
首项明确行为的履行义务
-/
def check_cd6c3d1270a5_18 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长、超宽车辆需要在城市道路行驶的，", "本分句依上下文确定的适用主体", "", "遵守限重、限高、限长、限宽和限速规定", .duty⟩
theorem rule_cd6c3d1270a5_18 (e : Evidence) :
    review check_cd6c3d1270a5_18 e = outcome check_cd6c3d1270a5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd6c3d1270a5_18.context = .yes ∧ e.party check_cd6c3d1270a5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd6c3d1270a5_18.action = .yes ∧ qualification check_cd6c3d1270a5_18 e = .yes :=
  review_iff check_cd6c3d1270a5_18 e
example : tests check_cd6c3d1270a5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十条（节选）　提出立法建议，应当提交《立法建议书》，
首项明确行为的履行义务
-/
def check_93fd6904b1ab_10 : Rule :=
  ⟨"提出立法建议，", "本分句依上下文确定的适用主体", "", "提交《立法建议书》", .duty⟩
theorem rule_93fd6904b1ab_10 (e : Evidence) :
    review check_93fd6904b1ab_10 e = outcome check_93fd6904b1ab_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_93fd6904b1ab_10.context = .yes ∧ e.party check_93fd6904b1ab_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93fd6904b1ab_10.action = .yes ∧ qualification check_93fd6904b1ab_10 e = .yes :=
  review_iff check_93fd6904b1ab_10 e
example : tests check_93fd6904b1ab_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第五十二条（节选）　法规草案表决稿交付表决未获通过的，提案人可以在六个月后就同一事项按照法定程序重新提出议案，
首项明确行为的选择办理
-/
def check_93fd6904b1ab_52 : Rule :=
  ⟨"法规草案表决稿交付表决未获通过的，提案人", "本分句依上下文确定的适用主体", "", "在六个月后就同一事项按照法定程序重新提出议案", .choice⟩
theorem rule_93fd6904b1ab_52 (e : Evidence) :
    review check_93fd6904b1ab_52 e = outcome check_93fd6904b1ab_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_93fd6904b1ab_52.context = .yes ∧ e.party check_93fd6904b1ab_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93fd6904b1ab_52.action = .yes ∧ qualification check_93fd6904b1ab_52 e = .yes :=
  review_iff check_93fd6904b1ab_52 e
example : tests check_93fd6904b1ab_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
