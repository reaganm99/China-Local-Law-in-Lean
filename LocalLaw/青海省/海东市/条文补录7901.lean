import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十三条（节选）　任何单位和个人不得有下列影响城市道路、桥梁（涵洞）安全或者通行的行为：（一）抛洒污水、倾倒垃圾以及撒漏其他物质；（二）堆放物品影响交通安全；（三）擅自挖掘、移动、损毁道路设施，占用人行道、机动车道；（四）法律法规规定的其他侵占、损害城市道路设施的行为。
逐项禁止与行为发生核对
-/
def check_acc75c4018f7_23 : Rule :=
  ⟨"任何单位和个人不得有下列影响城市道路、桥梁（涵洞）安全或者通行的行为：", .ban, "抛洒污水、倾倒垃圾以及撒漏其他物质", "堆放物品影响交通安全", ["擅自挖掘、移动、损毁道路设施，占用人行道、机动车道",
   "法律法规规定的其他侵占、损害城市道路设施的行为"]⟩
theorem rule_acc75c4018f7_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_acc75c4018f7_23 s xs = hit check_acc75c4018f7_23.mode ↔
      s = .yes ∧ xs.length = count check_acc75c4018f7_23 ∧ witness check_acc75c4018f7_23.mode ∈ xs :=
  hit_iff check_acc75c4018f7_23 s xs
example : tests check_acc75c4018f7_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
