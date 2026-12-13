import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第十条（节选）　地方金融组织的设立、合并、分立、确定经营范围和区域、减少注册资本金等，应当依法取得相应行政许可或者按照国家和自治区有关规定取得试点资格。
义务中的两个备选分支
-/
def check_a9879d8c88d0_10 : Rule :=
  ⟨"地方金融组织的设立、合并、分立、确定经营范围和区域、减少注册资本金等，应当依法取得相应行政许可或者按照国家和自治区有关规定取得试点资格。", .duty, "依法取得相应行政许可", "按照国家和自治区有关规定取得试点资格"⟩
theorem rule_a9879d8c88d0_10 (e : Evidence)
    (hs : e.scope check_a9879d8c88d0_10.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a9879d8c88d0_10 e = .dutyBranch ↔
      e.branch check_a9879d8c88d0_10.left = .yes ∨ e.branch check_a9879d8c88d0_10.right = .yes :=
  match_iff check_a9879d8c88d0_10 e hs hm ht
example : tests check_a9879d8c88d0_10 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第四十一条（节选）　监督检查可以采取现场监督检查或者非现场监督检查。
可选行为中的两个分支
-/
def check_907ec407a9dd_41 : Rule :=
  ⟨"监督检查可以采取现场监督检查或者非现场监督检查。", .option, "采取现场监督检查", "非现场监督检查"⟩
theorem rule_907ec407a9dd_41 (e : Evidence)
    (hs : e.scope check_907ec407a9dd_41.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_907ec407a9dd_41 e = .optionUsed ↔
      e.branch check_907ec407a9dd_41.left = .yes ∨ e.branch check_907ec407a9dd_41.right = .yes :=
  match_iff check_907ec407a9dd_41 e hs hm ht
example : tests check_907ec407a9dd_41 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
