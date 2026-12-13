import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十条（节选）　两个以上同级部门分别实施的关联性行政审批事项，除法律、法规明确规定外，不得将一个行政审批事项的办理结果设置为另一个行政审批事项的前置条件。
单项禁止记录核对
-/
def check_0a599f01b7f1_20 : Rule :=
  ⟨"两个以上同级部门分别实施的关联性行政审批事项，除法律、法规明确规定外，", ["不得将一个行政审批事项的办理结果设置为另一个行政审批事项的前置条件"]⟩
theorem rule_0a599f01b7f1_20 (e : Evidence) :
    (review check_0a599f01b7f1_20 e = .noneOccurred ↔
      check_0a599f01b7f1_20.prohibitions ≠ [] ∧ e.scope check_0a599f01b7f1_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0a599f01b7f1_20.prohibitions, e.occurred s = .no) ∧
    (review check_0a599f01b7f1_20 e = .prohibitedSeen ↔
      check_0a599f01b7f1_20.prohibitions ≠ [] ∧ e.scope check_0a599f01b7f1_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0a599f01b7f1_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_0a599f01b7f1_20 e
example : tests check_0a599f01b7f1_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
