import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十五条（节选）　经妥善保护，市（县）历史文化名村达到国家或者省历史文化名村申报条件的，应当按照有关规定及时申报。
条件与规范方向核对
-/
def check_3fcc33cad437_15 : Rule :=
  ⟨"经妥善保护，市（县）历史文化名村达到国家或者省历史文化名村申报条件", .condition, "", .duty, "按照有关规定及时申报"⟩
theorem rule_3fcc33cad437_15 (e : Evidence) :
    (review check_3fcc33cad437_15 e = .missing ∨ review check_3fcc33cad437_15 e = .prohibited) ↔
    conflict check_3fcc33cad437_15 e := conflict_iff check_3fcc33cad437_15 e
example : tests check_3fcc33cad437_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
