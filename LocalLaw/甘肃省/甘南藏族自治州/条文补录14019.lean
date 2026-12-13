import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十四条（节选）　业主委员会执行业主大会的决定事项，应当履行下列职责：（一）召集业主大会会议，报告物业管理的实施情况；（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；（四）监督管理规约的实施；（五）业主大会赋予的其他职责。
逐项履行和适用性核对
-/
def check_594403bd1123_14 : Rule :=
  ⟨"业主委员会执行业主大会的决定事项，应当履行下列职责：", .joint, "召集业主大会会议，报告物业管理的实施情况", "代表业主与业主大会选聘的物业服务人签订物业服务合同", ["及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同",
   "监督管理规约的实施",
   "业主大会赋予的其他职责"]⟩
theorem rule_594403bd1123_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_594403bd1123_14 s xs = hit check_594403bd1123_14.mode ↔
      s = .yes ∧ xs.length = count check_594403bd1123_14 ∧ witness check_594403bd1123_14.mode ∈ xs :=
  hit_iff check_594403bd1123_14 s xs
example : tests check_594403bd1123_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
