import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第三十四条（节选）　符合下列条件之一的山体，应当列入重点保护名录：（一）位于饮用水源补给区或者对水源涵养具有重要作用的；（二）位于自然保护区、风景名胜区、森林公园、湿地公园、虹山湖公园、亚鲁王文化生态保护区、国有林场等内的；（三）自然形态和生态系统完整、景观原生独特的；（四）重要交通沿线两侧的；（五）具有文化、文物保护价值的；（六）城镇中心区内具有地标性，对生态、景观有重要价值的；（七）其他应当列入重点保护名录的。
择一事由和适用性核对
-/
def check_f5f96acfdd47_34 : Rule :=
  ⟨"符合下列条件之一的山体，应当列入重点保护名录：", .trigger, "位于饮用水源补给区或者对水源涵养具有重要作用的", "位于自然保护区、风景名胜区、森林公园、湿地公园、虹山湖公园、亚鲁王文化生态保护区、国有林场等内的", ["自然形态和生态系统完整、景观原生独特的",
   "重要交通沿线两侧的",
   "具有文化、文物保护价值的",
   "城镇中心区内具有地标性，对生态、景观有重要价值的",
   "其他应当列入重点保护名录的"]⟩
theorem rule_f5f96acfdd47_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f5f96acfdd47_34 s xs = hit check_f5f96acfdd47_34.mode ↔
      s = .yes ∧ xs.length = count check_f5f96acfdd47_34 ∧ witness check_f5f96acfdd47_34.mode ∈ xs :=
  hit_iff check_f5f96acfdd47_34 s xs
example : tests check_f5f96acfdd47_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第十五条（节选）　农村村民符合下列条件之一的，可以在村寨建设规划区内申请宅基地：（一）无宅基地或者现有住房面积低于规定标准的；（二）已达法定婚龄或者依法登记结婚的成年子女，并且没有房子居住，符合立户条件的；（三）因洪涝、地震、滑坡等自然灾害造成宅基地灭失或者不能使用的；（四）因历史文化保护需要，或者生态环境脆弱、气候条件恶劣等情形，需要搬迁安置的；（五）原有宅基地因国家重大项目或者基础设施建设征用或者征收，需要搬迁安置的；（六）退回旧宅基地后，在村寨建设规划区内申请新宅基地的；（七）其他符合相关法律、法规规定的。
择一事由和适用性核对
-/
def check_e20c5a812fd7_15 : Rule :=
  ⟨"农村村民符合下列条件之一的，可以在村寨建设规划区内申请宅基地：", .trigger, "无宅基地或者现有住房面积低于规定标准的", "已达法定婚龄或者依法登记结婚的成年子女，并且没有房子居住，符合立户条件的", ["因洪涝、地震、滑坡等自然灾害造成宅基地灭失或者不能使用的",
   "因历史文化保护需要，或者生态环境脆弱、气候条件恶劣等情形，需要搬迁安置的",
   "原有宅基地因国家重大项目或者基础设施建设征用或者征收，需要搬迁安置的",
   "退回旧宅基地后，在村寨建设规划区内申请新宅基地的",
   "其他符合相关法律、法规规定的"]⟩
theorem rule_e20c5a812fd7_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e20c5a812fd7_15 s xs = hit check_e20c5a812fd7_15.mode ↔
      s = .yes ∧ xs.length = count check_e20c5a812fd7_15 ∧ witness check_e20c5a812fd7_15.mode ∈ xs :=
  hit_iff check_e20c5a812fd7_15 s xs
example : tests check_e20c5a812fd7_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
