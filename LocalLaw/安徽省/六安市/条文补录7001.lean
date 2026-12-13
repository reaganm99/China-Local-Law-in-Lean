import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第八条（节选）　物业服务企业是电梯使用单位的，物业费中的电梯运行维护费用应当专款专用。
条件与规范方向核对
-/
def check_20a50979c7ae_8 : Rule :=
  ⟨"物业服务企业是电梯使用单位", .condition, "物业费中的电梯运行维护费用", .duty, "专款专用"⟩
theorem rule_20a50979c7ae_8 (e : Evidence) :
    (review check_20a50979c7ae_8 e = .missing ∨ review check_20a50979c7ae_8 e = .prohibited) ↔
    conflict check_20a50979c7ae_8 e := conflict_iff check_20a50979c7ae_8 e
example : tests check_20a50979c7ae_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
