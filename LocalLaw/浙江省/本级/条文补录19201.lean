import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第八条（节选）　公民有享受良好市容和环境卫生的权利，
明文权利的行使记录
-/
def check_6d2c6d399ac6_8 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "享受良好市容和环境卫生", .right⟩
theorem rule_6d2c6d399ac6_8 (e : Evidence) :
    review check_6d2c6d399ac6_8 e = outcome check_6d2c6d399ac6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2c6d399ac6_8.context = .yes ∧ e.party check_6d2c6d399ac6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2c6d399ac6_8.action = .yes ∧ qualification check_6d2c6d399ac6_8 e = .yes :=
  review_iff check_6d2c6d399ac6_8 e
example : tests check_6d2c6d399ac6_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第七条（节选）　公民有享受良好公共环境卫生、免于健康危害的权利，
明文权利的行使记录
-/
def check_798d0aa54709_7 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "享受良好公共环境卫生、免于健康危害", .right⟩
theorem rule_798d0aa54709_7 (e : Evidence) :
    review check_798d0aa54709_7 e = outcome check_798d0aa54709_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_798d0aa54709_7.context = .yes ∧ e.party check_798d0aa54709_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_798d0aa54709_7.action = .yes ∧ qualification check_798d0aa54709_7 e = .yes :=
  review_iff check_798d0aa54709_7 e
example : tests check_798d0aa54709_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
