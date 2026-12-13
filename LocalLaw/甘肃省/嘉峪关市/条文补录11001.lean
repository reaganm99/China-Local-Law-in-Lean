import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第二十三条（节选）　下列提案人可以向常务委员会提出地方性法规案：（一）主任会议；（二）市人民政府；（三）各专门委员会；（四）常务委员会组成人员五人以上联名。
联名路径人数下限
-/
def check_212ad163d4c3_23 : Rule :=
  ⟨"下列提案人可以向常务委员会提出地方性法规案：（一）主任会议；（二）市人民政府；（三）各专门委员会；（四）常务委员会组成人员五人以上联名。", .count 5, false⟩
theorem rule_212ad163d4c3_23 (e : Evidence) :
    review check_212ad163d4c3_23 e = .met ↔ e.scope check_212ad163d4c3_23.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_212ad163d4c3_23 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_212ad163d4c3_23.minimum e.total e.uniqueSigners = true :=
  met_iff check_212ad163d4c3_23 e
example : tests check_212ad163d4c3_23 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
