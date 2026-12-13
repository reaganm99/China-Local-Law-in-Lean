import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第二十六条（节选）　地下部分作为商业等经营用途的，其建筑面积应当计入地上总建筑面积计算基数。
条件与规范方向核对
-/
def check_4b20664d0edc_26 : Rule :=
  ⟨"地下部分作为商业等经营用途", .condition, "其建筑面积", .duty, "计入地上总建筑面积计算基数"⟩
theorem rule_4b20664d0edc_26 (e : Evidence) :
    (review check_4b20664d0edc_26 e = .missing ∨ review check_4b20664d0edc_26 e = .prohibited) ↔
    conflict check_4b20664d0edc_26 e := conflict_iff check_4b20664d0edc_26 e
example : tests check_4b20664d0edc_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
