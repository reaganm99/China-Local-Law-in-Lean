import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第十五条（节选）　（二）不得利用网络侵害他人名誉、隐私、知识产权等合法权益；
同一事项的主体范围与禁止行为
-/
def check_f2c5ccbe066d_15 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "利用网络侵害他人名誉、隐私、知识产权等合法权益", .ban⟩
theorem rule_f2c5ccbe066d_15 (e : Evidence) :
    review check_f2c5ccbe066d_15 e = outcome check_f2c5ccbe066d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c5ccbe066d_15.context = .yes ∧ e.party check_f2c5ccbe066d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c5ccbe066d_15.action = .yes ∧ qualification check_f2c5ccbe066d_15 e = .yes :=
  review_iff check_f2c5ccbe066d_15 e
example : tests check_f2c5ccbe066d_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第二十一条（节选）　（二）不得妨碍行人、影响道路交通安全;
同一事项的主体范围与禁止行为
-/
def check_394524b89665_21 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "妨碍行人、影响道路交通安全", .ban⟩
theorem rule_394524b89665_21 (e : Evidence) :
    review check_394524b89665_21 e = outcome check_394524b89665_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_394524b89665_21.context = .yes ∧ e.party check_394524b89665_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_394524b89665_21.action = .yes ∧ qualification check_394524b89665_21 e = .yes :=
  review_iff check_394524b89665_21 e
example : tests check_394524b89665_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
