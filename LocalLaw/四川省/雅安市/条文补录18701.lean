import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十三条（节选）　村级河（湖）长巡查过程中发现下列情形之一的应当劝阻，劝阻无效的及时向乡级河长制办公室报告：（一）向水体排放、倾倒、丢弃生活垃圾、畜禽尸体、有毒有害固体废物、废水废渣或者其他废弃物，在水体清洗装贮过油类或者有毒有害污染物的车辆、容器的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8ed7f38ad01a_13 : Rule :=
  ⟨"村级河（湖）长巡查过程中发现下列情形之一的应当劝阻，劝阻无效的及时向乡级河长制办公室报告：", .includeItem, ["向水体排放、倾倒、丢弃生活垃圾、畜禽尸体、有毒有害固体废物、废水废渣或者其他废弃物，在水体清洗装贮过油类或者有毒有害污染物的车辆、容器的；"]⟩
theorem rule_8ed7f38ad01a_13 (e : Evidence) :
    review check_8ed7f38ad01a_13 1 e = positive check_8ed7f38ad01a_13.mode ↔
    e.scope check_8ed7f38ad01a_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8ed7f38ad01a_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8ed7f38ad01a_13 1 e
set_option maxRecDepth 4096 in
example : tests check_8ed7f38ad01a_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8ed7f38ad01a_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
