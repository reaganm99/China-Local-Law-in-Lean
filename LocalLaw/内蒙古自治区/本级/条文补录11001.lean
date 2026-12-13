import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十一条（节选）　质询案在受质询机关答复以前，提质询案的代表团和十人以上联名的代表要求撤回的，经主席团同意，该质询案即行终止。
联名路径人数下限
-/
def check_f3c0ede61e6b_61 : Rule :=
  ⟨"质询案在受质询机关答复以前，提质询案的代表团和十人以上联名的代表要求撤回的，经主席团同意，该质询案即行终止。", .count 10, false⟩
theorem rule_f3c0ede61e6b_61 (e : Evidence) :
    review check_f3c0ede61e6b_61 e = .met ↔ e.scope check_f3c0ede61e6b_61.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_f3c0ede61e6b_61 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_f3c0ede61e6b_61.minimum e.total e.uniqueSigners = true :=
  met_iff check_f3c0ede61e6b_61 e
example : tests check_f3c0ede61e6b_61 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
