import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十一条（节选）　餐饮服务经营者应当建立健全反餐饮浪费制度，执行相关标准和服务规范，自觉遵守下列规定：（一）建立健全预防和制止餐饮浪费制度，将厉行节约、反对浪费纳入员工职业培训内容；（二）提供小份、小量组合等不同规格、不同分量且符合节约要求的餐品，明示餐饮服务项目和收费标准；（三）在餐饮服务场所醒目位置设置节约食物、文明用餐、杜绝浪费等标识；（四）提供宴席服务或者团体用餐的，应当将反餐饮浪费理念纳入菜单设计和服务流程，引导消费者根据用餐人数理性订餐、合理消费；（五）提供自助餐服务的，应当主动告知消费者用餐规则，提供不同规格餐具，提醒消费者按需适量取餐；（六）法律、法规规定的其他应当采取的措施。
逐项履行和适用性核对
-/
def check_c455d5cc0af8_11 : Rule :=
  ⟨"餐饮服务经营者应当建立健全反餐饮浪费制度，执行相关标准和服务规范，自觉遵守下列规定：", .joint, "建立健全预防和制止餐饮浪费制度，将厉行节约、反对浪费纳入员工职业培训内容", "提供小份、小量组合等不同规格、不同分量且符合节约要求的餐品，明示餐饮服务项目和收费标准", ["在餐饮服务场所醒目位置设置节约食物、文明用餐、杜绝浪费等标识",
   "提供宴席服务或者团体用餐的，应当将反餐饮浪费理念纳入菜单设计和服务流程，引导消费者根据用餐人数理性订餐、合理消费",
   "提供自助餐服务的，应当主动告知消费者用餐规则，提供不同规格餐具，提醒消费者按需适量取餐",
   "法律、法规规定的其他应当采取的措施"]⟩
theorem rule_c455d5cc0af8_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c455d5cc0af8_11 s xs = hit check_c455d5cc0af8_11.mode ↔
      s = .yes ∧ xs.length = count check_c455d5cc0af8_11 ∧ witness check_c455d5cc0af8_11.mode ∈ xs :=
  hit_iff check_c455d5cc0af8_11 s xs
example : tests check_c455d5cc0af8_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
