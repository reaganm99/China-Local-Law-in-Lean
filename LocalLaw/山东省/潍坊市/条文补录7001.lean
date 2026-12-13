import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十条（节选）　入地确有困难的，地上管线及其附属设施应当规范有序，与古城景观、风貌相协调。
条件与规范方向核对
-/
def check_b4d17d614b45_20 : Rule :=
  ⟨"入地确有困难", .condition, "地上管线及其附属设施", .duty, "规范有序，与古城景观、风貌相协调"⟩
theorem rule_b4d17d614b45_20 (e : Evidence) :
    (review check_b4d17d614b45_20 e = .missing ∨ review check_b4d17d614b45_20 e = .prohibited) ↔
    conflict check_b4d17d614b45_20 e := conflict_iff check_b4d17d614b45_20 e
example : tests check_b4d17d614b45_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
