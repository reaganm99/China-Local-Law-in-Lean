import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三条（节选）　代表享有下列权利：\（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b2b4f1052571_3 : Rule :=
  ⟨"代表享有下列权利：", .right, ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；"]⟩
theorem rule_b2b4f1052571_3 (e : Evidence) :
    review check_b2b4f1052571_3 1 e = positive check_b2b4f1052571_3.mode ↔
    e.scope check_b2b4f1052571_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2b4f1052571_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b2b4f1052571_3 1 e
set_option maxRecDepth 4096 in
example : tests check_b2b4f1052571_3 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b2b4f1052571_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四条（节选）　代表应当履行下列义务：\（一）模范遵守宪法、法律和法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法、法律和法规的实施；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b2b4f1052571_4 : Rule :=
  ⟨"代表应当履行下列义务：", .duty, ["模范遵守宪法、法律和法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法、法律和法规的实施；"]⟩
theorem rule_b2b4f1052571_4 (e : Evidence) :
    review check_b2b4f1052571_4 1 e = positive check_b2b4f1052571_4.mode ↔
    e.scope check_b2b4f1052571_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2b4f1052571_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b2b4f1052571_4 1 e
set_option maxRecDepth 4096 in
example : tests check_b2b4f1052571_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b2b4f1052571_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四十六条（节选）　代表有下列情形之一的，其代表资格终止：\（一）迁出或者调离本行政区域的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b2b4f1052571_46 : Rule :=
  ⟨"代表有下列情形之一的，其代表资格终止：", .includeItem, ["迁出或者调离本行政区域的；"]⟩
theorem rule_b2b4f1052571_46 (e : Evidence) :
    review check_b2b4f1052571_46 1 e = positive check_b2b4f1052571_46.mode ↔
    e.scope check_b2b4f1052571_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2b4f1052571_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b2b4f1052571_46 1 e
set_option maxRecDepth 4096 in
example : tests check_b2b4f1052571_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b2b4f1052571_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十一条（节选）　有下列情形之一，主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人。（一）在交通高峰时间内举行的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a67d45cffd37_11 : Rule :=
  ⟨"有下列情形之一，主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人。", .includeItem, ["在交通高峰时间内举行的；"]⟩
theorem rule_a67d45cffd37_11 (e : Evidence) :
    review check_a67d45cffd37_11 1 e = positive check_a67d45cffd37_11.mode ↔
    e.scope check_a67d45cffd37_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a67d45cffd37_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a67d45cffd37_11 1 e
set_option maxRecDepth 4096 in
example : tests check_a67d45cffd37_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a67d45cffd37_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
