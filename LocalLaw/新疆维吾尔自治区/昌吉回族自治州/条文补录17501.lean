import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第七条（节选）　井工煤矿安全智能化建设主要内容：（一）在水害防治方面建设智能排水系统、水文在线监测系统、智能探放水设备等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_72517a167d62_7 : Rule :=
  ⟨"井工煤矿安全智能化建设主要内容", .includeItem, ["在水害防治方面建设智能排水系统、水文在线监测系统、智能探放水设备等"]⟩
theorem rule_72517a167d62_7 (e : Evidence) :
    review check_72517a167d62_7 1 e = positive check_72517a167d62_7.mode ↔
    e.scope check_72517a167d62_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72517a167d62_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_72517a167d62_7 1 e
set_option maxRecDepth 4096 in
example : tests check_72517a167d62_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_72517a167d62_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第八条（节选）　露天煤矿安全智能化建设主要内容：（一）在边坡风险管控方面建设覆盖采、剥、排等作业区域的GNSS边坡位移监测系统和边坡雷达、智能地质保障系统等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_72517a167d62_8 : Rule :=
  ⟨"露天煤矿安全智能化建设主要内容", .includeItem, ["在边坡风险管控方面建设覆盖采、剥、排等作业区域的GNSS边坡位移监测系统和边坡雷达、智能地质保障系统等"]⟩
theorem rule_72517a167d62_8 (e : Evidence) :
    review check_72517a167d62_8 1 e = positive check_72517a167d62_8.mode ↔
    e.scope check_72517a167d62_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72517a167d62_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_72517a167d62_8 1 e
set_option maxRecDepth 4096 in
example : tests check_72517a167d62_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_72517a167d62_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
