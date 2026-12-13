import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十一条（节选）　代表十人以上联名，可以在主席团规定的时限内向大会提出属于省人民代表大会职权范围内的议案，由主席团决定是否列入大会议程，或者先交有关的专门委员会审议，提出是否列入大会议程的意见，再由主席团决定是否列入大会议程。
联名路径人数下限
-/
def check_39dd36ea59f5_21 : Rule :=
  ⟨"代表十人以上联名，可以在主席团规定的时限内向大会提出属于省人民代表大会职权范围内的议案，由主席团决定是否列入大会议程，或者先交有关的专门委员会审议，提出是否列入大会议程的意见，再由主席团决定是否列入大会议程。", .count 10, false⟩
theorem rule_39dd36ea59f5_21 (e : Evidence) :
    review check_39dd36ea59f5_21 e = .met ↔ e.scope check_39dd36ea59f5_21.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_39dd36ea59f5_21 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_39dd36ea59f5_21.minimum e.total e.uniqueSigners = true :=
  met_iff check_39dd36ea59f5_21 e
example : tests check_39dd36ea59f5_21 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
