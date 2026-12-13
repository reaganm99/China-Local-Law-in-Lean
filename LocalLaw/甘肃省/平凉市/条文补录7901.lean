import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第三十八条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用地方性法规规定的。
择一事由和适用性核对
-/
def check_3b295c1678ae_38 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用地方性法规规定的", []⟩
theorem rule_3b295c1678ae_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3b295c1678ae_38 s xs = hit check_3b295c1678ae_38.mode ↔
      s = .yes ∧ xs.length = count check_3b295c1678ae_38 ∧ witness check_3b295c1678ae_38.mode ∈ xs :=
  hit_iff check_3b295c1678ae_38 s xs
example : tests check_3b295c1678ae_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第十二条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统和信教群众的宗教信仰；（二）遵守安全警示规定和景区森林防火等规章制度；（三）服从景区景点引导、管理，不得有危及他人以及自身人身财产安全的行为；（四）爱护文物古迹、风景名胜及其他重要历史文化遗产，爱护景区公共设施，不得攀爬、踩踏、刻画；（五）不得侵害英雄烈士的姓名、肖像、名誉、荣誉，不得侵占、破坏、污损英雄烈士纪念设施或者在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动；（六）其他文明旅游的行为规范。
逐项履行和适用性核对
-/
def check_b9227ab85a19_12 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地风俗习惯、文化传统和信教群众的宗教信仰", "遵守安全警示规定和景区森林防火等规章制度", ["服从景区景点引导、管理，不得有危及他人以及自身人身财产安全的行为",
   "爱护文物古迹、风景名胜及其他重要历史文化遗产，爱护景区公共设施，不得攀爬、踩踏、刻画",
   "不得侵害英雄烈士的姓名、肖像、名誉、荣誉，不得侵占、破坏、污损英雄烈士纪念设施或者在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动",
   "其他文明旅游的行为规范"]⟩
theorem rule_b9227ab85a19_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b9227ab85a19_12 s xs = hit check_b9227ab85a19_12.mode ↔
      s = .yes ∧ xs.length = count check_b9227ab85a19_12 ∧ witness check_b9227ab85a19_12.mode ∈ xs :=
  hit_iff check_b9227ab85a19_12 s xs
example : tests check_b9227ab85a19_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
