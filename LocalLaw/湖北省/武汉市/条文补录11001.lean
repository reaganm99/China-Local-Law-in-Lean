import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第七条（节选）　代表十人以上联名可以依照法定的条件和程序向市人民代表大会会议提出属于市人民代表大会职权范围内的议案。
联名路径人数下限
-/
def check_17f5b6d06518_7 : Rule :=
  ⟨"代表十人以上联名可以依照法定的条件和程序向市人民代表大会会议提出属于市人民代表大会职权范围内的议案。", .count 10, false⟩
theorem rule_17f5b6d06518_7 (e : Evidence) :
    review check_17f5b6d06518_7 e = .met ↔ e.scope check_17f5b6d06518_7.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_17f5b6d06518_7 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_17f5b6d06518_7.minimum e.total e.uniqueSigners = true :=
  met_iff check_17f5b6d06518_7 e
example : tests check_17f5b6d06518_7 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
