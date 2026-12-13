import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十一条（节选）　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该自治条例、单行条例、地方性法规案的审议即行终止。
条件与规范方向核对
-/
def check_07667c5b673a_31 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回", .condition, "", .duty, "说明理由，经主席团同意并向大会报告，对该自治条例、单行条例、地方性法规案的审议即行终止"⟩
theorem rule_07667c5b673a_31 (e : Evidence) :
    (review check_07667c5b673a_31 e = .missing ∨ review check_07667c5b673a_31 e = .prohibited) ↔
    conflict check_07667c5b673a_31 e := conflict_iff check_07667c5b673a_31 e
example : tests check_07667c5b673a_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制委员会在提出审议结果报告前，法工委可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事项发生阶段核对
-/
def check_07667c5b673a_45 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制委员会在提出审议结果报告", .before, "法工委", .option, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_07667c5b673a_45 (e : Evidence) :
    (review check_07667c5b673a_45 e = .missing ∨ review check_07667c5b673a_45 e = .prohibited) ↔
    conflict check_07667c5b673a_45 e := conflict_iff check_07667c5b673a_45 e
example : tests check_07667c5b673a_45 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .permitted, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
