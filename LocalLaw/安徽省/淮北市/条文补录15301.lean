import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二十八条（节选）　在城镇排水设施保护范围内从事非开挖管道施工的，施工完成后，可以按照需要对保护范围内的排水管网进行影像检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a9b5e9f7e0f_28 : Rule :=
  ⟨"在城镇排水设施保护范围内从事非开挖管道施工的，施工完成后，", "本分句依上下文确定的适用主体", "", "按照需要对保护范围内的排水管网进行影像检测", .choice⟩
theorem rule_2a9b5e9f7e0f_28 (e : Evidence) :
    review check_2a9b5e9f7e0f_28 e = outcome check_2a9b5e9f7e0f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a9b5e9f7e0f_28.context = .yes ∧ e.party check_2a9b5e9f7e0f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a9b5e9f7e0f_28.action = .yes ∧ qualification check_2a9b5e9f7e0f_28 e = .yes :=
  review_iff check_2a9b5e9f7e0f_28 e
example : tests check_2a9b5e9f7e0f_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
