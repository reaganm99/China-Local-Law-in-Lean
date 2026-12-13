import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第十一条（节选）　常务委员会举行会议前，常务委员会组成人员应当围绕即将审议的议案和报告开展调查研究，广泛听取社会公众的意见，做好审议发言准备。
事项发生阶段核对
-/
def check_8c9aadab148a_11 : Rule :=
  ⟨"常务委员会举行会议", .before, "常务委员会组成人员", .duty, "围绕即将审议的议案和报告开展调查研究，广泛听取社会公众的意见，做好审议发言准备"⟩
theorem rule_8c9aadab148a_11 (e : Evidence) :
    (review check_8c9aadab148a_11 e = .missing ∨ review check_8c9aadab148a_11 e = .prohibited) ↔
    conflict check_8c9aadab148a_11 e := conflict_iff check_8c9aadab148a_11 e
example : tests check_8c9aadab148a_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第三十五条（节选）　在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_d7404f1a78c8_35 : Rule :=
  ⟨"在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_d7404f1a78c8_35 (e : Evidence) :
    (review check_d7404f1a78c8_35 e = .missing ∨ review check_d7404f1a78c8_35 e = .prohibited) ↔
    conflict check_d7404f1a78c8_35 e := conflict_iff check_d7404f1a78c8_35 e
example : tests check_d7404f1a78c8_35 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
