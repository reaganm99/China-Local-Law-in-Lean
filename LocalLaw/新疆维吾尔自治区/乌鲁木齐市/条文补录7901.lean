import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十九条（节选）　实施行政事业性收费，应当遵守以下规定：（一）按照规定的项目、范围、期限和标准收费；（二）使用自治区财政部门统一印制的行政事业性收费票据；（三）出示收费依据，填写《收费登记卡》。
逐项履行和适用性核对
-/
def check_55bb1cc815a9_39 : Rule :=
  ⟨"实施行政事业性收费，应当遵守以下规定：", .joint, "按照规定的项目、范围、期限和标准收费", "使用自治区财政部门统一印制的行政事业性收费票据", ["出示收费依据，填写《收费登记卡》"]⟩
theorem rule_55bb1cc815a9_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_55bb1cc815a9_39 s xs = hit check_55bb1cc815a9_39.mode ↔
      s = .yes ∧ xs.length = count check_55bb1cc815a9_39 ∧ witness check_55bb1cc815a9_39.mode ∈ xs :=
  hit_iff check_55bb1cc815a9_39 s xs
example : tests check_55bb1cc815a9_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
