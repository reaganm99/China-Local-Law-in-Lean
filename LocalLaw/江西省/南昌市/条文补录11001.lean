import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三十八条（节选）　主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。
联名路径比例下限
-/
def check_07f4f70e32f7_38 : Rule :=
  ⟨"主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。", .ratio 1 5, true⟩
theorem rule_07f4f70e32f7_38 (e : Evidence) :
    review check_07f4f70e32f7_38 e = .met ↔ e.scope check_07f4f70e32f7_38.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_07f4f70e32f7_38 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_07f4f70e32f7_38.minimum e.total e.uniqueSigners = true :=
  met_iff check_07f4f70e32f7_38 e
example : tests check_07f4f70e32f7_38 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
