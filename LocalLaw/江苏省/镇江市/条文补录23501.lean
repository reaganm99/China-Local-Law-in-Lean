import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十四条（节选）　对老旧小区、城中村、棚户区等区域进行改造，应当同步建设公共消防设施。
同一事项的主体范围与履行义务
-/
def check_5f98bc38da1f_14 : Rule :=
  ⟨"对老旧小区、城中村、棚户区等区域进行改造", "依原条核实的行为主体或事项", "同步", "建设公共消防设施", .duty⟩
theorem rule_5f98bc38da1f_14 (e : Evidence) :
    review check_5f98bc38da1f_14 e = outcome check_5f98bc38da1f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f98bc38da1f_14.context = .yes ∧ e.party check_5f98bc38da1f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f98bc38da1f_14.action = .yes ∧ qualification check_5f98bc38da1f_14 e = .yes :=
  review_iff check_5f98bc38da1f_14 e
example : tests check_5f98bc38da1f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第二十一条（节选）　（二）根据三山南山风景区游客容量，提前规划游览路线，禁止超过允许容量接纳游客；
同一事项的主体范围与禁止行为
-/
def check_16454eef4f5d_21 : Rule :=
  ⟨"（二）根据三山南山风景区游客容量，提前规划游览路线", "依原条核实的行为主体或事项", "", "超过允许容量接纳游客", .ban⟩
theorem rule_16454eef4f5d_21 (e : Evidence) :
    review check_16454eef4f5d_21 e = outcome check_16454eef4f5d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_16454eef4f5d_21.context = .yes ∧ e.party check_16454eef4f5d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16454eef4f5d_21.action = .yes ∧ qualification check_16454eef4f5d_21 e = .yes :=
  review_iff check_16454eef4f5d_21 e
example : tests check_16454eef4f5d_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
