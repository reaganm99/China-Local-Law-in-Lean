import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十七条（节选）　准予行政许可决定作出后，政务服务有关部门应当在国家、省、市规定期限内，对被许可人承诺的履行情况进行核查。
事项发生阶段核对
-/
def check_d835a1b409e5_27 : Rule :=
  ⟨"准予行政许可决定作出", .after, "政务服务有关部门", .duty, "在国家、省、市规定期限内，对被许可人承诺的履行情况进行核查"⟩
theorem rule_d835a1b409e5_27 (e : Evidence) :
    (review check_d835a1b409e5_27 e = .missing ∨ review check_d835a1b409e5_27 e = .prohibited) ↔
    conflict check_d835a1b409e5_27 e := conflict_iff check_d835a1b409e5_27 e
example : tests check_d835a1b409e5_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
