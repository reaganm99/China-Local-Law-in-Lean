import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三十六条（节选）　禁止任何单位和个人在自然保护区内擅自引进、释放或者丢弃外来物种。
禁令中的两个并列分支
-/
def check_91fccf5c65b4_36 : Rule :=
  ⟨"禁止任何单位和个人在自然保护区内擅自引进、释放或者丢弃外来物种。", .ban, "任何单位和个人在自然保护区内擅自引进、释放", "丢弃外来物种"⟩
theorem rule_91fccf5c65b4_36 (e : Evidence)
    (hs : e.scope check_91fccf5c65b4_36.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_91fccf5c65b4_36 e = .prohibitedAct ↔
      e.branch check_91fccf5c65b4_36.left = .yes ∨ e.branch check_91fccf5c65b4_36.right = .yes :=
  match_iff check_91fccf5c65b4_36 e hs hm ht
example : tests check_91fccf5c65b4_36 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
