import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第八条（节选）　市和县（市、区）人民政府应当依托本市特色资源，推进建设公园城市、幸福成都文商旅体多业融合发展城市品牌：（一）大熊猫等为代表的自然生态品牌；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_81eb5e09953f_8 : Rule :=
  ⟨"市和县（市、区）人民政府应当依托本市特色资源，推进建设公园城市、幸福成都文商旅体多业融合发展城市品牌", .duty, ["大熊猫等为代表的自然生态品牌"]⟩
theorem rule_81eb5e09953f_8 (e : Evidence) :
    review check_81eb5e09953f_8 1 e = positive check_81eb5e09953f_8.mode ↔
    e.scope check_81eb5e09953f_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_81eb5e09953f_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_81eb5e09953f_8 1 e
set_option maxRecDepth 4096 in
example : tests check_81eb5e09953f_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_81eb5e09953f_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
