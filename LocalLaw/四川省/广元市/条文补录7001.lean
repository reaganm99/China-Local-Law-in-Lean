import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第三十八条（节选）　常务委员会分组会议或者联组会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_b6c931c2d55c_38 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_b6c931c2d55c_38 (e : Evidence) :
    (review check_b6c931c2d55c_38 e = .missing ∨ review check_b6c931c2d55c_38 e = .prohibited) ↔
    conflict check_b6c931c2d55c_38 e := conflict_iff check_b6c931c2d55c_38 e
example : tests check_b6c931c2d55c_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十一条（节选）　目录清单之外的，一律不得收取。
条件与规范方向核对
-/
def check_d8e580e6f49d_31 : Rule :=
  ⟨"目录清单之外", .condition, "一律", .ban, "收取"⟩
theorem rule_d8e580e6f49d_31 (e : Evidence) :
    (review check_d8e580e6f49d_31 e = .missing ∨ review check_d8e580e6f49d_31 e = .prohibited) ↔
    conflict check_d8e580e6f49d_31 e := conflict_iff check_d8e580e6f49d_31 e
example : tests check_d8e580e6f49d_31 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
