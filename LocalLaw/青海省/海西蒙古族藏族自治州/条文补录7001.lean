import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第二十四条（节选）　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该案的审议即行终止。
条件与规范方向核对
-/
def check_8d757626c2e2_24 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回", .condition, "", .duty, "说明理由，经主席团同意并向大会报告，对该案的审议即行终止"⟩
theorem rule_8d757626c2e2_24 (e : Evidence) :
    (review check_8d757626c2e2_24 e = .missing ∨ review check_8d757626c2e2_24 e = .prohibited) ↔
    conflict check_8d757626c2e2_24 e := conflict_iff check_8d757626c2e2_24 e
example : tests check_8d757626c2e2_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
