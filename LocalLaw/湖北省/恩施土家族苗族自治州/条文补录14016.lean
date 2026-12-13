import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三十一条（节选）　禁止私设暗管或者采取其他规避监管的方式向河流排放污染物。
禁令中的两个并列分支
-/
def check_7d43e321c21c_31 : Rule :=
  ⟨"禁止私设暗管或者采取其他规避监管的方式向河流排放污染物。", .ban, "私设暗管", "采取其他规避监管的方式向河流排放污染物"⟩
theorem rule_7d43e321c21c_31 (e : Evidence)
    (hs : e.scope check_7d43e321c21c_31.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_7d43e321c21c_31 e = .prohibitedAct ↔
      e.branch check_7d43e321c21c_31.left = .yes ∨ e.branch check_7d43e321c21c_31.right = .yes :=
  match_iff check_7d43e321c21c_31 e hs hm ht
example : tests check_7d43e321c21c_31 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
