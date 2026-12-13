import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第十三条（节选）　依法举行的集会、游行、示威，除申请参加的人员外，其他人员不得加入。
单项禁止记录核对
-/
def check_50a0708a700a_13 : Rule :=
  ⟨"依法举行的集会、游行、示威，除申请参加的人员外，其他人员", ["不得加入"]⟩
theorem rule_50a0708a700a_13 (e : Evidence) :
    (review check_50a0708a700a_13 e = .noneOccurred ↔
      check_50a0708a700a_13.prohibitions ≠ [] ∧ e.scope check_50a0708a700a_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50a0708a700a_13.prohibitions, e.occurred s = .no) ∧
    (review check_50a0708a700a_13 e = .prohibitedSeen ↔
      check_50a0708a700a_13.prohibitions ≠ [] ∧ e.scope check_50a0708a700a_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50a0708a700a_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_50a0708a700a_13 e
example : tests check_50a0708a700a_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
