import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第二十九条（节选）　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该自治条例、单行条例、地方性法规案的审议即行终止。
条件与规范方向核对
-/
def check_ce90999cf0a1_29 : Rule :=
  ⟨"列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回", .condition, "", .duty, "说明理由，经主席团同意并向大会报告，对该自治条例、单行条例、地方性法规案的审议即行终止"⟩
theorem rule_ce90999cf0a1_29 (e : Evidence) :
    (review check_ce90999cf0a1_29 e = .missing ∨ review check_ce90999cf0a1_29 e = .prohibited) ↔
    conflict check_ce90999cf0a1_29 e := conflict_iff check_ce90999cf0a1_29 e
example : tests check_ce90999cf0a1_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十二条（节选）　利用库区水域经营水上客运、货运业务的，应当向有管理权限的交通运输主管部门提交申请，获得批准后方可实施。
条件与规范方向核对
-/
def check_cc3f7da3c0f6_22 : Rule :=
  ⟨"利用库区水域经营水上客运、货运业务", .condition, "", .duty, "向有管理权限的交通运输主管部门提交申请，获得批准后方可实施"⟩
theorem rule_cc3f7da3c0f6_22 (e : Evidence) :
    (review check_cc3f7da3c0f6_22 e = .missing ∨ review check_cc3f7da3c0f6_22 e = .prohibited) ↔
    conflict check_cc3f7da3c0f6_22 e := conflict_iff check_cc3f7da3c0f6_22 e
example : tests check_cc3f7da3c0f6_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
