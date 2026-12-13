import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第十三条（节选）　保护名录内具有重要价值的红色资源，尚未核定公布为文物保护单位或者尚未认定为珍贵文物的，市、县级人民政府应当根据其历史、艺术、科学价值，依法启动相关认定程序。
条件与规范方向核对
-/
def check_dc5c40e35aa3_13 : Rule :=
  ⟨"保护名录内具有重要价值的红色资源，尚未核定公布为文物保护单位或者尚未认定为珍贵文物", .condition, "市、县级人民政府", .duty, "根据其历史、艺术、科学价值，依法启动相关认定程序"⟩
theorem rule_dc5c40e35aa3_13 (e : Evidence) :
    (review check_dc5c40e35aa3_13 e = .missing ∨ review check_dc5c40e35aa3_13 e = .prohibited) ↔
    conflict check_dc5c40e35aa3_13 e := conflict_iff check_dc5c40e35aa3_13 e
example : tests check_dc5c40e35aa3_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
