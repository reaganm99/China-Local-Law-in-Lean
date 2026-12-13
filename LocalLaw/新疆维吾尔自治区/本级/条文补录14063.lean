import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十二条（节选）　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以以书面形式向村民委员会提出罢免村民委员会成员的要求，并说明要求罢免的理由。
联名路径比例下限
-/
def check_dbf913d3f972_42 : Rule :=
  ⟨"本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以以书面形式向村民委员会提出罢免村民委员会成员的要求，并说明要求罢免的理由。", .ratio 1 3, false⟩
theorem rule_dbf913d3f972_42 (e : Evidence) :
    review check_dbf913d3f972_42 e = .met ↔ e.scope check_dbf913d3f972_42.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_dbf913d3f972_42 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_dbf913d3f972_42.minimum e.total e.uniqueSigners = true :=
  met_iff check_dbf913d3f972_42 e
example : tests check_dbf913d3f972_42 3 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
