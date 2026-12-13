import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十一条（节选）　重点目标的管理单位应当依法履行管理职责，配备符合标准的技防、物防等设备、设施，建立健全内部安全防范工作制度。
同一主体整组行为的履行义务
-/
def check_139a36455d9b_21 : Rule :=
  ⟨"本条适用范围与共同条件", "重点目标的管理单位", "", "依法履行管理职责，配备符合标准的技防、物防等设备、设施，建立健全内部安全防范工作制度", .duty⟩
theorem rule_139a36455d9b_21 (e : Evidence) :
    review check_139a36455d9b_21 e = outcome check_139a36455d9b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_139a36455d9b_21.context = .yes ∧ e.party check_139a36455d9b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_139a36455d9b_21.action = .yes ∧ qualification check_139a36455d9b_21 e = .yes :=
  review_iff check_139a36455d9b_21 e
example : tests check_139a36455d9b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十条（节选）　防腐期满后仍不办理出殡的，殡仪服务单位有权将遗体火化，其费用由死者亲属或者死者生前所在单位承担。
同一主体整组行为的行使权利
-/
def check_32b2fa54186e_10 : Rule :=
  ⟨"防腐期满后仍不办理出殡的", "殡仪服务单位", "", "将遗体火化，其费用由死者亲属或者死者生前所在单位承担", .right⟩
theorem rule_32b2fa54186e_10 (e : Evidence) :
    review check_32b2fa54186e_10 e = outcome check_32b2fa54186e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_32b2fa54186e_10.context = .yes ∧ e.party check_32b2fa54186e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32b2fa54186e_10.action = .yes ∧ qualification check_32b2fa54186e_10 e = .yes :=
  review_iff check_32b2fa54186e_10 e
example : tests check_32b2fa54186e_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
