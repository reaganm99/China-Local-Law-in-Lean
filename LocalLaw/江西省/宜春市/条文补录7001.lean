import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第三十条（节选）　业主委员会不依法履行职权，损害业主权益的，街道办事处、乡镇人民政府应当指导、组织召开业主大会临时会议，重新选举业主委员会。
条件与规范方向核对
-/
def check_a7d2d527fada_30 : Rule :=
  ⟨"业主委员会不依法履行职权，损害业主权益", .condition, "街道办事处、乡镇人民政府", .duty, "指导、组织召开业主大会临时会议，重新选举业主委员会"⟩
theorem rule_a7d2d527fada_30 (e : Evidence) :
    (review check_a7d2d527fada_30 e = .missing ∨ review check_a7d2d527fada_30 e = .prohibited) ↔
    conflict check_a7d2d527fada_30 e := conflict_iff check_a7d2d527fada_30 e
example : tests check_a7d2d527fada_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
