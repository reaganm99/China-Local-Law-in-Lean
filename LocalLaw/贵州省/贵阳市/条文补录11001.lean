import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第十条（节选）　提请常务委员会审议的重大事项，由常务委员会主任会议、市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，或者常务委员会组成人员5人以上联名提出。
联名路径人数下限
-/
def check_632d27a5ca05_10 : Rule :=
  ⟨"提请常务委员会审议的重大事项，由常务委员会主任会议、市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，或者常务委员会组成人员5人以上联名提出。", .count 5, false⟩
theorem rule_632d27a5ca05_10 (e : Evidence) :
    review check_632d27a5ca05_10 e = .met ↔ e.scope check_632d27a5ca05_10.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_632d27a5ca05_10 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_632d27a5ca05_10.minimum e.total e.uniqueSigners = true :=
  met_iff check_632d27a5ca05_10 e
example : tests check_632d27a5ca05_10 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
