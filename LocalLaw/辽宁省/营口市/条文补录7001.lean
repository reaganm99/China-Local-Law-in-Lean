import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七十一条（节选）　向市人民代表大会及常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_0bcc604ae9f4_71 : Rule :=
  ⟨"向市人民代表大会及常务委员会提出的地方性法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_0bcc604ae9f4_71 (e : Evidence) :
    (review check_0bcc604ae9f4_71 e = .missing ∨ review check_0bcc604ae9f4_71 e = .prohibited) ↔
    conflict check_0bcc604ae9f4_71 e := conflict_iff check_0bcc604ae9f4_71 e
example : tests check_0bcc604ae9f4_71 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十三条（节选）　业主转让物业的，住宅专项维修资金中的剩余部分应当结转受让人。
条件与规范方向核对
-/
def check_c3e7ee6c0924_43 : Rule :=
  ⟨"业主转让物业", .condition, "住宅专项维修资金中的剩余部分", .duty, "结转受让人"⟩
theorem rule_c3e7ee6c0924_43 (e : Evidence) :
    (review check_c3e7ee6c0924_43 e = .missing ∨ review check_c3e7ee6c0924_43 e = .prohibited) ↔
    conflict check_c3e7ee6c0924_43 e := conflict_iff check_c3e7ee6c0924_43 e
example : tests check_c3e7ee6c0924_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
