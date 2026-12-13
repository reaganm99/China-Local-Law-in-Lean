import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十九条（节选）　实行严重失信主体名单制度，应当以法律、法规或者国家有关规定为依据。
义务中的两个备选分支
-/
def check_646339c1cae0_29 : Rule :=
  ⟨"实行严重失信主体名单制度，应当以法律、法规或者国家有关规定为依据。", .duty, "以法律、法规", "国家有关规定为依据"⟩
theorem rule_646339c1cae0_29 (e : Evidence)
    (hs : e.scope check_646339c1cae0_29.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_646339c1cae0_29 e = .dutyBranch ↔
      e.branch check_646339c1cae0_29.left = .yes ∨ e.branch check_646339c1cae0_29.right = .yes :=
  match_iff check_646339c1cae0_29 e hs hm ht
example : tests check_646339c1cae0_29 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
