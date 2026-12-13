import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十九条（节选）　经会议主持人同意的，发言时间可以适当延长。
条件与规范方向核对
-/
def check_b1cd00625b3f_49 : Rule :=
  ⟨"经会议主持人同意", .condition, "发言时间", .option, "适当延长"⟩
theorem rule_b1cd00625b3f_49 (e : Evidence) :
    (review check_b1cd00625b3f_49 e = .missing ∨ review check_b1cd00625b3f_49 e = .prohibited) ↔
    conflict check_b1cd00625b3f_49 e := conflict_iff check_b1cd00625b3f_49 e
example : tests check_b1cd00625b3f_49 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
