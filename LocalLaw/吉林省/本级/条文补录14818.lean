import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十六条（节选）　公民参加县乡两级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
禁令中的两个并列分支
-/
def check_b609e7393bec_36 : Rule :=
  ⟨"公民参加县乡两级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。", .ban, "直接", "间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_b609e7393bec_36 (e : Evidence)
    (hs : e.scope check_b609e7393bec_36.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_b609e7393bec_36 e = .prohibitedAct ↔
      e.branch check_b609e7393bec_36.left = .yes ∨ e.branch check_b609e7393bec_36.right = .yes :=
  match_iff check_b609e7393bec_36 e hs hm ht
example : tests check_b609e7393bec_36 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
