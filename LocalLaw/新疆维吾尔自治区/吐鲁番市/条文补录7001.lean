import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十九条（节选）　市人民代表大会各代表团或者常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见、回答询问。
事项发生阶段核对
-/
def check_6a70113aa015_59 : Rule :=
  ⟨"市人民代表大会各代表团或者常务委员会分组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见、回答询问"⟩
theorem rule_6a70113aa015_59 (e : Evidence) :
    (review check_6a70113aa015_59 e = .missing ∨ review check_6a70113aa015_59 e = .prohibited) ↔
    conflict check_6a70113aa015_59 e := conflict_iff check_6a70113aa015_59 e
example : tests check_6a70113aa015_59 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第九条（节选）　尊重各民族的丧葬习俗，自愿改革丧葬习俗的，他人不得干涉。
条件与规范方向核对
-/
def check_80b63f73ca76_9 : Rule :=
  ⟨"尊重各民族的丧葬习俗，自愿改革丧葬习俗", .condition, "他人", .ban, "干涉"⟩
theorem rule_80b63f73ca76_9 (e : Evidence) :
    (review check_80b63f73ca76_9 e = .missing ∨ review check_80b63f73ca76_9 e = .prohibited) ↔
    conflict check_80b63f73ca76_9 e := conflict_iff check_80b63f73ca76_9 e
example : tests check_80b63f73ca76_9 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
