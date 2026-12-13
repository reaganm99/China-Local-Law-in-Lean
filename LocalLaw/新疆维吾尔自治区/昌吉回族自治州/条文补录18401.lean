import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第六条（节选）　州、县（市）水行政主管部门应当根据农业农村部门制定的农作物种子生产基地用水标准，
首项明确行为的履行义务
-/
def check_4bed2e30dbb4_6 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）水行政主管部门", "", "根据农业农村部门制定的农作物种子生产基地用水标准", .duty⟩
theorem rule_4bed2e30dbb4_6 (e : Evidence) :
    review check_4bed2e30dbb4_6 e = outcome check_4bed2e30dbb4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bed2e30dbb4_6.context = .yes ∧ e.party check_4bed2e30dbb4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bed2e30dbb4_6.action = .yes ∧ qualification check_4bed2e30dbb4_6 e = .yes :=
  review_iff check_4bed2e30dbb4_6 e
example : tests check_4bed2e30dbb4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十二条（节选）　燃气经营企业应当将检查结果告知居民用户，
首项明确行为的履行义务
-/
def check_2604c7f7ecb3_12 : Rule :=
  ⟨"本条适用范围与共同条件", "燃气经营企业", "", "将检查结果告知居民用户", .duty⟩
theorem rule_2604c7f7ecb3_12 (e : Evidence) :
    review check_2604c7f7ecb3_12 e = outcome check_2604c7f7ecb3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2604c7f7ecb3_12.context = .yes ∧ e.party check_2604c7f7ecb3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2604c7f7ecb3_12.action = .yes ∧ qualification check_2604c7f7ecb3_12 e = .yes :=
  review_iff check_2604c7f7ecb3_12 e
example : tests check_2604c7f7ecb3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
