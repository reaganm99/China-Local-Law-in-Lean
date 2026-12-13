import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十条（节选）　下列机关、单位或者人员，可以作为提案人向自治区人民代表大会常务委员会提出属于常务委员会职权范围的法规案：（一）自治区人民代表大会常务委员会主任会议；（二）自治区人民政府；（三）自治区人民代表大会各专门委员会；（四）自治区人民代表大会常务委员会组成人员五人以上联名。
联名路径人数下限
-/
def check_0c4bde179be1_30 : Rule :=
  ⟨"下列机关、单位或者人员，可以作为提案人向自治区人民代表大会常务委员会提出属于常务委员会职权范围的法规案：（一）自治区人民代表大会常务委员会主任会议；（二）自治区人民政府；（三）自治区人民代表大会各专门委员会；（四）自治区人民代表大会常务委员会组成人员五人以上联名。", .count 5, false⟩
theorem rule_0c4bde179be1_30 (e : Evidence) :
    review check_0c4bde179be1_30 e = .met ↔ e.scope check_0c4bde179be1_30.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_0c4bde179be1_30 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_0c4bde179be1_30.minimum e.total e.uniqueSigners = true :=
  met_iff check_0c4bde179be1_30 e
example : tests check_0c4bde179be1_30 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
