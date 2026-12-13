import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第二十九条（节选）　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该案的审议即行终止。
条件与规范方向核对
-/
def check_79f67560119f_29 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回", .condition, "", .duty, "说明理由，经主席团同意并向大会报告，对该案的审议即行终止"⟩
theorem rule_79f67560119f_29 (e : Evidence) :
    (review check_79f67560119f_29 e = .missing ∨ review check_79f67560119f_29 e = .prohibited) ↔
    conflict check_79f67560119f_29 e := conflict_iff check_79f67560119f_29 e
example : tests check_79f67560119f_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
