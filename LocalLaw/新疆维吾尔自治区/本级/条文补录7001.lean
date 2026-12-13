import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十六条（节选）　自治区人民代表大会及其常务委员会会议审议法规案和常务委员会会议审议报请批准的地方性法规、自治条例和单行条例时，提案人或者报请机关应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_a43a4efdddf9_66 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会会议审议法规案和常务委员会会议审议报请批准的地方性法规、自治条例和单行条例", .during, "提案人或者报请机关", .duty, "派人听取意见，回答询问"⟩
theorem rule_a43a4efdddf9_66 (e : Evidence) :
    (review check_a43a4efdddf9_66 e = .missing ∨ review check_a43a4efdddf9_66 e = .prohibited) ↔
    conflict check_a43a4efdddf9_66 e := conflict_iff check_a43a4efdddf9_66 e
example : tests check_a43a4efdddf9_66 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
