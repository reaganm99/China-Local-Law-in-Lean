import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十五条（节选）　在共用供热设施保护范围内，任何单位和个人不得从事下列危害共用供热设施安全的活动：（一）建设建筑物、构筑物或者堆放物料；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0ce0f903c0b2_35 : Rule :=
  ⟨"在共用供热设施保护范围内，任何单位和个人不得从事下列危害共用供热设施安全的活动：", .ban, ["建设建筑物、构筑物或者堆放物料；"]⟩
theorem rule_0ce0f903c0b2_35 (e : Evidence) :
    review check_0ce0f903c0b2_35 1 e = positive check_0ce0f903c0b2_35.mode ↔
    e.scope check_0ce0f903c0b2_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ce0f903c0b2_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0ce0f903c0b2_35 1 e
set_option maxRecDepth 4096 in
example : tests check_0ce0f903c0b2_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0ce0f903c0b2_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十三条（节选）　除经市人民政府批准外，下列场所周边距离十米至三百米内，不得举行集会、游行、示威：（一）国宾下榻处；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_630fae7820ff_23 : Rule :=
  ⟨"除经市人民政府批准外，下列场所周边距离十米至三百米内，不得举行集会、游行、示威：", .includeItem, ["国宾下榻处；"]⟩
theorem rule_630fae7820ff_23 (e : Evidence) :
    review check_630fae7820ff_23 1 e = positive check_630fae7820ff_23.mode ↔
    e.scope check_630fae7820ff_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_630fae7820ff_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_630fae7820ff_23 1 e
set_option maxRecDepth 4096 in
example : tests check_630fae7820ff_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_630fae7820ff_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第五十二条（节选）　食品小作坊不得生产加工食品添加剂和下列食品：（一）乳制品、罐头制品、肉制品（传统食品除外）等国家和本市禁止食品小作坊生产的食品；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_19272fb95564_52 : Rule :=
  ⟨"食品小作坊不得生产加工食品添加剂和下列食品：", .ban, ["乳制品、罐头制品、肉制品（传统食品除外）等国家和本市禁止食品小作坊生产的食品；"]⟩
theorem rule_19272fb95564_52 (e : Evidence) :
    review check_19272fb95564_52 1 e = positive check_19272fb95564_52.mode ↔
    e.scope check_19272fb95564_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_19272fb95564_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_19272fb95564_52 1 e
set_option maxRecDepth 4096 in
example : tests check_19272fb95564_52 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_19272fb95564_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
