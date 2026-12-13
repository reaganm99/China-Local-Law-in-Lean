import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十一条（节选）　常务委员会五分之一以上的组成人员联名向常务委员会书面提出的对由省人民代表大会选举的个别国家机关工作人员、常务委员会任命的国家机关工作人员的撤职案和由省人民代表大会选举的全国人民代表大会个别代表的罢免案，由主任会议决定是否提请常务委员会会议审议，或者由主任会议提议，经常务委员会全体会议决定，组织调查委员会进行调查，由以后的常务委员会会议根据调查委员会的报告审议决定。
联名路径比例下限
-/
def check_f3694bfb8133_21 : Rule :=
  ⟨"常务委员会五分之一以上的组成人员联名向常务委员会书面提出的对由省人民代表大会选举的个别国家机关工作人员、常务委员会任命的国家机关工作人员的撤职案和由省人民代表大会选举的全国人民代表大会个别代表的罢免案，由主任会议决定是否提请常务委员会会议审议，或者由主任会议提议，经常务委员会全体会议决定，组织调查委员会进行调查，由以后的常务委员会会议根据调查委员会的报告审议决定。", .ratio 1 5, false⟩
theorem rule_f3694bfb8133_21 (e : Evidence) :
    review check_f3694bfb8133_21 e = .met ↔ e.scope check_f3694bfb8133_21.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_f3694bfb8133_21 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_f3694bfb8133_21.minimum e.total e.uniqueSigners = true :=
  met_iff check_f3694bfb8133_21 e
example : tests check_f3694bfb8133_21 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
