import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第七条（节选）　依法保护市场主体的财产权、经营自主权、用人自主权、名誉权、荣誉权等合法权益以及企业经营者的人身权、财产权，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_d487ee24f5d7_7 : Rule :=
  ⟨"依法保护市场主体的财产权、经营自主权、用人自主权、名誉权、荣誉权等合法权益以及企业经营者的人身权、财产权，任何单位和个人", ["不得侵犯"]⟩
theorem rule_d487ee24f5d7_7 (e : Evidence) :
    (review check_d487ee24f5d7_7 e = .noneOccurred ↔
      check_d487ee24f5d7_7.prohibitions ≠ [] ∧ e.scope check_d487ee24f5d7_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d487ee24f5d7_7.prohibitions, e.occurred s = .no) ∧
    (review check_d487ee24f5d7_7 e = .prohibitedSeen ↔
      check_d487ee24f5d7_7.prohibitions ≠ [] ∧ e.scope check_d487ee24f5d7_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d487ee24f5d7_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_d487ee24f5d7_7 e
example : tests check_d487ee24f5d7_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
