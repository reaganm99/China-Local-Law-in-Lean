import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二十一条（节选）　在河道、淀泊、水库管理范围内，禁止下列活动：（一）修建围堤、挑水坝、卡水桥涵、阻水路、阻水渠等妨碍行洪的建筑物、构筑物；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b1dc87ef592f_21 : Rule :=
  ⟨"在河道、淀泊、水库管理范围内，禁止下列活动", .includeItem, ["修建围堤、挑水坝、卡水桥涵、阻水路、阻水渠等妨碍行洪的建筑物、构筑物"]⟩
theorem rule_b1dc87ef592f_21 (e : Evidence) :
    review check_b1dc87ef592f_21 1 e = positive check_b1dc87ef592f_21.mode ↔
    e.scope check_b1dc87ef592f_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1dc87ef592f_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b1dc87ef592f_21 1 e
set_option maxRecDepth 4096 in
example : tests check_b1dc87ef592f_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b1dc87ef592f_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
