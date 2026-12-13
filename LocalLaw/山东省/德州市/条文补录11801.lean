import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门依法保障各类市场主体获得平等待遇，保障市场主体公平参与市场竞争，不得制定或者实施歧视性政策。
禁令中的两个并列分支
-/
def check_8c5dca763ec2_9 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门依法保障各类市场主体获得平等待遇，保障市场主体公平参与市场竞争，不得制定或者实施歧视性政策。", .ban, "制定", "实施歧视性政策"⟩
theorem rule_8c5dca763ec2_9 (e : Evidence)
    (hs : e.scope check_8c5dca763ec2_9.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_8c5dca763ec2_9 e = .prohibitedAct ↔
      e.branch check_8c5dca763ec2_9.left = .yes ∨ e.branch check_8c5dca763ec2_9.right = .yes :=
  match_iff check_8c5dca763ec2_9 e hs hm ht
example : tests check_8c5dca763ec2_9 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
