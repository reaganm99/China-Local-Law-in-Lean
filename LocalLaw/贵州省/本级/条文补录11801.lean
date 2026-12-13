import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第四十二条（节选）　对其他残疾人，市（州）、县级人民政府应当创造条件让其免费或者优惠乘坐城市公共汽车等公共交通工具。
义务中的两个备选分支
-/
def check_0cb752a9e8f6_42 : Rule :=
  ⟨"对其他残疾人，市（州）、县级人民政府应当创造条件让其免费或者优惠乘坐城市公共汽车等公共交通工具。", .duty, "创造条件让其免费", "优惠乘坐城市公共汽车等公共交通工具"⟩
theorem rule_0cb752a9e8f6_42 (e : Evidence)
    (hs : e.scope check_0cb752a9e8f6_42.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_0cb752a9e8f6_42 e = .dutyBranch ↔
      e.branch check_0cb752a9e8f6_42.left = .yes ∨ e.branch check_0cb752a9e8f6_42.right = .yes :=
  match_iff check_0cb752a9e8f6_42 e hs hm ht
example : tests check_0cb752a9e8f6_42 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
