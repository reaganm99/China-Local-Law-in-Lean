import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第五十五条（节选）　法规草案表决稿交付常务委员会会议表决前，专门委员会、常务委员会工作机构或者常务委员会组成人员五人以上联名对其中的个别意见分歧较大的重要条款书面提出异议的，经主任会议决定，可以将该重要条款提请常务委员会会议单独表决，由常务委员会全体组成人员的过半数通过后，再对法规草案表决稿进行表决。
联名路径人数下限
-/
def check_a86a5b2b49ea_55 : Rule :=
  ⟨"法规草案表决稿交付常务委员会会议表决前，专门委员会、常务委员会工作机构或者常务委员会组成人员五人以上联名对其中的个别意见分歧较大的重要条款书面提出异议的，经主任会议决定，可以将该重要条款提请常务委员会会议单独表决，由常务委员会全体组成人员的过半数通过后，再对法规草案表决稿进行表决。", .count 5, false⟩
theorem rule_a86a5b2b49ea_55 (e : Evidence) :
    review check_a86a5b2b49ea_55 e = .met ↔ e.scope check_a86a5b2b49ea_55.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_a86a5b2b49ea_55 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_a86a5b2b49ea_55.minimum e.total e.uniqueSigners = true :=
  met_iff check_a86a5b2b49ea_55 e
example : tests check_a86a5b2b49ea_55 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
