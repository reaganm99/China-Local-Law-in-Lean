import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十八条（节选）　市场监督管理部门发现电梯存在严重事故隐患的，应当责令电梯使用单位立即停用并对电梯进行全面检查，待事故隐患消除后方可继续使用。
条件与规范方向核对
-/
def check_c08b5b96b71b_38 : Rule :=
  ⟨"市场监督管理部门发现电梯存在严重事故隐患", .condition, "", .duty, "责令电梯使用单位立即停用并对电梯进行全面检查，待事故隐患消除后方可继续使用"⟩
theorem rule_c08b5b96b71b_38 (e : Evidence) :
    (review check_c08b5b96b71b_38 e = .missing ∨ review check_c08b5b96b71b_38 e = .prohibited) ↔
    conflict check_c08b5b96b71b_38 e := conflict_iff check_c08b5b96b71b_38 e
example : tests check_c08b5b96b71b_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
