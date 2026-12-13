import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十三条（节选）　集体合同期满三个月前，双方应当协商订立或者续订新的集体合同。
义务中的两个备选分支
-/
def check_b260650b176f_33 : Rule :=
  ⟨"集体合同期满三个月前，双方应当协商订立或者续订新的集体合同。", .duty, "协商订立", "续订新的集体合同"⟩
theorem rule_b260650b176f_33 (e : Evidence)
    (hs : e.scope check_b260650b176f_33.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_b260650b176f_33 e = .dutyBranch ↔
      e.branch check_b260650b176f_33.left = .yes ∨ e.branch check_b260650b176f_33.right = .yes :=
  match_iff check_b260650b176f_33 e hs hm ht
example : tests check_b260650b176f_33 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
