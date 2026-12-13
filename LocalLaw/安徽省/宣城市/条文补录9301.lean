import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第七条（节选）　乡镇人民政府、街道办事处负责做好下列工作：（一）宣传、落实居家养老服务政策，协助做好相关监督管理工作，推进十五分钟居家养老服务圈建设；（二）指导居民委员会、村民委员会开展居家养老服务，支持邻里互助、亲友相助、志愿服务等居家养老服务模式；（三）委托居民委员会、村民委员会，或者通过政府购买服务、组织志愿服务等方式，对高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人提供探访关爱服务；（四）法律、法规规定的其他居家养老服务工作。
按项核对列明工作
-/
def check_045075261cb0_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处负责做好下列工作：", .task, ["宣传、落实居家养老服务政策，协助做好相关监督管理工作，推进十五分钟居家养老服务圈建设", "指导居民委员会、村民委员会开展居家养老服务，支持邻里互助、亲友相助、志愿服务等居家养老服务模式", "委托居民委员会、村民委员会，或者通过政府购买服务、组织志愿服务等方式，对高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人提供探访关爱服务", "法律、法规规定的其他居家养老服务工作"]⟩
theorem rule_045075261cb0_7 (i : Nat) (e : Evidence) :
    review check_045075261cb0_7 i e = positive check_045075261cb0_7.mode ↔
    e.scope check_045075261cb0_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_045075261cb0_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_045075261cb0_7 i e
example : tests check_045075261cb0_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
