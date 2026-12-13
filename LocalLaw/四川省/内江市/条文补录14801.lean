import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十二条（节选）　临街和广场周边的经营者在县级人民政府市容和环境卫生行政主管部门规定的时间内，不得超出经营场地的门、窗、外墙进行经营、作业或者堆放物品。
禁令中的两个并列分支
-/
def check_3a2a65458642_12 : Rule :=
  ⟨"临街和广场周边的经营者在县级人民政府市容和环境卫生行政主管部门规定的时间内，不得超出经营场地的门、窗、外墙进行经营、作业或者堆放物品。", .ban, "超出经营场地的门、窗、外墙进行经营、作业", "堆放物品"⟩
theorem rule_3a2a65458642_12 (e : Evidence)
    (hs : e.scope check_3a2a65458642_12.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_3a2a65458642_12 e = .prohibitedAct ↔
      e.branch check_3a2a65458642_12.left = .yes ∨ e.branch check_3a2a65458642_12.right = .yes :=
  match_iff check_3a2a65458642_12 e hs hm ht
example : tests check_3a2a65458642_12 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
