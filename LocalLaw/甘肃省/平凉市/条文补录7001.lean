import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第三十八条（节选）　犬只死亡的，养犬人应当将犬只尸体送往犬只留检所进行无害化处理。
条件与规范方向核对
-/
def check_30107d6f4044_38 : Rule :=
  ⟨"犬只死亡", .condition, "养犬人", .duty, "将犬只尸体送往犬只留检所进行无害化处理"⟩
theorem rule_30107d6f4044_38 (e : Evidence) :
    (review check_30107d6f4044_38 e = .missing ∨ review check_30107d6f4044_38 e = .prohibited) ↔
    conflict check_30107d6f4044_38 e := conflict_iff check_30107d6f4044_38 e
example : tests check_30107d6f4044_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第二十条（节选）　新建物业交付使用前，建设单位和前期物业服务人应当进行物业承接现场查验，包括物业共有部位、共有设施设备等。
事项发生阶段核对
-/
def check_a9ee6ca36ba4_20 : Rule :=
  ⟨"新建物业交付使用", .before, "建设单位和前期物业服务人", .duty, "进行物业承接现场查验，包括物业共有部位、共有设施设备等"⟩
theorem rule_a9ee6ca36ba4_20 (e : Evidence) :
    (review check_a9ee6ca36ba4_20 e = .missing ∨ review check_a9ee6ca36ba4_20 e = .prohibited) ↔
    conflict check_a9ee6ca36ba4_20 e := conflict_iff check_a9ee6ca36ba4_20 e
example : tests check_a9ee6ca36ba4_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
