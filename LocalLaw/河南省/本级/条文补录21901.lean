import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第六条（节选）　经营者不得假冒他人的注册商标：（一）未经注册商标所有人许可，在同一种商品或者类似商品上使用与其注册商标相同或近似的商标；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3f887d66067d_6 : Rule :=
  ⟨"经营者不得假冒他人的注册商标", .includeItem, ["未经注册商标所有人许可，在同一种商品或者类似商品上使用与其注册商标相同或近似的商标"]⟩
theorem rule_3f887d66067d_6 (e : Evidence) :
    review check_3f887d66067d_6 1 e = positive check_3f887d66067d_6.mode ↔
    e.scope check_3f887d66067d_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f887d66067d_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3f887d66067d_6 1 e
set_option maxRecDepth 4096 in
example : tests check_3f887d66067d_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3f887d66067d_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十五条（节选）　被判处拘役、受拘留处罚的人，也可以在选举日回原选区参加选举：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e172c3ca7463_45 : Rule :=
  ⟨"被判处拘役、受拘留处罚的人，也可以在选举日回原选区参加选举", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_e172c3ca7463_45 (e : Evidence) :
    review check_e172c3ca7463_45 1 e = positive check_e172c3ca7463_45.mode ↔
    e.scope check_e172c3ca7463_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e172c3ca7463_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e172c3ca7463_45 1 e
set_option maxRecDepth 4096 in
example : tests check_e172c3ca7463_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e172c3ca7463_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
