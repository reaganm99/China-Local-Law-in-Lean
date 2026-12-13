import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第二十条（节选）　市、县（市、区）物业管理行政主管部门，街道办事处、乡镇人民政府，以及业主委员会应当组织业主或者第三方开展物业服务质量评价。
义务中的两个备选分支
-/
def check_a25b383dc692_20 : Rule :=
  ⟨"市、县（市、区）物业管理行政主管部门，街道办事处、乡镇人民政府，以及业主委员会应当组织业主或者第三方开展物业服务质量评价。", .duty, "组织业主", "第三方开展物业服务质量评价"⟩
theorem rule_a25b383dc692_20 (e : Evidence)
    (hs : e.scope check_a25b383dc692_20.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a25b383dc692_20 e = .dutyBranch ↔
      e.branch check_a25b383dc692_20.left = .yes ∨ e.branch check_a25b383dc692_20.right = .yes :=
  match_iff check_a25b383dc692_20 e hs hm ht
example : tests check_a25b383dc692_20 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
