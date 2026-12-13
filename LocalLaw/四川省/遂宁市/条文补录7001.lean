import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十八条（节选）　常务委员会分组会议或者全体会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_2b25cd94db11_38 : Rule :=
  ⟨"常务委员会分组会议或者全体会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_2b25cd94db11_38 (e : Evidence) :
    (review check_2b25cd94db11_38 e = .missing ∨ review check_2b25cd94db11_38 e = .prohibited) ↔
    conflict check_2b25cd94db11_38 e := conflict_iff check_2b25cd94db11_38 e
example : tests check_2b25cd94db11_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第三十四条（节选）　违反本条例规定，造成集中式饮用水水源生态环境损害的，国家规定的机关或者法律规定的组织有权依法请求其赔偿损失、承担修复责任和有关费用。
条件与规范方向核对
-/
def check_8b097fe53623_34 : Rule :=
  ⟨"违反本条例规定，造成集中式饮用水水源生态环境损害", .condition, "国家规定的机关或者法律规定的组织", .right, "依法请求其赔偿损失、承担修复责任和有关费用"⟩
theorem rule_8b097fe53623_34 (e : Evidence) :
    (review check_8b097fe53623_34 e = .missing ∨ review check_8b097fe53623_34 e = .prohibited) ↔
    conflict check_8b097fe53623_34 e := conflict_iff check_8b097fe53623_34 e
example : tests check_8b097fe53623_34 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
