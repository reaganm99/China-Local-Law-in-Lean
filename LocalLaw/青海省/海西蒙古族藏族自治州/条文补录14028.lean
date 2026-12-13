import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第三十八条（节选）　临街店面经营者应按照规定的经营范围和区域经营，不得超出经营场所门窗、外墙进行店外经营、作业、堆放货物或者展示商品。
禁令中的两个并列分支
-/
def check_0a398d4df8c8_38 : Rule :=
  ⟨"临街店面经营者应按照规定的经营范围和区域经营，不得超出经营场所门窗、外墙进行店外经营、作业、堆放货物或者展示商品。", .ban, "超出经营场所门窗、外墙进行店外经营、作业、堆放货物", "展示商品"⟩
theorem rule_0a398d4df8c8_38 (e : Evidence)
    (hs : e.scope check_0a398d4df8c8_38.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_0a398d4df8c8_38 e = .prohibitedAct ↔
      e.branch check_0a398d4df8c8_38.left = .yes ∨ e.branch check_0a398d4df8c8_38.right = .yes :=
  match_iff check_0a398d4df8c8_38 e hs hm ht
example : tests check_0a398d4df8c8_38 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
