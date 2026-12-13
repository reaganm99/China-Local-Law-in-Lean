import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十六条（节选）　本省出席全国人民代表大会代表的候选人，由各政党、各人民团体联合或者单独提名，代表十人以上联名也可以提名。
联名路径人数下限
-/
def check_12b985e4e692_36 : Rule :=
  ⟨"本省出席全国人民代表大会代表的候选人，由各政党、各人民团体联合或者单独提名，代表十人以上联名也可以提名。", .count 10, false⟩
theorem rule_12b985e4e692_36 (e : Evidence) :
    review check_12b985e4e692_36 e = .met ↔ e.scope check_12b985e4e692_36.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_12b985e4e692_36 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_12b985e4e692_36.minimum e.total e.uniqueSigners = true :=
  met_iff check_12b985e4e692_36 e
example : tests check_12b985e4e692_36 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第三十七条（节选）　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以书面提出罢免村民委员会成员的要求，并说明要求罢免的理由。
联名路径比例下限
-/
def check_6171613955d9_37 : Rule :=
  ⟨"本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以书面提出罢免村民委员会成员的要求，并说明要求罢免的理由。", .ratio 1 3, false⟩
theorem rule_6171613955d9_37 (e : Evidence) :
    review check_6171613955d9_37 e = .met ↔ e.scope check_6171613955d9_37.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6171613955d9_37 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6171613955d9_37.minimum e.total e.uniqueSigners = true :=
  met_iff check_6171613955d9_37 e
example : tests check_6171613955d9_37 3 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
