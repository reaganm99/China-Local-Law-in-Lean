import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三条（节选）　精河枸杞产业发展应当坚持科学规划、绿色发展，政府引导、市场主导，品牌引领、产业融合的原则，实现经济效益、社会效益和生态效益相统一。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_3 : Rule :=
  ⟨"精河枸杞产业发展", "精河枸杞产业发展", "", "坚持科学规划、绿色发展，政府引导、市场主导，品牌引领、产业融合的原则，实现经济效益、社会效益和生态效益相统一", .duty⟩
theorem rule_f9c3cbbd5bd4_3 (e : Evidence) :
    review check_f9c3cbbd5bd4_3 e = outcome check_f9c3cbbd5bd4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_3.context = .yes ∧ e.party check_f9c3cbbd5bd4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_3.action = .yes ∧ qualification check_f9c3cbbd5bd4_3 e = .yes :=
  review_iff check_f9c3cbbd5bd4_3 e
example : tests check_f9c3cbbd5bd4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十七条（节选）　自治州和有关县（市）人民政府应当培育壮大自主创新能力强、生产加工水平高、示范引领效果显著的精河枸杞产业龙头企业。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_17 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "培育壮大自主创新能力强、生产加工水平高、示范引领效果显著的精河枸杞产业龙头企业", .duty⟩
theorem rule_f9c3cbbd5bd4_17 (e : Evidence) :
    review check_f9c3cbbd5bd4_17 e = outcome check_f9c3cbbd5bd4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_17.context = .yes ∧ e.party check_f9c3cbbd5bd4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_17.action = .yes ∧ qualification check_f9c3cbbd5bd4_17 e = .yes :=
  review_iff check_f9c3cbbd5bd4_17 e
example : tests check_f9c3cbbd5bd4_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
