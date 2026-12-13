import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第二十条（节选）　停车场经营者、管理者应当遵守下列规定：（一）在停车场出入口的显著位置设置统一的停车场标志和信息公示牌，信息公示牌载明经营者名称、服务项目、收费依据、停车场备案编号、收费标准和监督电话；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9fa9361329b2_20 : Rule :=
  ⟨"停车场经营者、管理者应当遵守下列规定", .duty, ["在停车场出入口的显著位置设置统一的停车场标志和信息公示牌，信息公示牌载明经营者名称、服务项目、收费依据、停车场备案编号、收费标准和监督电话"]⟩
theorem rule_9fa9361329b2_20 (e : Evidence) :
    review check_9fa9361329b2_20 1 e = positive check_9fa9361329b2_20.mode ↔
    e.scope check_9fa9361329b2_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9fa9361329b2_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9fa9361329b2_20 1 e
set_option maxRecDepth 4096 in
example : tests check_9fa9361329b2_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9fa9361329b2_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
