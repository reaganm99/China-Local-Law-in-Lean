import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十条（节选）　经营主体有权自主选择线上或者线下办理政务服务事项。
适用语境与行使权利
-/
def check_0d0b2a2cfba9_10 : Rule :=
  ⟨"经营主体", "经营主体", "", "自主选择线上或者线下办理政务服务事项", .right⟩
theorem rule_0d0b2a2cfba9_10 (e : Evidence) :
    review check_0d0b2a2cfba9_10 e = outcome check_0d0b2a2cfba9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d0b2a2cfba9_10.context = .yes ∧ e.party check_0d0b2a2cfba9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d0b2a2cfba9_10.action = .yes ∧ qualification check_0d0b2a2cfba9_10 e = .yes :=
  review_iff check_0d0b2a2cfba9_10 e
example : tests check_0d0b2a2cfba9_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十条（节选）　任何单位和个人对损害市容和环境卫生的行为，有权劝阻或者向有关行政执法机关投诉、举报。
适用语境与行使权利
-/
def check_e4f9fb83b21e_10 : Rule :=
  ⟨"任何单位和个人对损害市容和环境卫生的行为", "任何单位和个人对损害市容和环境卫生的行为", "", "劝阻或者向有关行政执法机关投诉、举报", .right⟩
theorem rule_e4f9fb83b21e_10 (e : Evidence) :
    review check_e4f9fb83b21e_10 e = outcome check_e4f9fb83b21e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4f9fb83b21e_10.context = .yes ∧ e.party check_e4f9fb83b21e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4f9fb83b21e_10.action = .yes ∧ qualification check_e4f9fb83b21e_10 e = .yes :=
  review_iff check_e4f9fb83b21e_10 e
example : tests check_e4f9fb83b21e_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十六条（节选）　经营者应当做好经营摊点的清扫保洁。
适用语境与履行义务
-/
def check_e4f9fb83b21e_46 : Rule :=
  ⟨"经营者", "经营者", "", "做好经营摊点的清扫保洁", .duty⟩
theorem rule_e4f9fb83b21e_46 (e : Evidence) :
    review check_e4f9fb83b21e_46 e = outcome check_e4f9fb83b21e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4f9fb83b21e_46.context = .yes ∧ e.party check_e4f9fb83b21e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4f9fb83b21e_46.action = .yes ∧ qualification check_e4f9fb83b21e_46 e = .yes :=
  review_iff check_e4f9fb83b21e_46 e
example : tests check_e4f9fb83b21e_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
