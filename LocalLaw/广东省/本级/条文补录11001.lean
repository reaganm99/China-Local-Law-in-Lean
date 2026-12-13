import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十六条（节选）　常务委员会组成人员五人以上联名，对列入会议议程的议案以及决议、决定草案可以在表决前提出书面修正案，由主任会议决定是否提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，或者先委托有关工作委员会进行初步审查，再由主任会议决定是否提请常务委员会会议审议。
联名路径人数下限
-/
def check_b244498400a5_26 : Rule :=
  ⟨"常务委员会组成人员五人以上联名，对列入会议议程的议案以及决议、决定草案可以在表决前提出书面修正案，由主任会议决定是否提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，或者先委托有关工作委员会进行初步审查，再由主任会议决定是否提请常务委员会会议审议。", .count 5, false⟩
theorem rule_b244498400a5_26 (e : Evidence) :
    review check_b244498400a5_26 e = .met ↔ e.scope check_b244498400a5_26.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_b244498400a5_26 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_b244498400a5_26.minimum e.total e.uniqueSigners = true :=
  met_iff check_b244498400a5_26 e
example : tests check_b244498400a5_26 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十五条（节选）　代表十人以上联名，对列入会议议程的议案以及决议、决定草案可以在表决前提出书面修正案，由主席团先交有关专门委员会审议、提出是否列入会议议程的意见，再由主席团审议决定是否提请大会审议。
联名路径人数下限
-/
def check_716516e12e56_25 : Rule :=
  ⟨"代表十人以上联名，对列入会议议程的议案以及决议、决定草案可以在表决前提出书面修正案，由主席团先交有关专门委员会审议、提出是否列入会议议程的意见，再由主席团审议决定是否提请大会审议。", .count 10, false⟩
theorem rule_716516e12e56_25 (e : Evidence) :
    review check_716516e12e56_25 e = .met ↔ e.scope check_716516e12e56_25.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_716516e12e56_25 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_716516e12e56_25.minimum e.total e.uniqueSigners = true :=
  met_iff check_716516e12e56_25 e
example : tests check_716516e12e56_25 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十四条（节选）　县级以上的地方各级人民代表大会会议期间，全体代表十分之一以上书面联名，有权依法提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。
联名路径比例下限
-/
def check_50cc24033005_14 : Rule :=
  ⟨"县级以上的地方各级人民代表大会会议期间，全体代表十分之一以上书面联名，有权依法提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。", .ratio 1 10, true⟩
theorem rule_50cc24033005_14 (e : Evidence) :
    review check_50cc24033005_14 e = .met ↔ e.scope check_50cc24033005_14.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_50cc24033005_14 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_50cc24033005_14.minimum e.total e.uniqueSigners = true :=
  met_iff check_50cc24033005_14 e
example : tests check_50cc24033005_14 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
