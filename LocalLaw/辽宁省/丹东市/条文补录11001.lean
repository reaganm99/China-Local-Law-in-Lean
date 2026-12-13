import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三十三条（节选）　代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关专门委员会在市人民代表大会闭会后审议。
联名路径人数下限
-/
def check_62d3c5eccecc_33 : Rule :=
  ⟨"代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关专门委员会在市人民代表大会闭会后审议。", .count 10, false⟩
theorem rule_62d3c5eccecc_33 (e : Evidence) :
    review check_62d3c5eccecc_33 e = .met ↔ e.scope check_62d3c5eccecc_33.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_62d3c5eccecc_33 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_62d3c5eccecc_33.minimum e.total e.uniqueSigners = true :=
  met_iff check_62d3c5eccecc_33 e
example : tests check_62d3c5eccecc_33 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
