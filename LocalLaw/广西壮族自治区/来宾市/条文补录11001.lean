import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第三十六条（节选）　市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、市人民代表大会常务委员会组成人员五人以上联名可以作为提案人向市人民代表大会常务委员会提出属于常务委员会职权范围的法规案。
联名路径人数下限
-/
def check_7e25c278474b_36 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、市人民代表大会常务委员会组成人员五人以上联名可以作为提案人向市人民代表大会常务委员会提出属于常务委员会职权范围的法规案。", .count 5, false⟩
theorem rule_7e25c278474b_36 (e : Evidence) :
    review check_7e25c278474b_36 e = .met ↔ e.scope check_7e25c278474b_36.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_7e25c278474b_36 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_7e25c278474b_36.minimum e.total e.uniqueSigners = true :=
  met_iff check_7e25c278474b_36 e
example : tests check_7e25c278474b_36 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
