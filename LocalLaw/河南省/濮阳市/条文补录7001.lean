import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十九条（节选）　对历史建筑实施原址保护的，建设单位应当事先确定保护措施，报市、县、区人民政府住房城乡建设主管部门会同同级文物主管部门批准。
条件与规范方向核对
-/
def check_453af2a7422d_19 : Rule :=
  ⟨"对历史建筑实施原址保护", .condition, "建设单位", .duty, "事先确定保护措施，报市、县、区人民政府住房城乡建设主管部门会同同级文物主管部门批准"⟩
theorem rule_453af2a7422d_19 (e : Evidence) :
    (review check_453af2a7422d_19 e = .missing ∨ review check_453af2a7422d_19 e = .prohibited) ↔
    conflict check_453af2a7422d_19 e := conflict_iff check_453af2a7422d_19 e
example : tests check_453af2a7422d_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
