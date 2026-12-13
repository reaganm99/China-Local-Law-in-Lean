import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第三十条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_9c8f83b0b965_30 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_9c8f83b0b965_30 (e : Evidence) :
    (review check_9c8f83b0b965_30 e = .missing ∨ review check_9c8f83b0b965_30 e = .prohibited) ↔
    conflict check_9c8f83b0b965_30 e := conflict_iff check_9c8f83b0b965_30 e
example : tests check_9c8f83b0b965_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
