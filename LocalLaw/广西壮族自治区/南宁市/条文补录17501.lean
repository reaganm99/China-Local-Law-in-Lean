import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十二条（节选）　市、县（市、区）人民政府卫生健康、民政、医疗保障部门应当依职责推动医疗卫生、医疗保障服务向社区、家庭延伸，完善基层医疗卫生服务网络，指导承担基本公共卫生服务项目的基层医疗卫生机构为居家老年人提供下列服务：（一）建立个人健康档案，开展健康咨询、疾病预防、慢性病管理、心理健康等公共卫生服务，开展自救和自我保健等健康指导；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ee41caa27c41_12 : Rule :=
  ⟨"市、县（市、区）人民政府卫生健康、民政、医疗保障部门应当依职责推动医疗卫生、医疗保障服务向社区、家庭延伸，完善基层医疗卫生服务网络，指导承担基本公共卫生服务项目的基层医疗卫生机构为居家老年人提供下列服务", .duty, ["建立个人健康档案，开展健康咨询、疾病预防、慢性病管理、心理健康等公共卫生服务，开展自救和自我保健等健康指导"]⟩
theorem rule_ee41caa27c41_12 (e : Evidence) :
    review check_ee41caa27c41_12 1 e = positive check_ee41caa27c41_12.mode ↔
    e.scope check_ee41caa27c41_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee41caa27c41_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ee41caa27c41_12 1 e
set_option maxRecDepth 4096 in
example : tests check_ee41caa27c41_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ee41caa27c41_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十八条（节选）　排污单位将下列污水、废水排入城镇污水集中处理设施配套管网的，应当对污水、废水进行预处理：（一）含有有毒污染物名录所列污染物的污水；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_04302eb74247_18 : Rule :=
  ⟨"排污单位将下列污水、废水排入城镇污水集中处理设施配套管网的，应当对污水、废水进行预处理", .duty, ["含有有毒污染物名录所列污染物的污水"]⟩
theorem rule_04302eb74247_18 (e : Evidence) :
    review check_04302eb74247_18 1 e = positive check_04302eb74247_18.mode ↔
    e.scope check_04302eb74247_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04302eb74247_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_04302eb74247_18 1 e
set_option maxRecDepth 4096 in
example : tests check_04302eb74247_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_04302eb74247_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
