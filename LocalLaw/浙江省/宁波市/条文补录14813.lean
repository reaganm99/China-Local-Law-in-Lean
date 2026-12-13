import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十五条（节选）　台湾同胞投资者依法获得的净利、股息、红利等投资收益、清算后的资金和其他合法收入，可以依法汇回台湾或者汇往境外。
可选行为中的两个分支
-/
def check_3009c9eba3c9_15 : Rule :=
  ⟨"台湾同胞投资者依法获得的净利、股息、红利等投资收益、清算后的资金和其他合法收入，可以依法汇回台湾或者汇往境外。", .option, "依法汇回台湾", "汇往境外"⟩
theorem rule_3009c9eba3c9_15 (e : Evidence)
    (hs : e.scope check_3009c9eba3c9_15.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_3009c9eba3c9_15 e = .optionUsed ↔
      e.branch check_3009c9eba3c9_15.left = .yes ∨ e.branch check_3009c9eba3c9_15.right = .yes :=
  match_iff check_3009c9eba3c9_15 e hs hm ht
example : tests check_3009c9eba3c9_15 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
