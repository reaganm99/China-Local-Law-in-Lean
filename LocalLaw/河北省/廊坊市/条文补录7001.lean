import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第十五条（节选）　期满需要继续养犬的，养犬人应当在期满前三十日内携带犬只免疫证明、养犬登记证和犬只正面全身照片到养犬登记办理场所办理年检手续。
条件与规范方向核对
-/
def check_c37eababe586_15 : Rule :=
  ⟨"期满需要继续养犬", .condition, "养犬人", .duty, "在期满前三十日内携带犬只免疫证明、养犬登记证和犬只正面全身照片到养犬登记办理场所办理年检手续"⟩
theorem rule_c37eababe586_15 (e : Evidence) :
    (review check_c37eababe586_15 e = .missing ∨ review check_c37eababe586_15 e = .prohibited) ↔
    conflict check_c37eababe586_15 e := conflict_iff check_c37eababe586_15 e
example : tests check_c37eababe586_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
