import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第六条（节选）　价格鉴证机构的办公及鉴证费用由财政金额核拨，涉案物品的价格鉴证不得收取鉴证费。
适用语境与禁止行为
-/
def check_ea2de79a9e9e_6 : Rule :=
  ⟨"价格鉴证机构的办公及鉴证费用由财政金额核拨", "涉案物品的价格鉴证", "", "收取鉴证费", .ban⟩
theorem rule_ea2de79a9e9e_6 (e : Evidence) :
    review check_ea2de79a9e9e_6 e = outcome check_ea2de79a9e9e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2de79a9e9e_6.context = .yes ∧ e.party check_ea2de79a9e9e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2de79a9e9e_6.action = .yes ∧ qualification check_ea2de79a9e9e_6 e = .yes :=
  review_iff check_ea2de79a9e9e_6 e
example : tests check_ea2de79a9e9e_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二十三条（节选）　价格鉴证人应当根据价格鉴证的需要，查验物品，进行市场调查，收集有关的证据材料，及时作出鉴证结论。
适用语境与履行义务
-/
def check_ea2de79a9e9e_23 : Rule :=
  ⟨"价格鉴证人", "价格鉴证人", "", "根据价格鉴证的需要，查验物品，进行市场调查，收集有关的证据材料，及时作出鉴证结论", .duty⟩
theorem rule_ea2de79a9e9e_23 (e : Evidence) :
    review check_ea2de79a9e9e_23 e = outcome check_ea2de79a9e9e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2de79a9e9e_23.context = .yes ∧ e.party check_ea2de79a9e9e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2de79a9e9e_23.action = .yes ∧ qualification check_ea2de79a9e9e_23 e = .yes :=
  review_iff check_ea2de79a9e9e_23 e
example : tests check_ea2de79a9e9e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十二条（节选）　资源综合利用产品的生产、销售、使用应当符合安全生产、卫生、质量等有关法律、法规的规定。
适用语境与履行义务
-/
def check_b8df6aa54308_12 : Rule :=
  ⟨"资源综合利用产品的生产、销售、使用", "资源综合利用产品的生产、销售、使用", "", "符合安全生产、卫生、质量等有关法律、法规的规定", .duty⟩
theorem rule_b8df6aa54308_12 (e : Evidence) :
    review check_b8df6aa54308_12 e = outcome check_b8df6aa54308_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8df6aa54308_12.context = .yes ∧ e.party check_b8df6aa54308_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8df6aa54308_12.action = .yes ∧ qualification check_b8df6aa54308_12 e = .yes :=
  review_iff check_b8df6aa54308_12 e
example : tests check_b8df6aa54308_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
