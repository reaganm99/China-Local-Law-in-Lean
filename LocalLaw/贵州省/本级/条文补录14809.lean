import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第五十一条（节选）　读者违反第四十条第二项规定，损毁、丢失文献信息和设施设备的，应当依法赔偿。
条件与规范方向核对
-/
def check_3b1abaed1961_51 : Rule :=
  ⟨"读者违反第四十条第二项规定，损毁、丢失文献信息和设施设备", .condition, "", .duty, "依法赔偿"⟩
theorem rule_3b1abaed1961_51 (e : Evidence) :
    (review check_3b1abaed1961_51 e = .missing ∨ review check_3b1abaed1961_51 e = .prohibited) ↔
    conflict check_3b1abaed1961_51 e := conflict_iff check_3b1abaed1961_51 e
example : tests check_3b1abaed1961_51 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
