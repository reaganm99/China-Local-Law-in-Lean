import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第二十五条（节选）　携带未在本市行政区域内登记的犬只进入本市行政区域的，应当持有效的犬只免疫证，遵守养犬管理规定。
条件与规范方向核对
-/
def check_43cdc5e12ee2_25 : Rule :=
  ⟨"携带未在本市行政区域内登记的犬只进入本市行政区域", .condition, "", .duty, "持有效的犬只免疫证，遵守养犬管理规定"⟩
theorem rule_43cdc5e12ee2_25 (e : Evidence) :
    (review check_43cdc5e12ee2_25 e = .missing ∨ review check_43cdc5e12ee2_25 e = .prohibited) ↔
    conflict check_43cdc5e12ee2_25 e := conflict_iff check_43cdc5e12ee2_25 e
example : tests check_43cdc5e12ee2_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十五条（节选）　受送达人下落不明，或者其他方式无法送达的，应当采用公告方式送达。
条件与规范方向核对
-/
def check_4f39c0c07268_15 : Rule :=
  ⟨"受送达人下落不明，或者其他方式无法送达", .condition, "", .duty, "采用公告方式送达"⟩
theorem rule_4f39c0c07268_15 (e : Evidence) :
    (review check_4f39c0c07268_15 e = .missing ∨ review check_4f39c0c07268_15 e = .prohibited) ↔
    conflict check_4f39c0c07268_15 e := conflict_iff check_4f39c0c07268_15 e
example : tests check_4f39c0c07268_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
