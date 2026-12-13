import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十五条（节选）　（五）施工现场建筑结构脚手架外侧应当设置符合标准的密目防尘网或者防尘布。
义务中的两个备选分支
-/
def check_94eb813a40e6_15 : Rule :=
  ⟨"（五）施工现场建筑结构脚手架外侧应当设置符合标准的密目防尘网或者防尘布。", .duty, "设置符合标准的密目防尘网", "防尘布"⟩
theorem rule_94eb813a40e6_15 (e : Evidence)
    (hs : e.scope check_94eb813a40e6_15.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_94eb813a40e6_15 e = .dutyBranch ↔
      e.branch check_94eb813a40e6_15.left = .yes ∨ e.branch check_94eb813a40e6_15.right = .yes :=
  match_iff check_94eb813a40e6_15 e hs hm ht
example : tests check_94eb813a40e6_15 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
