import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第八条（节选）　公民应当维护公共环境卫生秩序，遵守下列文明行为规范：（一）爱护市容环境，不随地吐痰、便溺，不违规张贴、涂写广告或者随意刻画，不乱扔果皮、包装物、纸屑、烟头、口香糖、电池等废弃物；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f4bd6b296c9f_8 : Rule :=
  ⟨"公民应当维护公共环境卫生秩序，遵守下列文明行为规范", .duty, ["爱护市容环境，不随地吐痰、便溺，不违规张贴、涂写广告或者随意刻画，不乱扔果皮、包装物、纸屑、烟头、口香糖、电池等废弃物"]⟩
theorem rule_f4bd6b296c9f_8 (e : Evidence) :
    review check_f4bd6b296c9f_8 1 e = positive check_f4bd6b296c9f_8.mode ↔
    e.scope check_f4bd6b296c9f_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4bd6b296c9f_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f4bd6b296c9f_8 1 e
set_option maxRecDepth 4096 in
example : tests check_f4bd6b296c9f_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f4bd6b296c9f_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十二条（节选）　医患双方应当维护医疗秩序，遵守下列文明行为规范：（一）患者及陪同人员文明就医，遵守有关诊疗规定，听从医疗机构工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f4bd6b296c9f_12 : Rule :=
  ⟨"医患双方应当维护医疗秩序，遵守下列文明行为规范", .duty, ["患者及陪同人员文明就医，遵守有关诊疗规定，听从医疗机构工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静"]⟩
theorem rule_f4bd6b296c9f_12 (e : Evidence) :
    review check_f4bd6b296c9f_12 1 e = positive check_f4bd6b296c9f_12.mode ↔
    e.scope check_f4bd6b296c9f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4bd6b296c9f_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f4bd6b296c9f_12 1 e
set_option maxRecDepth 4096 in
example : tests check_f4bd6b296c9f_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f4bd6b296c9f_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十八条（节选）　倡导公民弘扬社会风尚，实施下列文明行为规范：（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f4bd6b296c9f_18 : Rule :=
  ⟨"倡导公民弘扬社会风尚，实施下列文明行为规范", .support, ["见义勇为，参加抢险救灾救人，依法制止违法犯罪行为"]⟩
theorem rule_f4bd6b296c9f_18 (e : Evidence) :
    review check_f4bd6b296c9f_18 1 e = positive check_f4bd6b296c9f_18.mode ↔
    e.scope check_f4bd6b296c9f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4bd6b296c9f_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f4bd6b296c9f_18 1 e
set_option maxRecDepth 4096 in
example : tests check_f4bd6b296c9f_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f4bd6b296c9f_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第二十二条（节选）　市、区人民政府应当科学规划、完善公共设施，加强日常管理，为践行文明行为提供保障：（一）在居住区、医院、学校、景区、商业集聚区等停车设施供给不足的周边区域，增建公共停车设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f4bd6b296c9f_22 : Rule :=
  ⟨"市、区人民政府应当科学规划、完善公共设施，加强日常管理，为践行文明行为提供保障", .includeItem, ["在居住区、医院、学校、景区、商业集聚区等停车设施供给不足的周边区域，增建公共停车设施"]⟩
theorem rule_f4bd6b296c9f_22 (e : Evidence) :
    review check_f4bd6b296c9f_22 1 e = positive check_f4bd6b296c9f_22.mode ↔
    e.scope check_f4bd6b296c9f_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4bd6b296c9f_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f4bd6b296c9f_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f4bd6b296c9f_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f4bd6b296c9f_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
