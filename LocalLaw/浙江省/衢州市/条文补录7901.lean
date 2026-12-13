import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第十七条（节选）　业主委员会委员应当是物业管理区域内的业主，并符合下列条件：（一）具有完全民事行为能力；（二）遵守国家有关法律、法规；（三）遵守业主大会议事规则、临时管理规约、管理规约，模范履行业主义务；（四）热心公益事业，责任心强，公正廉洁；（五）具有一定的组织能力；（六）具备必要的工作时间。
逐项履行和适用性核对
-/
def check_40bd46e35bce_17 : Rule :=
  ⟨"业主委员会委员应当是物业管理区域内的业主，并符合下列条件：", .joint, "具有完全民事行为能力", "遵守国家有关法律、法规", ["遵守业主大会议事规则、临时管理规约、管理规约，模范履行业主义务",
   "热心公益事业，责任心强，公正廉洁",
   "具有一定的组织能力",
   "具备必要的工作时间"]⟩
theorem rule_40bd46e35bce_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_40bd46e35bce_17 s xs = hit check_40bd46e35bce_17.mode ↔
      s = .yes ∧ xs.length = count check_40bd46e35bce_17 ∧ witness check_40bd46e35bce_17.mode ∈ xs :=
  hit_iff check_40bd46e35bce_17 s xs
example : tests check_40bd46e35bce_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
