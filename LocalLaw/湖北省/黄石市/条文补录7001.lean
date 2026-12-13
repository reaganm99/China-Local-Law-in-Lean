import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二十六条（节选）　依据本条例第二十三条、第二十四条规定开展房屋安全鉴定的，房屋安全鉴定机构应当将鉴定报告报市、县（市）房地产行政主管部门备案。
条件与规范方向核对
-/
def check_706422380809_26 : Rule :=
  ⟨"依据本条例第二十三条、第二十四条规定开展房屋安全鉴定", .condition, "房屋安全鉴定机构", .duty, "将鉴定报告报市、县（市）房地产行政主管部门备案"⟩
theorem rule_706422380809_26 (e : Evidence) :
    (review check_706422380809_26 e = .missing ∨ review check_706422380809_26 e = .prohibited) ↔
    conflict check_706422380809_26 e := conflict_iff check_706422380809_26 e
example : tests check_706422380809_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
