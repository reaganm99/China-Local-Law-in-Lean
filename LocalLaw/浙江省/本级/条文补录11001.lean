import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十二条（节选）　本省出席全国人民代表大会代表的候选人，由各政党、各人民团体联合或者单独提名，代表十人以上联名也可以提名。
联名路径人数下限
-/
def check_c378060d1ceb_42 : Rule :=
  ⟨"本省出席全国人民代表大会代表的候选人，由各政党、各人民团体联合或者单独提名，代表十人以上联名也可以提名。", .count 10, false⟩
theorem rule_c378060d1ceb_42 (e : Evidence) :
    review check_c378060d1ceb_42 e = .met ↔ e.scope check_c378060d1ceb_42.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_c378060d1ceb_42 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_c378060d1ceb_42.minimum e.total e.uniqueSigners = true :=
  met_iff check_c378060d1ceb_42 e
example : tests check_c378060d1ceb_42 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十七条（节选）　列入会议议程的某项议案在交付表决以前有重大不同意见的，经五分之一以上代表联名提议，主席团可以决定，由省人民代表大会全体会议就该项议案是否交付本次会议表决的问题进行表决。
联名路径比例下限
-/
def check_c378060d1ceb_67 : Rule :=
  ⟨"列入会议议程的某项议案在交付表决以前有重大不同意见的，经五分之一以上代表联名提议，主席团可以决定，由省人民代表大会全体会议就该项议案是否交付本次会议表决的问题进行表决。", .ratio 1 5, false⟩
theorem rule_c378060d1ceb_67 (e : Evidence) :
    review check_c378060d1ceb_67 e = .met ↔ e.scope check_c378060d1ceb_67.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_c378060d1ceb_67 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_c378060d1ceb_67.minimum e.total e.uniqueSigners = true :=
  met_iff check_c378060d1ceb_67 e
example : tests check_c378060d1ceb_67 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
