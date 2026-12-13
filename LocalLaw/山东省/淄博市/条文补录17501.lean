import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十七条（节选）　卫生健康、民政等部门应当按照职责积极推动医养结合服务发展，促进医疗服务向居家社区延伸：（一）开展家庭医生签约服务，提供常见病、慢性病和多发病的防治、医疗、护理、用药指导等服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_027ede070cb1_27 : Rule :=
  ⟨"卫生健康、民政等部门应当按照职责积极推动医养结合服务发展，促进医疗服务向居家社区延伸", .includeItem, ["开展家庭医生签约服务，提供常见病、慢性病和多发病的防治、医疗、护理、用药指导等服务"]⟩
theorem rule_027ede070cb1_27 (e : Evidence) :
    review check_027ede070cb1_27 1 e = positive check_027ede070cb1_27.mode ↔
    e.scope check_027ede070cb1_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_027ede070cb1_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_027ede070cb1_27 1 e
set_option maxRecDepth 4096 in
example : tests check_027ede070cb1_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_027ede070cb1_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十二条（节选）　市、区县人民政府有关部门应当履行下列消防安全工作职责:（一）规划部门应当配合公安机关消防机构做好消防规划的编制工作；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7e20130375a1_12 : Rule :=
  ⟨"市、区县人民政府有关部门应当履行下列消防安全工作职责", .duty, ["规划部门应当配合公安机关消防机构做好消防规划的编制工作"]⟩
theorem rule_7e20130375a1_12 (e : Evidence) :
    review check_7e20130375a1_12 1 e = positive check_7e20130375a1_12.mode ↔
    e.scope check_7e20130375a1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e20130375a1_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7e20130375a1_12 1 e
set_option maxRecDepth 4096 in
example : tests check_7e20130375a1_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7e20130375a1_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十六条（节选）　机关、团体、企业、事业等单位应当履行下列消防安全职责:（一）落实消防安全责任制，制定本单位的消防安全制度；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7e20130375a1_16 : Rule :=
  ⟨"机关、团体、企业、事业等单位应当履行下列消防安全职责", .duty, ["落实消防安全责任制，制定本单位的消防安全制度"]⟩
theorem rule_7e20130375a1_16 (e : Evidence) :
    review check_7e20130375a1_16 1 e = positive check_7e20130375a1_16.mode ↔
    e.scope check_7e20130375a1_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e20130375a1_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7e20130375a1_16 1 e
set_option maxRecDepth 4096 in
example : tests check_7e20130375a1_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7e20130375a1_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第三十四条（节选）　人员密集场所应当遵守下列规定:（一）室内装修、装饰，应当按照消防技术标准的规定使用不燃、难燃材料；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7e20130375a1_34 : Rule :=
  ⟨"人员密集场所应当遵守下列规定", .duty, ["室内装修、装饰，应当按照消防技术标准的规定使用不燃、难燃材料"]⟩
theorem rule_7e20130375a1_34 (e : Evidence) :
    review check_7e20130375a1_34 1 e = positive check_7e20130375a1_34.mode ↔
    e.scope check_7e20130375a1_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e20130375a1_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7e20130375a1_34 1 e
set_option maxRecDepth 4096 in
example : tests check_7e20130375a1_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7e20130375a1_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第十二条（节选）　具备下列条件的医疗机构，可以将其纳入院前医疗急救网络：（一）设有急诊科，并按照标准配备具有医疗急救专业知识和技能的执业医师、执业护士；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a3808cc90842_12 : Rule :=
  ⟨"具备下列条件的医疗机构，可以将其纳入院前医疗急救网络", .includeItem, ["设有急诊科，并按照标准配备具有医疗急救专业知识和技能的执业医师、执业护士"]⟩
theorem rule_a3808cc90842_12 (e : Evidence) :
    review check_a3808cc90842_12 1 e = positive check_a3808cc90842_12.mode ↔
    e.scope check_a3808cc90842_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3808cc90842_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a3808cc90842_12 1 e
set_option maxRecDepth 4096 in
example : tests check_a3808cc90842_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a3808cc90842_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
