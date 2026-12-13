import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十六条（节选）　不可移动文物因所有人、使用人的使用严重影响文物保护的，根据文物保护的实际需要，经与所有人、使用人协商一致，所在地人民政府可以置换或者购买该不可移动文物。
可选行为中的两个分支
-/
def check_50e39c7537f2_26 : Rule :=
  ⟨"不可移动文物因所有人、使用人的使用严重影响文物保护的，根据文物保护的实际需要，经与所有人、使用人协商一致，所在地人民政府可以置换或者购买该不可移动文物。", .option, "置换", "购买该不可移动文物"⟩
theorem rule_50e39c7537f2_26 (e : Evidence)
    (hs : e.scope check_50e39c7537f2_26.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_50e39c7537f2_26 e = .optionUsed ↔
      e.branch check_50e39c7537f2_26.left = .yes ∨ e.branch check_50e39c7537f2_26.right = .yes :=
  match_iff check_50e39c7537f2_26 e hs hm ht
example : tests check_50e39c7537f2_26 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
