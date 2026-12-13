import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第三十二条（节选）　从事信用信息归集采集、传输存储、共享应用等工作的相关单位或部门，应当履行下列信用信息安全保障职责，防止信息泄露、篡改、丢失：（一）建立信息安全管理和应急处理机制，确定信息保护责任人员，负责对信用信息处理活动以及采取的保护措施等进行监督；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_14e16e130e0d_32 : Rule :=
  ⟨"从事信用信息归集采集、传输存储、共享应用等工作的相关单位或部门，应当履行下列信用信息安全保障职责，防止信息泄露、篡改、丢失：", .duty, ["建立信息安全管理和应急处理机制，确定信息保护责任人员，负责对信用信息处理活动以及采取的保护措施等进行监督；"]⟩
theorem rule_14e16e130e0d_32 (e : Evidence) :
    review check_14e16e130e0d_32 1 e = positive check_14e16e130e0d_32.mode ↔
    e.scope check_14e16e130e0d_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14e16e130e0d_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_14e16e130e0d_32 1 e
set_option maxRecDepth 4096 in
example : tests check_14e16e130e0d_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_14e16e130e0d_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
