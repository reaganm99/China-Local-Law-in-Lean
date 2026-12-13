import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十六条（节选）　市、县（市）、区人民政府卫生健康部门应当指导基层医疗卫生机构，为居家老年人提供以下服务：（一）结合国家基本卫生服务项目，建立个人健康档案，加强老年人健康管理，定期为老年人提供体检、健康评估、健康咨询等专业化服务；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f3e22b9d0dd_16 : Rule :=
  ⟨"市、县（市）、区人民政府卫生健康部门应当指导基层医疗卫生机构，为居家老年人提供以下服务", .duty, ["结合国家基本卫生服务项目，建立个人健康档案，加强老年人健康管理，定期为老年人提供体检、健康评估、健康咨询等专业化服务"]⟩
theorem rule_0f3e22b9d0dd_16 (e : Evidence) :
    review check_0f3e22b9d0dd_16 1 e = positive check_0f3e22b9d0dd_16.mode ↔
    e.scope check_0f3e22b9d0dd_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f3e22b9d0dd_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f3e22b9d0dd_16 1 e
set_option maxRecDepth 4096 in
example : tests check_0f3e22b9d0dd_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f3e22b9d0dd_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十六条（节选）　公民应当文明养犬，自觉遵守下列规定：（一）禁止在市人民政府确定公布的区域范围内饲养烈性犬、大型犬；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_72fe52c6eb0c_16 : Rule :=
  ⟨"公民应当文明养犬，自觉遵守下列规定", .includeItem, ["禁止在市人民政府确定公布的区域范围内饲养烈性犬、大型犬"]⟩
theorem rule_72fe52c6eb0c_16 (e : Evidence) :
    review check_72fe52c6eb0c_16 1 e = positive check_72fe52c6eb0c_16.mode ↔
    e.scope check_72fe52c6eb0c_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72fe52c6eb0c_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_72fe52c6eb0c_16 1 e
set_option maxRecDepth 4096 in
example : tests check_72fe52c6eb0c_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_72fe52c6eb0c_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
