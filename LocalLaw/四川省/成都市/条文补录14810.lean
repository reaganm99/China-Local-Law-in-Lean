import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第三十一条（节选）　违反本条例规定，盗窃、故意损毁树木或者毁坏园林绿地的，应当依法赔偿所造成的损失。
条件与规范方向核对
-/
def check_09c8087cfe6e_31 : Rule :=
  ⟨"违反本条例规定，盗窃、故意损毁树木或者毁坏园林绿地", .condition, "", .duty, "依法赔偿所造成的损失"⟩
theorem rule_09c8087cfe6e_31 (e : Evidence) :
    (review check_09c8087cfe6e_31 e = .missing ∨ review check_09c8087cfe6e_31 e = .prohibited) ↔
    conflict check_09c8087cfe6e_31 e := conflict_iff check_09c8087cfe6e_31 e
example : tests check_09c8087cfe6e_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
