import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第七条（节选）　市人民政府、专门委员会、常委会组成人员五人以上联名和市中级人民法院、市人民检察院、各区人民代表大会常务委员会可以向常委会提出由常委会举行听证会的动议，由主任会议决定是否举行听证会，或者先交有关的专门委员会、工作委员会研究并提出意见后，再决定是否举行听证会。
联名路径人数下限
-/
def check_4c4d338f2d56_7 : Rule :=
  ⟨"市人民政府、专门委员会、常委会组成人员五人以上联名和市中级人民法院、市人民检察院、各区人民代表大会常务委员会可以向常委会提出由常委会举行听证会的动议，由主任会议决定是否举行听证会，或者先交有关的专门委员会、工作委员会研究并提出意见后，再决定是否举行听证会。", .count 5, false⟩
theorem rule_4c4d338f2d56_7 (e : Evidence) :
    review check_4c4d338f2d56_7 e = .met ↔ e.scope check_4c4d338f2d56_7.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_4c4d338f2d56_7 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_4c4d338f2d56_7.minimum e.total e.uniqueSigners = true :=
  met_iff check_4c4d338f2d56_7 e
example : tests check_4c4d338f2d56_7 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
