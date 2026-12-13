import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十四条（节选）　发生下列危及房屋使用和人身财产安全的紧急情况，物业服务企业应当立即采取防范措施，并由业主大会、业主委员会、相关业主或者街道办事处、乡镇人民政府按照规定申请使用专项维修资金：（一）电梯故障危及人身安全、严重影响业主生活的；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_95f0f617c283_44 : Rule :=
  ⟨"发生下列危及房屋使用和人身财产安全的紧急情况，物业服务企业应当立即采取防范措施，并由业主大会、业主委员会、相关业主或者街道办事处、乡镇人民政府按照规定申请使用专项维修资金", .duty, ["电梯故障危及人身安全、严重影响业主生活的"]⟩
theorem rule_95f0f617c283_44 (e : Evidence) :
    review check_95f0f617c283_44 1 e = positive check_95f0f617c283_44.mode ↔
    e.scope check_95f0f617c283_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95f0f617c283_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_95f0f617c283_44 1 e
set_option maxRecDepth 4096 in
example : tests check_95f0f617c283_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_95f0f617c283_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
