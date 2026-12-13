import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十七条（节选）　物业服务合同终止时，物业服务人应当将物业管理用房和本条例第三十九条第一款规定的资料交还给业主委员会。
事项发生阶段核对
-/
def check_e39cb1f0f207_47 : Rule :=
  ⟨"物业服务合同终止", .during, "物业服务人", .duty, "将物业管理用房和本条例第三十九条第一款规定的资料交还给业主委员会"⟩
theorem rule_e39cb1f0f207_47 (e : Evidence) :
    (review check_e39cb1f0f207_47 e = .missing ∨ review check_e39cb1f0f207_47 e = .prohibited) ↔
    conflict check_e39cb1f0f207_47 e := conflict_iff check_e39cb1f0f207_47 e
example : tests check_e39cb1f0f207_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第七十二条（节选）　业主转让物业的，住宅专项维修资金中的剩余部分应当结转受让人。
条件与规范方向核对
-/
def check_e39cb1f0f207_72 : Rule :=
  ⟨"业主转让物业", .condition, "住宅专项维修资金中的剩余部分", .duty, "结转受让人"⟩
theorem rule_e39cb1f0f207_72 (e : Evidence) :
    (review check_e39cb1f0f207_72 e = .missing ∨ review check_e39cb1f0f207_72 e = .prohibited) ↔
    conflict check_e39cb1f0f207_72 e := conflict_iff check_e39cb1f0f207_72 e
example : tests check_e39cb1f0f207_72 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
