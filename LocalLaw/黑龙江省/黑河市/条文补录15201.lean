import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十三条（节选）　国民经济和社会发展规划纲要、计划的调整方案应当在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_b1cd00625b3f_23 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划的调整方案", "国民经济和社会发展规划纲要、计划的调整方案", "", "在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_b1cd00625b3f_23 (e : Evidence) :
    review check_b1cd00625b3f_23 e = outcome check_b1cd00625b3f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1cd00625b3f_23.context = .yes ∧ e.party check_b1cd00625b3f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1cd00625b3f_23.action = .yes ∧ qualification check_b1cd00625b3f_23 e = .yes :=
  review_iff check_b1cd00625b3f_23 e
example : tests check_b1cd00625b3f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十二条（节选）　公民应当践行市民公约、村规民约、社区居民公约、行业守则、学生守则等行为规范。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_b6d9d8eb846f_12 : Rule :=
  ⟨"公民", "公民", "", "践行市民公约、村规民约、社区居民公约、行业守则、学生守则等行为规范", .duty⟩
theorem rule_b6d9d8eb846f_12 (e : Evidence) :
    review check_b6d9d8eb846f_12 e = outcome check_b6d9d8eb846f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6d9d8eb846f_12.context = .yes ∧ e.party check_b6d9d8eb846f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6d9d8eb846f_12.action = .yes ∧ qualification check_b6d9d8eb846f_12 e = .yes :=
  review_iff check_b6d9d8eb846f_12 e
example : tests check_b6d9d8eb846f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
