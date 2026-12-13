import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十八条（节选）　安化黑茶的生产应当符合国家标准、行业标准、地方标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b9782f5cf34_18 : Rule :=
  ⟨"安化黑茶的生产", "本分句依上下文确定的适用主体", "", "符合国家标准、行业标准、地方标准", .duty⟩
theorem rule_7b9782f5cf34_18 (e : Evidence) :
    review check_7b9782f5cf34_18 e = outcome check_7b9782f5cf34_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b9782f5cf34_18.context = .yes ∧ e.party check_7b9782f5cf34_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b9782f5cf34_18.action = .yes ∧ qualification check_7b9782f5cf34_18 e = .yes :=
  review_iff check_7b9782f5cf34_18 e
example : tests check_7b9782f5cf34_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
