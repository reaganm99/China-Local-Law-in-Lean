import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十四条（节选）　常务委员会分组会议或者联组会议审议地方性法规案时，提案人应当听取意见，回答询问。
事项发生阶段核对
-/
def check_3ff67212623f_44 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议地方性法规案", .during, "提案人", .duty, "听取意见，回答询问"⟩
theorem rule_3ff67212623f_44 (e : Evidence) :
    (review check_3ff67212623f_44 e = .missing ∨ review check_3ff67212623f_44 e = .prohibited) ↔
    conflict check_3ff67212623f_44 e := conflict_iff check_3ff67212623f_44 e
example : tests check_3ff67212623f_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十二条（节选）　饮用水水源保护区划定后，因自然环境发生变化等情况需要调整的，调整方案报批前应当对调整的必要性、可行性进行论证。
条件与规范方向核对
-/
def check_2e4ec1da35e5_12 : Rule :=
  ⟨"饮用水水源保护区划定后，因自然环境发生变化等情况需要调整", .condition, "调整方案报批前", .duty, "对调整的必要性、可行性进行论证"⟩
theorem rule_2e4ec1da35e5_12 (e : Evidence) :
    (review check_2e4ec1da35e5_12 e = .missing ∨ review check_2e4ec1da35e5_12 e = .prohibited) ↔
    conflict check_2e4ec1da35e5_12 e := conflict_iff check_2e4ec1da35e5_12 e
example : tests check_2e4ec1da35e5_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
