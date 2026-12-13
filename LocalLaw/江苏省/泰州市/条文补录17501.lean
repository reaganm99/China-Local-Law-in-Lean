import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第二十九条（节选）　卫生健康部门应当完善基层医疗服务网络，支持综合医院、中医院等各类医院与基层医疗卫生机构建立合作关系，指导、鼓励基层医疗卫生机构为老年人提供下列服务：（一）建立老年人健康档案，提供就医、保健咨询、康复护理、健康体检、健康管理等服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7ba8c41acfe3_29 : Rule :=
  ⟨"卫生健康部门应当完善基层医疗服务网络，支持综合医院、中医院等各类医院与基层医疗卫生机构建立合作关系，指导、鼓励基层医疗卫生机构为老年人提供下列服务", .includeItem, ["建立老年人健康档案，提供就医、保健咨询、康复护理、健康体检、健康管理等服务"]⟩
theorem rule_7ba8c41acfe3_29 (e : Evidence) :
    review check_7ba8c41acfe3_29 1 e = positive check_7ba8c41acfe3_29.mode ↔
    e.scope check_7ba8c41acfe3_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ba8c41acfe3_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7ba8c41acfe3_29 1 e
set_option maxRecDepth 4096 in
example : tests check_7ba8c41acfe3_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7ba8c41acfe3_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
