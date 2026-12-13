import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第十条（节选）　已建成住宅区未划分物业管理区域或者需要变更物业管理区域的，应当由县（区）住房和城乡建设主管部门会同乡（镇）人民政府或者街道办事处征求业主意见，经业主共同决定后予以划分或者变更并公告。
条件与规范方向核对
-/
def check_376494846322_10 : Rule :=
  ⟨"已建成住宅区未划分物业管理区域或者需要变更物业管理区域", .condition, "", .duty, "由县（区）住房和城乡建设主管部门会同乡（镇）人民政府或者街道办事处征求业主意见，经业主共同决定后予以划分或者变更并公告"⟩
theorem rule_376494846322_10 (e : Evidence) :
    (review check_376494846322_10 e = .missing ∨ review check_376494846322_10 e = .prohibited) ↔
    conflict check_376494846322_10 e := conflict_iff check_376494846322_10 e
example : tests check_376494846322_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
