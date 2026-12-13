import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第十八条（节选）　从事河道采砂的单位和个人，应当按照采砂许可的要求进行采砂作业，遵守下列规定：（一）按照河道采砂许可证批准的地点、范围、开采深度、开采总量、采砂控制量、作业方式和期限等进行开采；（二）设置采区边界标识、采砂公示牌；（三）按照河道修复方案及时清运砂石、平整弃料砂堆和采砂坑槽；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_6d735a5fd9fc_18 : Rule :=
  ⟨"从事河道采砂的单位和个人，应当按照采砂许可的要求进行采砂作业，遵守下列规定：", .joint, "按照河道采砂许可证批准的地点、范围、开采深度、开采总量、采砂控制量、作业方式和期限等进行开采", "设置采区边界标识、采砂公示牌", ["按照河道修复方案及时清运砂石、平整弃料砂堆和采砂坑槽",
   "法律、法规的其他规定"]⟩
theorem rule_6d735a5fd9fc_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6d735a5fd9fc_18 s xs = hit check_6d735a5fd9fc_18.mode ↔
      s = .yes ∧ xs.length = count check_6d735a5fd9fc_18 ∧ witness check_6d735a5fd9fc_18.mode ∈ xs :=
  hit_iff check_6d735a5fd9fc_18 s xs
example : tests check_6d735a5fd9fc_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
