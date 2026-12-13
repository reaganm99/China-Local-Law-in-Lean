import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其工作部门、乡（镇）人民政府在矿产资源管理工作中的不适当的决定、命令，一经发现，必须依法撤销或者纠正。
义务中的两个备选分支
-/
def check_5a6081d19124_32 : Rule :=
  ⟨"市、县（市、区）人民政府及其工作部门、乡（镇）人民政府在矿产资源管理工作中的不适当的决定、命令，一经发现，必须依法撤销或者纠正。", .duty, "依法撤销", "纠正"⟩
theorem rule_5a6081d19124_32 (e : Evidence)
    (hs : e.scope check_5a6081d19124_32.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_5a6081d19124_32 e = .dutyBranch ↔
      e.branch check_5a6081d19124_32.left = .yes ∨ e.branch check_5a6081d19124_32.right = .yes :=
  match_iff check_5a6081d19124_32 e hs hm ht
example : tests check_5a6081d19124_32 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
