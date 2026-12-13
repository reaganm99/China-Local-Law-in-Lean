import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第二十条（节选）　市人民政府提出的地方性法规案和常务委员会组成人员五人以上联名提出的地方性法规案，提案人应当在常务委员会会议举行的一个月前，将地方性法规案送交常务委员会，由有关的专门委员会进行审议，提出审议意见，印发常务委员会会议。
联名路径人数下限
-/
def check_031b63057dbd_20 : Rule :=
  ⟨"市人民政府提出的地方性法规案和常务委员会组成人员五人以上联名提出的地方性法规案，提案人应当在常务委员会会议举行的一个月前，将地方性法规案送交常务委员会，由有关的专门委员会进行审议，提出审议意见，印发常务委员会会议。", .count 5, false⟩
theorem rule_031b63057dbd_20 (e : Evidence) :
    review check_031b63057dbd_20 e = .met ↔ e.scope check_031b63057dbd_20.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_031b63057dbd_20 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_031b63057dbd_20.minimum e.total e.uniqueSigners = true :=
  met_iff check_031b63057dbd_20 e
example : tests check_031b63057dbd_20 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
