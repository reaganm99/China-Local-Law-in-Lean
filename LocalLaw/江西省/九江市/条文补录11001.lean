import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第二十七条（节选）　市人民代表大会常务委员会组成人员五人以上联名，可以向市人民代表大会常务委员会提出地方性法规案，由市人民代表大会常务委员会主任会议决定是否列入市人民代表大会常务委员会会议议程，或者先交有关专门委员会审议、市人民代表大会常务委员会有关工作机构审查，提出是否列入会议议程的意见，再由市人民代表大会常务委员会主任会议决定是否列入会议议程。
联名路径人数下限
-/
def check_ea03e2b1a720_27 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员五人以上联名，可以向市人民代表大会常务委员会提出地方性法规案，由市人民代表大会常务委员会主任会议决定是否列入市人民代表大会常务委员会会议议程，或者先交有关专门委员会审议、市人民代表大会常务委员会有关工作机构审查，提出是否列入会议议程的意见，再由市人民代表大会常务委员会主任会议决定是否列入会议议程。", .count 5, false⟩
theorem rule_ea03e2b1a720_27 (e : Evidence) :
    review check_ea03e2b1a720_27 e = .met ↔ e.scope check_ea03e2b1a720_27.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_ea03e2b1a720_27 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_ea03e2b1a720_27.minimum e.total e.uniqueSigners = true :=
  met_iff check_ea03e2b1a720_27 e
example : tests check_ea03e2b1a720_27 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
