import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十九条（节选）　因畜牧业发展规划、国土空间规划调整以及划定禁养区、限养区，或者因对污染严重的畜禽养殖密集区域进行综合治理，确需搬迁或者拆除、关闭现有畜禽养殖场所，致使畜禽养殖者遭受经济损失的，市、县（市）区人民政府应当依法予以补偿。
条件与规范方向核对
-/
def check_52fbd9d273eb_29 : Rule :=
  ⟨"因畜牧业发展规划、国土空间规划调整以及划定禁养区、限养区，或者因对污染严重的畜禽养殖密集区域进行综合治理，确需搬迁或者拆除、关闭现有畜禽养殖场所，致使畜禽养殖者遭受经济损失", .condition, "市、县（市）区人民政府", .duty, "依法予以补偿"⟩
theorem rule_52fbd9d273eb_29 (e : Evidence) :
    (review check_52fbd9d273eb_29 e = .missing ∨ review check_52fbd9d273eb_29 e = .prohibited) ↔
    conflict check_52fbd9d273eb_29 e := conflict_iff check_52fbd9d273eb_29 e
example : tests check_52fbd9d273eb_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
