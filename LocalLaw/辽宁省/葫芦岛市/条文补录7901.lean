import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第十五条（节选）　电动自行车所有人申请注册登记，应当现场交验车辆，如实填写相关信息，并提交下列材料：（一）车辆所有人身份证明；（二）购车发票或者其他合法来源凭证；（三）车辆产品合格证明。
逐项履行和适用性核对
-/
def check_0e10219e9434_15 : Rule :=
  ⟨"电动自行车所有人申请注册登记，应当现场交验车辆，如实填写相关信息，并提交下列材料：", .joint, "车辆所有人身份证明", "购车发票或者其他合法来源凭证", ["车辆产品合格证明"]⟩
theorem rule_0e10219e9434_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0e10219e9434_15 s xs = hit check_0e10219e9434_15.mode ↔
      s = .yes ∧ xs.length = count check_0e10219e9434_15 ∧ witness check_0e10219e9434_15.mode ∈ xs :=
  hit_iff check_0e10219e9434_15 s xs
example : tests check_0e10219e9434_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
