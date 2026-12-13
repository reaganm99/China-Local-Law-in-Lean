import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第二十条（节选）　依照本条例规定，作出三万元以上罚款决定的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_9c05a0e62d30_20 : Rule :=
  ⟨"依照本条例规定，作出三万元以上罚款决定", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_9c05a0e62d30_20 (e : Evidence) :
    (review check_9c05a0e62d30_20 e = .missing ∨ review check_9c05a0e62d30_20 e = .prohibited) ↔
    conflict check_9c05a0e62d30_20 e := conflict_iff check_9c05a0e62d30_20 e
example : tests check_9c05a0e62d30_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
