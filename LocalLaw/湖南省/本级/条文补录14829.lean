import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十八条（节选）　企业方和职工方协商一致，可以变更或者解除工资集体协议。
可选行为中的两个分支
-/
def check_89b834292f78_38 : Rule :=
  ⟨"企业方和职工方协商一致，可以变更或者解除工资集体协议。", .option, "变更", "解除工资集体协议"⟩
theorem rule_89b834292f78_38 (e : Evidence)
    (hs : e.scope check_89b834292f78_38.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_89b834292f78_38 e = .optionUsed ↔
      e.branch check_89b834292f78_38.left = .yes ∨ e.branch check_89b834292f78_38.right = .yes :=
  match_iff check_89b834292f78_38 e hs hm ht
example : tests check_89b834292f78_38 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第二十三条（节选）　交通运输主管部门做出处理决定前应当听取货运车辆所有人或者实际驾驶人的陈述和申辩。
义务中的两个备选分支
-/
def check_58d2dc9e7847_23 : Rule :=
  ⟨"交通运输主管部门做出处理决定前应当听取货运车辆所有人或者实际驾驶人的陈述和申辩。", .duty, "听取货运车辆所有人", "实际驾驶人的陈述和申辩"⟩
theorem rule_58d2dc9e7847_23 (e : Evidence)
    (hs : e.scope check_58d2dc9e7847_23.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_58d2dc9e7847_23 e = .dutyBranch ↔
      e.branch check_58d2dc9e7847_23.left = .yes ∨ e.branch check_58d2dc9e7847_23.right = .yes :=
  match_iff check_58d2dc9e7847_23 e hs hm ht
example : tests check_58d2dc9e7847_23 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
