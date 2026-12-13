import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第五十六条（节选）　法规有下列情况之一的，由常务委员会解释：（一）法规某些条款比较原则，需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的；（三）在适用法规中对某些条款的理解产生较大意见分歧，需要进一步阐明立法原意的；（四）需要根据法规规定的精神，适当扩大或者缩小法规适用范围的；（五）其他情况需要进一步明确立法原意的。
择一事由和适用性核对
-/
def check_93fd6904b1ab_56 : Rule :=
  ⟨"法规有下列情况之一的，由常务委员会解释：", .trigger, "法规某些条款比较原则，需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", ["在适用法规中对某些条款的理解产生较大意见分歧，需要进一步阐明立法原意的",
   "需要根据法规规定的精神，适当扩大或者缩小法规适用范围的",
   "其他情况需要进一步明确立法原意的"]⟩
theorem rule_93fd6904b1ab_56 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_93fd6904b1ab_56 s xs = hit check_93fd6904b1ab_56.mode ↔
      s = .yes ∧ xs.length = count check_93fd6904b1ab_56 ∧ witness check_93fd6904b1ab_56.mode ∈ xs :=
  hit_iff check_93fd6904b1ab_56 s xs
example : tests check_93fd6904b1ab_56 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第二条（节选）　凡遵守中华人民共和国法律、法规并符合下列条件之一的华侨、港澳台同胞、外国人士和其他市外人士，可以授予汕头市荣誉市民称号：（一）在本市无偿捐资，为科技、教育、文化、卫生、体育及社会公益事业和其他社会事业的发展作出突出贡献的；（二）在本市兴办企业，投资数额大，经济效益和社会效益显著的；（三）为本市合理开发利用资源、推广现代化管理措施、培训管理人员作出重大贡献的，或提出有重要理论价值和实践意义的建议，被采纳后产生重大经济效益和社会效益的；（四）为本市引进资金、先进技术和设备，引进和培养人才，促进本市高新技术发展和基础设施建设，优化投资环境作出重大贡献的；（五）为促进本市对外交流与合作、建立对外友好关系发挥重要作用的；（六）在其他方面对本市有重大贡献的。
择一事由和适用性核对
-/
def check_86be86dab0b2_2 : Rule :=
  ⟨"凡遵守中华人民共和国法律、法规并符合下列条件之一的华侨、港澳台同胞、外国人士和其他市外人士，可以授予汕头市荣誉市民称号：", .trigger, "在本市无偿捐资，为科技、教育、文化、卫生、体育及社会公益事业和其他社会事业的发展作出突出贡献的", "在本市兴办企业，投资数额大，经济效益和社会效益显著的", ["为本市合理开发利用资源、推广现代化管理措施、培训管理人员作出重大贡献的，或提出有重要理论价值和实践意义的建议，被采纳后产生重大经济效益和社会效益的",
   "为本市引进资金、先进技术和设备，引进和培养人才，促进本市高新技术发展和基础设施建设，优化投资环境作出重大贡献的",
   "为促进本市对外交流与合作、建立对外友好关系发挥重要作用的",
   "在其他方面对本市有重大贡献的"]⟩
theorem rule_86be86dab0b2_2 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_86be86dab0b2_2 s xs = hit check_86be86dab0b2_2.mode ↔
      s = .yes ∧ xs.length = count check_86be86dab0b2_2 ∧ witness check_86be86dab0b2_2.mode ∈ xs :=
  hit_iff check_86be86dab0b2_2 s xs
example : tests check_86be86dab0b2_2 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
