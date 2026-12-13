import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第六条（节选）　志愿者组织的职责：（一）负责志愿者的招募、注册、培训、考核等管理工作；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_141abe6d9494_6 : Rule :=
  ⟨"志愿者组织的职责", .includeItem, ["负责志愿者的招募、注册、培训、考核等管理工作"]⟩
theorem rule_141abe6d9494_6 (e : Evidence) :
    review check_141abe6d9494_6 1 e = positive check_141abe6d9494_6.mode ↔
    e.scope check_141abe6d9494_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_141abe6d9494_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_141abe6d9494_6 1 e
set_option maxRecDepth 4096 in
example : tests check_141abe6d9494_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_141abe6d9494_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十四条（节选）　志愿者享有以下权利：（一）获得志愿服务的真实、准确、完整的信息；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_141abe6d9494_14 : Rule :=
  ⟨"志愿者享有以下权利", .includeItem, ["获得志愿服务的真实、准确、完整的信息"]⟩
theorem rule_141abe6d9494_14 (e : Evidence) :
    review check_141abe6d9494_14 1 e = positive check_141abe6d9494_14.mode ↔
    e.scope check_141abe6d9494_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_141abe6d9494_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_141abe6d9494_14 1 e
set_option maxRecDepth 4096 in
example : tests check_141abe6d9494_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_141abe6d9494_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第三条（节选）　木卡姆艺术保护对象为：（一）木卡姆文学、音乐、舞蹈艺术；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_76852e1327f0_3 : Rule :=
  ⟨"木卡姆艺术保护对象为", .includeItem, ["木卡姆文学、音乐、舞蹈艺术"]⟩
theorem rule_76852e1327f0_3 (e : Evidence) :
    review check_76852e1327f0_3 1 e = positive check_76852e1327f0_3.mode ↔
    e.scope check_76852e1327f0_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76852e1327f0_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_76852e1327f0_3 1 e
set_option maxRecDepth 4096 in
example : tests check_76852e1327f0_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_76852e1327f0_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
