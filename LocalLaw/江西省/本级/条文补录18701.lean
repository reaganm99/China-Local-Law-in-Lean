import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第三十一条（节选）　农业生产者使用农业投入品时，应当采取下列措施保护农业生态环境：（一）使用高效、低毒、低残留农药和生物农药，减量使用植物生长调节剂、除草剂；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9daca2d18a89_31 : Rule :=
  ⟨"农业生产者使用农业投入品时，应当采取下列措施保护农业生态环境：", .duty, ["使用高效、低毒、低残留农药和生物农药，减量使用植物生长调节剂、除草剂；"]⟩
theorem rule_9daca2d18a89_31 (e : Evidence) :
    review check_9daca2d18a89_31 1 e = positive check_9daca2d18a89_31.mode ↔
    e.scope check_9daca2d18a89_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9daca2d18a89_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9daca2d18a89_31 1 e
set_option maxRecDepth 4096 in
example : tests check_9daca2d18a89_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9daca2d18a89_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第三条（节选）　本条例所称资源综合利用是指：(一)在矿产资源开采过程中对共生矿、伴生矿进行综合开发和合理利用，对尾矿的再次开发利用；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2df9c29578e6_3 : Rule :=
  ⟨"本条例所称资源综合利用是指：", .includeItem, ["在矿产资源开采过程中对共生矿、伴生矿进行综合开发和合理利用，对尾矿的再次开发利用；"]⟩
theorem rule_2df9c29578e6_3 (e : Evidence) :
    review check_2df9c29578e6_3 1 e = positive check_2df9c29578e6_3.mode ↔
    e.scope check_2df9c29578e6_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2df9c29578e6_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2df9c29578e6_3 1 e
set_option maxRecDepth 4096 in
example : tests check_2df9c29578e6_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2df9c29578e6_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
