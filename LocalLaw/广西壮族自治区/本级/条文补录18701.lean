import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十八条（节选）　企业应当向职工公开下列事项，接受职工的民主监督。（一）企业制定的规章制度；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b25e711425e5_38 : Rule :=
  ⟨"企业应当向职工公开下列事项，接受职工的民主监督。", .duty, ["企业制定的规章制度；"]⟩
theorem rule_b25e711425e5_38 (e : Evidence) :
    review check_b25e711425e5_38 1 e = positive check_b25e711425e5_38.mode ↔
    e.scope check_b25e711425e5_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b25e711425e5_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b25e711425e5_38 1 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b25e711425e5_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十八条（节选）　列入土壤污染重点监管单位名录的单位应当履行下列义务：（一）严格控制有毒有害物质排放，并按年度向所在地设区的市人民政府生态环境主管部门报告排放情况；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47c7ed41ecfb_18 : Rule :=
  ⟨"列入土壤污染重点监管单位名录的单位应当履行下列义务：", .duty, ["严格控制有毒有害物质排放，并按年度向所在地设区的市人民政府生态环境主管部门报告排放情况；"]⟩
theorem rule_47c7ed41ecfb_18 (e : Evidence) :
    review check_47c7ed41ecfb_18 1 e = positive check_47c7ed41ecfb_18.mode ↔
    e.scope check_47c7ed41ecfb_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47c7ed41ecfb_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47c7ed41ecfb_18 1 e
set_option maxRecDepth 4096 in
example : tests check_47c7ed41ecfb_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47c7ed41ecfb_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十三条（节选）　从事乡镇客运渡船运输经营活动的，应当符合下列要求：（一）船舶经依法登记、检验合格并保持安全适航状态；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_df6a4cf76645_13 : Rule :=
  ⟨"从事乡镇客运渡船运输经营活动的，应当符合下列要求：", .duty, ["船舶经依法登记、检验合格并保持安全适航状态；"]⟩
theorem rule_df6a4cf76645_13 (e : Evidence) :
    review check_df6a4cf76645_13 1 e = positive check_df6a4cf76645_13.mode ↔
    e.scope check_df6a4cf76645_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df6a4cf76645_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_df6a4cf76645_13 1 e
set_option maxRecDepth 4096 in
example : tests check_df6a4cf76645_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_df6a4cf76645_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十七条（节选）　从事旅馆业经营活动应当遵守下列规定：（一）对住宿的旅客，核对其身份证件，如实登记其姓名、住址、身份证件种类和号码以及住宿时间等信息，实时录入治安管理信息采集传输设备并传报公安机关；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a57812cb04a6_17 : Rule :=
  ⟨"从事旅馆业经营活动应当遵守下列规定：", .duty, ["对住宿的旅客，核对其身份证件，如实登记其姓名、住址、身份证件种类和号码以及住宿时间等信息，实时录入治安管理信息采集传输设备并传报公安机关；"]⟩
theorem rule_a57812cb04a6_17 (e : Evidence) :
    review check_a57812cb04a6_17 1 e = positive check_a57812cb04a6_17.mode ↔
    e.scope check_a57812cb04a6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a57812cb04a6_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a57812cb04a6_17 1 e
set_option maxRecDepth 4096 in
example : tests check_a57812cb04a6_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a57812cb04a6_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十一条（节选）　任何单位和个人不得实施下列危害信用信息安全的行为：（一）越权查询信用信息；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c7b050c547da_31 : Rule :=
  ⟨"任何单位和个人不得实施下列危害信用信息安全的行为：", .ban, ["越权查询信用信息；"]⟩
theorem rule_c7b050c547da_31 (e : Evidence) :
    review check_c7b050c547da_31 1 e = positive check_c7b050c547da_31.mode ↔
    e.scope check_c7b050c547da_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7b050c547da_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c7b050c547da_31 1 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c7b050c547da_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十五条（节选）　食品小作坊不得有下列行为：（一）用非食品原料、超过保质期的食品原料，或者用回收食品作为原料生产加工食品，或者经营上述食品；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a5651f64cedf_15 : Rule :=
  ⟨"食品小作坊不得有下列行为：", .ban, ["用非食品原料、超过保质期的食品原料，或者用回收食品作为原料生产加工食品，或者经营上述食品；"]⟩
theorem rule_a5651f64cedf_15 (e : Evidence) :
    review check_a5651f64cedf_15 1 e = positive check_a5651f64cedf_15.mode ↔
    e.scope check_a5651f64cedf_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5651f64cedf_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a5651f64cedf_15 1 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a5651f64cedf_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
