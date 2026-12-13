import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十二条（节选）　确需变更的，应当经原批准机关审查同意。
条件与规范方向核对
-/
def check_d947b7882b46_32 : Rule :=
  ⟨"确需变更", .condition, "", .duty, "经原批准机关审查同意"⟩
theorem rule_d947b7882b46_32 (e : Evidence) :
    (review check_d947b7882b46_32 e = .missing ∨ review check_d947b7882b46_32 e = .prohibited) ↔
    conflict check_d947b7882b46_32 e := conflict_iff check_d947b7882b46_32 e
example : tests check_d947b7882b46_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
