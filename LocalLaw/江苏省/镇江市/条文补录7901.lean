import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第二十六条（节选）　非遗代表性传承人具有下列情形之一的，由市、辖市（区）文化主管部门终止其非遗代表性传承人资格，涉及省级、国家级非遗代表性传承人的，由市文化主管部门上报省文化主管部门：（一）丧失传承、传播能力的；（二）连续两次评估不合格的；（三）无正当理由不履行传承义务的；（四）法律、法规规定的无法履行传承义务的其他情形。
择一事由和适用性核对
-/
def check_7da007a04c20_26 : Rule :=
  ⟨"非遗代表性传承人具有下列情形之一的，由市、辖市（区）文化主管部门终止其非遗代表性传承人资格，涉及省级、国家级非遗代表性传承人的，由市文化主管部门上报省文化主管部门：", .trigger, "丧失传承、传播能力的", "连续两次评估不合格的", ["无正当理由不履行传承义务的",
   "法律、法规规定的无法履行传承义务的其他情形"]⟩
theorem rule_7da007a04c20_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7da007a04c20_26 s xs = hit check_7da007a04c20_26.mode ↔
      s = .yes ∧ xs.length = count check_7da007a04c20_26 ∧ witness check_7da007a04c20_26.mode ∈ xs :=
  hit_iff check_7da007a04c20_26 s xs
example : tests check_7da007a04c20_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
