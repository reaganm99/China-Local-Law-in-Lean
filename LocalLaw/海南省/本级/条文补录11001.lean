import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十七条（节选）　职工董事、职工监事不履行职责或者有严重过错的，经三分之一以上的职工代表或者十分之一以上职工联名提议，并经职工代表大会通过可以罢免。
联名路径比例下限
-/
def check_3d9a3046d31d_37 : Rule :=
  ⟨"职工董事、职工监事不履行职责或者有严重过错的，经三分之一以上的职工代表或者十分之一以上职工联名提议，并经职工代表大会通过可以罢免。", .ratio 1 10, false⟩
theorem rule_3d9a3046d31d_37 (e : Evidence) :
    review check_3d9a3046d31d_37 e = .met ↔ e.scope check_3d9a3046d31d_37.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_3d9a3046d31d_37 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_3d9a3046d31d_37.minimum e.total e.uniqueSigners = true :=
  met_iff check_3d9a3046d31d_37 e
example : tests check_3d9a3046d31d_37 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十一条（节选）　下列机关和人员可以向省人大常委会提出地方性法规案：（一）省人大常委会主任会议；（二）省人民政府；（三）省人民代表大会专门委员会；（四）省人大常委会组成人员五人以上联名。
联名路径人数下限
-/
def check_f96c7ddec92d_31 : Rule :=
  ⟨"下列机关和人员可以向省人大常委会提出地方性法规案：（一）省人大常委会主任会议；（二）省人民政府；（三）省人民代表大会专门委员会；（四）省人大常委会组成人员五人以上联名。", .count 5, false⟩
theorem rule_f96c7ddec92d_31 (e : Evidence) :
    review check_f96c7ddec92d_31 e = .met ↔ e.scope check_f96c7ddec92d_31.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_f96c7ddec92d_31 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_f96c7ddec92d_31.minimum e.total e.uniqueSigners = true :=
  met_iff check_f96c7ddec92d_31 e
example : tests check_f96c7ddec92d_31 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
