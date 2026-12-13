import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十二条（节选）　因特殊情况不能避开不可移动红色资源的，建设单位应当事先确定保护措施，实施原址保护；
条件与规范方向核对
-/
def check_4524668c2df9_22 : Rule :=
  ⟨"因特殊情况不能避开不可移动红色资源", .condition, "建设单位", .duty, "事先确定保护措施，实施原址保护"⟩
theorem rule_4524668c2df9_22 (e : Evidence) :
    (review check_4524668c2df9_22 e = .missing ∨ review check_4524668c2df9_22 e = .prohibited) ↔
    conflict check_4524668c2df9_22 e := conflict_iff check_4524668c2df9_22 e
example : tests check_4524668c2df9_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
