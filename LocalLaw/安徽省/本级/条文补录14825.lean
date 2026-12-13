import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十一条（节选）　开采地下水的单位和个人，应当自行或者委托具有相应专业技术能力的单位进行施工。
义务中的两个备选分支
-/
def check_d947b7882b46_21 : Rule :=
  ⟨"开采地下水的单位和个人，应当自行或者委托具有相应专业技术能力的单位进行施工。", .duty, "自行", "委托具有相应专业技术能力的单位进行施工"⟩
theorem rule_d947b7882b46_21 (e : Evidence)
    (hs : e.scope check_d947b7882b46_21.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_d947b7882b46_21 e = .dutyBranch ↔
      e.branch check_d947b7882b46_21.left = .yes ∨ e.branch check_d947b7882b46_21.right = .yes :=
  match_iff check_d947b7882b46_21 e hs hm ht
example : tests check_d947b7882b46_21 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
