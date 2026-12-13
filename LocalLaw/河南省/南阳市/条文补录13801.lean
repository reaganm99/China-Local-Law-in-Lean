import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第七条（节选）　一级控制线范围内的用地面积不得低于二级控制线内用地面积的三分之二。
适用语境与禁止行为
-/
def check_e2f170ec8502_7 : Rule :=
  ⟨"一级控制线范围内的用地面积", "一级控制线范围内的用地面积", "", "低于二级控制线内用地面积的三分之二", .ban⟩
theorem rule_e2f170ec8502_7 (e : Evidence) :
    review check_e2f170ec8502_7 e = outcome check_e2f170ec8502_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f170ec8502_7.context = .yes ∧ e.party check_e2f170ec8502_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f170ec8502_7.action = .yes ∧ qualification check_e2f170ec8502_7 e = .yes :=
  review_iff check_e2f170ec8502_7 e
example : tests check_e2f170ec8502_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第十八条（节选）　城市管理综合执法部门在执法活动中，应当注重纠正违法行为，综合运用行政指导、行政调解、行政协议等非强制性执法方式，引导当事人自觉遵守法律、法规。
适用语境与履行义务
-/
def check_510eb21a9bfa_18 : Rule :=
  ⟨"城市管理综合执法部门在执法活动中", "城市管理综合执法部门在执法活动中", "", "注重纠正违法行为，综合运用行政指导、行政调解、行政协议等非强制性执法方式，引导当事人自觉遵守法律、法规", .duty⟩
theorem rule_510eb21a9bfa_18 (e : Evidence) :
    review check_510eb21a9bfa_18 e = outcome check_510eb21a9bfa_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_510eb21a9bfa_18.context = .yes ∧ e.party check_510eb21a9bfa_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510eb21a9bfa_18.action = .yes ∧ qualification check_510eb21a9bfa_18 e = .yes :=
  review_iff check_510eb21a9bfa_18 e
example : tests check_510eb21a9bfa_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
