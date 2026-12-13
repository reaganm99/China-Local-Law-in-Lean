import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十三条（节选）　禁止生产、销售或者使用窃电装置。
禁令中的两个并列分支
-/
def check_eb386d22c9e8_33 : Rule :=
  ⟨"禁止生产、销售或者使用窃电装置。", .ban, "生产、销售", "使用窃电装置"⟩
theorem rule_eb386d22c9e8_33 (e : Evidence)
    (hs : e.scope check_eb386d22c9e8_33.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_eb386d22c9e8_33 e = .prohibitedAct ↔
      e.branch check_eb386d22c9e8_33.left = .yes ∨ e.branch check_eb386d22c9e8_33.right = .yes :=
  match_iff check_eb386d22c9e8_33 e hs hm ht
example : tests check_eb386d22c9e8_33 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
