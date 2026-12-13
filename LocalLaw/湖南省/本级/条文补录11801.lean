import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第二十条（节选）　离休、退休、退职的归侨、侨眷职工出境定居的，其离休金、退休金、退职金、养老金照发，并可以兑换成外汇汇出或者携带出境。
可选行为中的两个分支
-/
def check_b1fc0502039e_20 : Rule :=
  ⟨"离休、退休、退职的归侨、侨眷职工出境定居的，其离休金、退休金、退职金、养老金照发，并可以兑换成外汇汇出或者携带出境。", .option, "兑换成外汇汇出", "携带出境"⟩
theorem rule_b1fc0502039e_20 (e : Evidence)
    (hs : e.scope check_b1fc0502039e_20.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_b1fc0502039e_20 e = .optionUsed ↔
      e.branch check_b1fc0502039e_20.left = .yes ∨ e.branch check_b1fc0502039e_20.right = .yes :=
  match_iff check_b1fc0502039e_20 e hs hm ht
example : tests check_b1fc0502039e_20 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十二条（节选）　利用物业管理区域共用部位、共用设施设备进行经营的收益属于全体业主共有，主要用于补充专项维修资金，也可以按照业主大会的决定用于业主委员会工作经费或者物业管理方面的其他需要。
可选行为中的两个分支
-/
def check_f6cb45b649f8_52 : Rule :=
  ⟨"利用物业管理区域共用部位、共用设施设备进行经营的收益属于全体业主共有，主要用于补充专项维修资金，也可以按照业主大会的决定用于业主委员会工作经费或者物业管理方面的其他需要。", .option, "按照业主大会的决定用于业主委员会工作经费", "物业管理方面的其他需要"⟩
theorem rule_f6cb45b649f8_52 (e : Evidence)
    (hs : e.scope check_f6cb45b649f8_52.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_f6cb45b649f8_52 e = .optionUsed ↔
      e.branch check_f6cb45b649f8_52.left = .yes ∨ e.branch check_f6cb45b649f8_52.right = .yes :=
  match_iff check_f6cb45b649f8_52 e hs hm ht
example : tests check_f6cb45b649f8_52 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
