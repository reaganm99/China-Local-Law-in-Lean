import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第十二条（节选）　准保护区所在地的县级人民政府应当建立节水减污机制，推进循环经济和清洁生产，严格限制高污染、高耗水、高排放行业发展，限期淘汰严重污染水环境的生产技术、工艺、设备和产品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_474d8c5b5e06_12 : Rule :=
  ⟨"准保护区所在地的县级人民政府", "准保护区所在地的县级人民政府", "", "建立节水减污机制，推进循环经济和清洁生产，严格限制高污染、高耗水、高排放行业发展，限期淘汰严重污染水环境的生产技术、工艺、设备和产品", .duty⟩
theorem rule_474d8c5b5e06_12 (e : Evidence) :
    review check_474d8c5b5e06_12 e = outcome check_474d8c5b5e06_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_474d8c5b5e06_12.context = .yes ∧ e.party check_474d8c5b5e06_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474d8c5b5e06_12.action = .yes ∧ qualification check_474d8c5b5e06_12 e = .yes :=
  review_iff check_474d8c5b5e06_12 e
example : tests check_474d8c5b5e06_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
