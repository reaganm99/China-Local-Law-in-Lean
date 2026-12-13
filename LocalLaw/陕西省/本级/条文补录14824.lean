import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十三条（节选）　〔罢免〕职工董事、职工监事不履行职责或者有严重过错的，经三分之一以上的职工代表或者十分之一以上职工联名提议，并经职工代表大会或者职工大会通过可以罢免。
联名路径比例下限
-/
def check_e69b71c6de7d_33 : Rule :=
  ⟨"〔罢免〕职工董事、职工监事不履行职责或者有严重过错的，经三分之一以上的职工代表或者十分之一以上职工联名提议，并经职工代表大会或者职工大会通过可以罢免。", .ratio 1 10, false⟩
theorem rule_e69b71c6de7d_33 (e : Evidence) :
    review check_e69b71c6de7d_33 e = .met ↔ e.scope check_e69b71c6de7d_33.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_e69b71c6de7d_33 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_e69b71c6de7d_33.minimum e.total e.uniqueSigners = true :=
  met_iff check_e69b71c6de7d_33 e
example : tests check_e69b71c6de7d_33 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
