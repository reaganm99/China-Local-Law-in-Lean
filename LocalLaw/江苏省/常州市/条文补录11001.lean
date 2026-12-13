import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十七条（节选）　在市人民代表大会闭会期间，市人民代表大会代表十人以上联名提出的地方性法规案，交下次市人民代表大会处理。
联名路径人数下限
-/
def check_35f278c2ae71_27 : Rule :=
  ⟨"在市人民代表大会闭会期间，市人民代表大会代表十人以上联名提出的地方性法规案，交下次市人民代表大会处理。", .count 10, false⟩
theorem rule_35f278c2ae71_27 (e : Evidence) :
    review check_35f278c2ae71_27 e = .met ↔ e.scope check_35f278c2ae71_27.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_35f278c2ae71_27 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_35f278c2ae71_27.minimum e.total e.uniqueSigners = true :=
  met_iff check_35f278c2ae71_27 e
example : tests check_35f278c2ae71_27 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
