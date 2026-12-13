import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十六条（节选）　市和隆林各族自治县、西林县人民政府农业农村、林业、生态环境等主管部门应当开展万峰湖保护范围内生物多样性调查，
首项明确行为的履行义务
-/
def check_ab2bef1e2114_26 : Rule :=
  ⟨"本条适用范围与共同条件", "市和隆林各族自治县、西林县人民政府农业农村、林业、生态环境等主管部门", "", "开展万峰湖保护范围内生物多样性调查", .duty⟩
theorem rule_ab2bef1e2114_26 (e : Evidence) :
    review check_ab2bef1e2114_26 e = outcome check_ab2bef1e2114_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2bef1e2114_26.context = .yes ∧ e.party check_ab2bef1e2114_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2bef1e2114_26.action = .yes ∧ qualification check_ab2bef1e2114_26 e = .yes :=
  review_iff check_ab2bef1e2114_26 e
example : tests check_ab2bef1e2114_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二十四条（节选）　列入年度立法计划项目的法规草案，提案人应当在立法计划规定的时间提出，
首项明确行为的履行义务
-/
def check_a34a827487c2_24 : Rule :=
  ⟨"列入年度立法计划项目的法规草案，提案人", "本分句依上下文确定的适用主体", "", "在立法计划规定的时间提出", .duty⟩
theorem rule_a34a827487c2_24 (e : Evidence) :
    review check_a34a827487c2_24 e = outcome check_a34a827487c2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a34a827487c2_24.context = .yes ∧ e.party check_a34a827487c2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a34a827487c2_24.action = .yes ∧ qualification check_a34a827487c2_24 e = .yes :=
  review_iff check_a34a827487c2_24 e
example : tests check_a34a827487c2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
