import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第十八条（节选）　提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由。
义务中的两个备选分支
-/
def check_062169a98956_18 : Rule :=
  ⟨"提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由。", .duty, "写明要求", "建议审查的规范性文件的名称、审查的事项和理由"⟩
theorem rule_062169a98956_18 (e : Evidence)
    (hs : e.scope check_062169a98956_18.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_062169a98956_18 e = .dutyBranch ↔
      e.branch check_062169a98956_18.left = .yes ∨ e.branch check_062169a98956_18.right = .yes :=
  match_iff check_062169a98956_18 e hs hm ht
example : tests check_062169a98956_18 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
