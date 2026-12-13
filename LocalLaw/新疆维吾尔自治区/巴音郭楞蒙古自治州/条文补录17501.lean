import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十四条（节选）　自治州、县（市）人民政府有关部门应当履行下列燃气安全监督管理职责：（一）应急管理部门对燃气安全生产工作实施综合监督管理，依法组织或者参加燃气生产安全事故调查处理和应急抢险工作；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c0fb7ef6d5ce_44 : Rule :=
  ⟨"自治州、县（市）人民政府有关部门应当履行下列燃气安全监督管理职责", .duty, ["应急管理部门对燃气安全生产工作实施综合监督管理，依法组织或者参加燃气生产安全事故调查处理和应急抢险工作"]⟩
theorem rule_c0fb7ef6d5ce_44 (e : Evidence) :
    review check_c0fb7ef6d5ce_44 1 e = positive check_c0fb7ef6d5ce_44.mode ↔
    e.scope check_c0fb7ef6d5ce_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0fb7ef6d5ce_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c0fb7ef6d5ce_44 1 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c0fb7ef6d5ce_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十五条（节选）　从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动的，应当遵守法律法规和下列规定：（一）建立犬只品种、来源、流向、诊疗记录等台账；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abde26052107_35 : Rule :=
  ⟨"从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动的，应当遵守法律法规和下列规定", .duty, ["建立犬只品种、来源、流向、诊疗记录等台账"]⟩
theorem rule_abde26052107_35 (e : Evidence) :
    review check_abde26052107_35 1 e = positive check_abde26052107_35.mode ↔
    e.scope check_abde26052107_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abde26052107_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abde26052107_35 1 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abde26052107_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第四十五条（节选）　养犬管理相关部门及其工作人员有下列行为之一的，依法给予处分：（一）无正当理由不予办理或者未在规定的期限内办理犬只登记、变更、注销手续的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abde26052107_45 : Rule :=
  ⟨"养犬管理相关部门及其工作人员有下列行为之一的，依法给予处分", .includeItem, ["无正当理由不予办理或者未在规定的期限内办理犬只登记、变更、注销手续的"]⟩
theorem rule_abde26052107_45 (e : Evidence) :
    review check_abde26052107_45 1 e = positive check_abde26052107_45.mode ↔
    e.scope check_abde26052107_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abde26052107_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abde26052107_45 1 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abde26052107_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
