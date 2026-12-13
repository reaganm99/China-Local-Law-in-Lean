import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第十七条（节选）　土地权属纠纷的行政裁决书应加盖人民政府的印章并写明：（一）案由、申请请求、双方当事人提出的事实和理由；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b7e614c390f1_17 : Rule :=
  ⟨"土地权属纠纷的行政裁决书应加盖人民政府的印章并写明", .duty, ["案由、申请请求、双方当事人提出的事实和理由"]⟩
theorem rule_b7e614c390f1_17 (e : Evidence) :
    review check_b7e614c390f1_17 1 e = positive check_b7e614c390f1_17.mode ↔
    e.scope check_b7e614c390f1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7e614c390f1_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b7e614c390f1_17 1 e
set_option maxRecDepth 4096 in
example : tests check_b7e614c390f1_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b7e614c390f1_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十二条（节选）　工伤保险基金的构成：（一）用人单位缴纳的工伤保险费；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc79c915c2e6_42 : Rule :=
  ⟨"工伤保险基金的构成", .includeItem, ["用人单位缴纳的工伤保险费"]⟩
theorem rule_bc79c915c2e6_42 (e : Evidence) :
    review check_bc79c915c2e6_42 1 e = positive check_bc79c915c2e6_42.mode ↔
    e.scope check_bc79c915c2e6_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc79c915c2e6_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc79c915c2e6_42 1 e
set_option maxRecDepth 4096 in
example : tests check_bc79c915c2e6_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc79c915c2e6_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
