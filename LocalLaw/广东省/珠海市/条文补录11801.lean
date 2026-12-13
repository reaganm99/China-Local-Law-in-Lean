import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二十五条（节选）　被检查者要如实反映情况，提供必要的资料，不得阻挠、延误检查或者谎报、瞒报、拒报。
禁令中的两个并列分支
-/
def check_6fe909cd165b_25 : Rule :=
  ⟨"被检查者要如实反映情况，提供必要的资料，不得阻挠、延误检查或者谎报、瞒报、拒报。", .ban, "阻挠、延误检查", "谎报、瞒报、拒报"⟩
theorem rule_6fe909cd165b_25 (e : Evidence)
    (hs : e.scope check_6fe909cd165b_25.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_6fe909cd165b_25 e = .prohibitedAct ↔
      e.branch check_6fe909cd165b_25.left = .yes ∨ e.branch check_6fe909cd165b_25.right = .yes :=
  match_iff check_6fe909cd165b_25 e hs hm ht
example : tests check_6fe909cd165b_25 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
