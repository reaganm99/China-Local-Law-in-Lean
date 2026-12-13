import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十条（节选）　（四）对保护范围内已经存在的污染环境的设施和企业，县（区）人民政府应当限期搬迁或者治理。
义务中的两个备选分支
-/
def check_1b54e1fab548_30 : Rule :=
  ⟨"（四）对保护范围内已经存在的污染环境的设施和企业，县（区）人民政府应当限期搬迁或者治理。", .duty, "限期搬迁", "治理"⟩
theorem rule_1b54e1fab548_30 (e : Evidence)
    (hs : e.scope check_1b54e1fab548_30.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_1b54e1fab548_30 e = .dutyBranch ↔
      e.branch check_1b54e1fab548_30.left = .yes ∨ e.branch check_1b54e1fab548_30.right = .yes :=
  match_iff check_1b54e1fab548_30 e hs hm ht
example : tests check_1b54e1fab548_30 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
