import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第三十条（节选）　在统万城遗址保护区划内拍摄影视作品或者举办大型活动的，拍摄单位或者举办者应当征得统万城遗址保护管理机构同意，并签署协议，明确文物保护措施和责任。
条件与规范方向核对
-/
def check_e57a31b82af3_30 : Rule :=
  ⟨"在统万城遗址保护区划内拍摄影视作品或者举办大型活动", .condition, "拍摄单位或者举办者", .duty, "征得统万城遗址保护管理机构同意，并签署协议，明确文物保护措施和责任"⟩
theorem rule_e57a31b82af3_30 (e : Evidence) :
    (review check_e57a31b82af3_30 e = .missing ∨ review check_e57a31b82af3_30 e = .prohibited) ↔
    conflict check_e57a31b82af3_30 e := conflict_iff check_e57a31b82af3_30 e
example : tests check_e57a31b82af3_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
