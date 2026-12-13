import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第十七条（节选）　因工程建设等需要，确需占用、改动、挖掘、拆除海绵城市设施及其配套监测设施的，建设单位应当征得住房城乡建设主管部门或者其他主管单位同意，依法办理有关手续，并承担包括恢复原状、改建、新建和采取临时措施在内的相关费用。
条件与规范方向核对
-/
def check_a67b02c10b18_17 : Rule :=
  ⟨"因工程建设等需要，确需占用、改动、挖掘、拆除海绵城市设施及其配套监测设施", .condition, "建设单位", .duty, "征得住房城乡建设主管部门或者其他主管单位同意，依法办理有关手续，并承担包括恢复原状、改建、新建和采取临时措施在内的相关费用"⟩
theorem rule_a67b02c10b18_17 (e : Evidence) :
    (review check_a67b02c10b18_17 e = .missing ∨ review check_a67b02c10b18_17 e = .prohibited) ↔
    conflict check_a67b02c10b18_17 e := conflict_iff check_a67b02c10b18_17 e
example : tests check_a67b02c10b18_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
