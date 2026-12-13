import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第二十二条（节选）　市场监督管理部门发现住宅电梯存在重大事故隐患的，应当责令使用单位立即停止使用并进行全面检查，待事故隐患消除后方可继续使用。
条件与规范方向核对
-/
def check_2f5904455293_22 : Rule :=
  ⟨"市场监督管理部门发现住宅电梯存在重大事故隐患", .condition, "", .duty, "责令使用单位立即停止使用并进行全面检查，待事故隐患消除后方可继续使用"⟩
theorem rule_2f5904455293_22 (e : Evidence) :
    (review check_2f5904455293_22 e = .missing ∨ review check_2f5904455293_22 e = .prohibited) ↔
    conflict check_2f5904455293_22 e := conflict_iff check_2f5904455293_22 e
example : tests check_2f5904455293_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
