import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十五条（节选）　长城所在地县（市、区）人民政府对下列已有的破坏长城墙体结构、损毁长城景观风貌、危害长城安全的情形，依法通过治理恢复原状：（一）在长城墙体上打洞居住、饲养牲畜、储藏货物的；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b2f38f12b7e2_15 : Rule :=
  ⟨"长城所在地县（市、区）人民政府对下列已有的破坏长城墙体结构、损毁长城景观风貌、危害长城安全的情形，依法通过治理恢复原状", .includeItem, ["在长城墙体上打洞居住、饲养牲畜、储藏货物的"]⟩
theorem rule_b2f38f12b7e2_15 (e : Evidence) :
    review check_b2f38f12b7e2_15 1 e = positive check_b2f38f12b7e2_15.mode ↔
    e.scope check_b2f38f12b7e2_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2f38f12b7e2_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b2f38f12b7e2_15 1 e
set_option maxRecDepth 4096 in
example : tests check_b2f38f12b7e2_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b2f38f12b7e2_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
