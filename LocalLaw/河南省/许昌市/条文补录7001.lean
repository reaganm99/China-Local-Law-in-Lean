import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第二十九条（节选）　城镇污水集中处理设施维护运营单位向水系排水时，水体水质必须达到国家和地方规定的水污染物排放标准。
事项发生阶段核对
-/
def check_27ec65d568d8_29 : Rule :=
  ⟨"城镇污水集中处理设施维护运营单位向水系排水", .during, "水体水质", .duty, "达到国家和地方规定的水污染物排放标准"⟩
theorem rule_27ec65d568d8_29 (e : Evidence) :
    (review check_27ec65d568d8_29 e = .missing ∨ review check_27ec65d568d8_29 e = .prohibited) ↔
    conflict check_27ec65d568d8_29 e := conflict_iff check_27ec65d568d8_29 e
example : tests check_27ec65d568d8_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
