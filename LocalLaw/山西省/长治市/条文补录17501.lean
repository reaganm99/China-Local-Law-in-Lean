import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十二条（节选）　漳河流域河湖管理范围和水利工程管理与保护范围内的水域和土地利用，应当符合行洪、输水、滩涂开发的要求，并采取以下保护措施：（一）建设项目、农用地等占用河湖管理范围内的河道、滩涂的，应当限期退出；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4f8107887d8_32 : Rule :=
  ⟨"漳河流域河湖管理范围和水利工程管理与保护范围内的水域和土地利用，应当符合行洪、输水、滩涂开发的要求，并采取以下保护措施", .duty, ["建设项目、农用地等占用河湖管理范围内的河道、滩涂的，应当限期退出"]⟩
theorem rule_c4f8107887d8_32 (e : Evidence) :
    review check_c4f8107887d8_32 1 e = positive check_c4f8107887d8_32.mode ↔
    e.scope check_c4f8107887d8_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4f8107887d8_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4f8107887d8_32 1 e
set_option maxRecDepth 4096 in
example : tests check_c4f8107887d8_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4f8107887d8_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第六十条（节选）　本条例下列用语的含义：（一）可回收物，是指生活中产生的未污染的适宜回收的可循环利用的物质，包括废纸、废塑料、废玻璃、废金属、废包装物、废旧纺织物、废弃电器电子产品等。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_49cfae28f287_60 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["可回收物，是指生活中产生的未污染的适宜回收的可循环利用的物质，包括废纸、废塑料、废玻璃、废金属、废包装物、废旧纺织物、废弃电器电子产品等"]⟩
theorem rule_49cfae28f287_60 (e : Evidence) :
    review check_49cfae28f287_60 1 e = positive check_49cfae28f287_60.mode ↔
    e.scope check_49cfae28f287_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_49cfae28f287_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_49cfae28f287_60 1 e
set_option maxRecDepth 4096 in
example : tests check_49cfae28f287_60 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_49cfae28f287_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
