import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二十三条（节选）　有下列情形之一的，农村集体经济组织报经原批准用地的人民政府批准，可以收回土地使用权：（一）为乡（镇）村公共设施和公益事业建设、乡镇企业，需要使用土地的；（二）不按照批准的用途使用土地的；（三）因撤销、迁移等原因而停止使用土地的。
择一事由和适用性核对
-/
def check_62e80ebdc2cd_23 : Rule :=
  ⟨"有下列情形之一的，农村集体经济组织报经原批准用地的人民政府批准，可以收回土地使用权：", .trigger, "为乡（镇）村公共设施和公益事业建设、乡镇企业，需要使用土地的", "不按照批准的用途使用土地的", ["因撤销、迁移等原因而停止使用土地的"]⟩
theorem rule_62e80ebdc2cd_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_62e80ebdc2cd_23 s xs = hit check_62e80ebdc2cd_23.mode ↔
      s = .yes ∧ xs.length = count check_62e80ebdc2cd_23 ∧ witness check_62e80ebdc2cd_23.mode ∈ xs :=
  hit_iff check_62e80ebdc2cd_23 s xs
example : tests check_62e80ebdc2cd_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
