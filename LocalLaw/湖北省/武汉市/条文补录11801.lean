import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五十六条（节选）　（二）更新片区，是指在城市更新中，为了便于统筹各类资源配置、平衡多方利益、优化功能布局、补齐公共服务配套、实现片区一体化更新及可持续发展而划定的城市更新相对成片连片区域，可以包括区域综合性更新项目或者多个城市更新项目。
可选行为中的两个分支
-/
def check_88e8154fb0b1_56 : Rule :=
  ⟨"（二）更新片区，是指在城市更新中，为了便于统筹各类资源配置、平衡多方利益、优化功能布局、补齐公共服务配套、实现片区一体化更新及可持续发展而划定的城市更新相对成片连片区域，可以包括区域综合性更新项目或者多个城市更新项目。", .option, "包括区域综合性更新项目", "多个城市更新项目"⟩
theorem rule_88e8154fb0b1_56 (e : Evidence)
    (hs : e.scope check_88e8154fb0b1_56.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_88e8154fb0b1_56 e = .optionUsed ↔
      e.branch check_88e8154fb0b1_56.left = .yes ∨ e.branch check_88e8154fb0b1_56.right = .yes :=
  match_iff check_88e8154fb0b1_56 e hs hm ht
example : tests check_88e8154fb0b1_56 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
