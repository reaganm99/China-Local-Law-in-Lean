import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十八条（节选）　县级以上的地方各级人民代表大会会议期间，占全体代表十分之一以上的代表联名，有权依法提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。
联名路径比例下限
-/
def check_79188b42c64e_18 : Rule :=
  ⟨"县级以上的地方各级人民代表大会会议期间，占全体代表十分之一以上的代表联名，有权依法提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。", .ratio 1 10, false⟩
theorem rule_79188b42c64e_18 (e : Evidence) :
    review check_79188b42c64e_18 e = .met ↔ e.scope check_79188b42c64e_18.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_79188b42c64e_18 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_79188b42c64e_18.minimum e.total e.uniqueSigners = true :=
  met_iff check_79188b42c64e_18 e
example : tests check_79188b42c64e_18 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
