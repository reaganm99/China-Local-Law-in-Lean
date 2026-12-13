import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二十六条（节选）　有下列情形之一的，由市、旗县级人民政府城市园林绿化主管部门批准后可以移植或者重修剪：（一）城市建设、城市基础设施维护需要的；（二）影响树木正常生长的;（三）严重影响居民采光、通风和居住安全的；（四）对人身安全、交通安全或者其他设施安全构成威胁的。
择一事由和适用性核对
-/
def check_3b4c1bf9b062_26 : Rule :=
  ⟨"有下列情形之一的，由市、旗县级人民政府城市园林绿化主管部门批准后可以移植或者重修剪：", .trigger, "城市建设、城市基础设施维护需要的", "影响树木正常生长的", ["严重影响居民采光、通风和居住安全的",
   "对人身安全、交通安全或者其他设施安全构成威胁的"]⟩
theorem rule_3b4c1bf9b062_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3b4c1bf9b062_26 s xs = hit check_3b4c1bf9b062_26.mode ↔
      s = .yes ∧ xs.length = count check_3b4c1bf9b062_26 ∧ witness check_3b4c1bf9b062_26.mode ∈ xs :=
  hit_iff check_3b4c1bf9b062_26 s xs
example : tests check_3b4c1bf9b062_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
