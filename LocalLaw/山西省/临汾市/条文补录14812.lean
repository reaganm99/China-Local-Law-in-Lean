import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第七条（节选）　市、县（市、区）人民政府对在海绵城市建设管理工作中做出突出贡献的单位和个人，应当给予表彰或者奖励。
义务中的两个备选分支
-/
def check_8fd637efd0d6_7 : Rule :=
  ⟨"市、县（市、区）人民政府对在海绵城市建设管理工作中做出突出贡献的单位和个人，应当给予表彰或者奖励。", .duty, "给予表彰", "奖励"⟩
theorem rule_8fd637efd0d6_7 (e : Evidence)
    (hs : e.scope check_8fd637efd0d6_7.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_8fd637efd0d6_7 e = .dutyBranch ↔
      e.branch check_8fd637efd0d6_7.left = .yes ∨ e.branch check_8fd637efd0d6_7.right = .yes :=
  match_iff check_8fd637efd0d6_7 e hs hm ht
example : tests check_8fd637efd0d6_7 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
