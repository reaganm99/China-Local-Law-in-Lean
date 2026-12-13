import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第十三条（节选）　申请办理出租汽车驾驶员从业资格证，应当向县（区）交通运输主管部门提出，并符合下列条件：（一）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f6201bbfb285_13 : Rule :=
  ⟨"申请办理出租汽车驾驶员从业资格证，应当向县（区）交通运输主管部门提出，并符合下列条件", .duty, ["取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历"]⟩
theorem rule_f6201bbfb285_13 (e : Evidence) :
    review check_f6201bbfb285_13 1 e = positive check_f6201bbfb285_13.mode ↔
    e.scope check_f6201bbfb285_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f6201bbfb285_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f6201bbfb285_13 1 e
set_option maxRecDepth 4096 in
example : tests check_f6201bbfb285_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f6201bbfb285_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第四十二条（节选）　电梯使用单位有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款:（一）违反本条例第十九条第二款规定，未按要求移交电梯相关资料的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c08b5b96b71b_42 : Rule :=
  ⟨"电梯使用单位有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款", .includeItem, ["违反本条例第十九条第二款规定，未按要求移交电梯相关资料的"]⟩
theorem rule_c08b5b96b71b_42 (e : Evidence) :
    review check_c08b5b96b71b_42 1 e = positive check_c08b5b96b71b_42.mode ↔
    e.scope check_c08b5b96b71b_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c08b5b96b71b_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c08b5b96b71b_42 1 e
set_option maxRecDepth 4096 in
example : tests check_c08b5b96b71b_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c08b5b96b71b_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
