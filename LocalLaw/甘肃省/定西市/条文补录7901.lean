import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第四十条（节选）　物业服务合同解除或者终止后，物业服务人应当与业主委员会办理退出手续，并履行下列交接义务：（一）移交保管的物业档案、物业服务档案；（二）移交物业服务用房；（三）结算预收、代收的有关费用；（四）法律、法规及有关约定规定的其他事项。
逐项履行和适用性核对
-/
def check_a5538cdc7801_40 : Rule :=
  ⟨"物业服务合同解除或者终止后，物业服务人应当与业主委员会办理退出手续，并履行下列交接义务：", .joint, "移交保管的物业档案、物业服务档案", "移交物业服务用房", ["结算预收、代收的有关费用",
   "法律、法规及有关约定规定的其他事项"]⟩
theorem rule_a5538cdc7801_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a5538cdc7801_40 s xs = hit check_a5538cdc7801_40.mode ↔
      s = .yes ∧ xs.length = count check_a5538cdc7801_40 ∧ witness check_a5538cdc7801_40.mode ∈ xs :=
  hit_iff check_a5538cdc7801_40 s xs
example : tests check_a5538cdc7801_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
