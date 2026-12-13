import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第十五条（节选）　逾期仍不召开的，街道办事处（镇人民政府）应当指导业主召开。
条件与规范方向核对
-/
def check_1a4ffbbdf7ea_15 : Rule :=
  ⟨"逾期仍不召开", .condition, "街道办事处（镇人民政府）", .duty, "指导业主召开"⟩
theorem rule_1a4ffbbdf7ea_15 (e : Evidence) :
    (review check_1a4ffbbdf7ea_15 e = .missing ∨ review check_1a4ffbbdf7ea_15 e = .prohibited) ↔
    conflict check_1a4ffbbdf7ea_15 e := conflict_iff check_1a4ffbbdf7ea_15 e
example : tests check_1a4ffbbdf7ea_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
