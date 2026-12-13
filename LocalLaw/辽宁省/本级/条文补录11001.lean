import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十九条（节选）　在常务委员会会议期间，主任会议或者常务委员会五分之一以上组成人员联名，可以向常务委员会书面提出对本省的全国人民代表大会代表的罢免案。
联名路径比例下限
-/
def check_fce6857bffaa_29 : Rule :=
  ⟨"在常务委员会会议期间，主任会议或者常务委员会五分之一以上组成人员联名，可以向常务委员会书面提出对本省的全国人民代表大会代表的罢免案。", .ratio 1 5, false⟩
theorem rule_fce6857bffaa_29 (e : Evidence) :
    review check_fce6857bffaa_29 e = .met ↔ e.scope check_fce6857bffaa_29.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_fce6857bffaa_29 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_fce6857bffaa_29.minimum e.total e.uniqueSigners = true :=
  met_iff check_fce6857bffaa_29 e
example : tests check_fce6857bffaa_29 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十三条（节选）　居民委员会成员的正式候选人，可由居民小组或者有选举权的居民十人以上联名推荐，根据多数居民的意见确定，并在投票选举前五日张榜公布。
联名路径人数下限
-/
def check_db8fea1af39f_23 : Rule :=
  ⟨"居民委员会成员的正式候选人，可由居民小组或者有选举权的居民十人以上联名推荐，根据多数居民的意见确定，并在投票选举前五日张榜公布。", .count 10, false⟩
theorem rule_db8fea1af39f_23 (e : Evidence) :
    review check_db8fea1af39f_23 e = .met ↔ e.scope check_db8fea1af39f_23.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_db8fea1af39f_23 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_db8fea1af39f_23.minimum e.total e.uniqueSigners = true :=
  met_iff check_db8fea1af39f_23 e
example : tests check_db8fea1af39f_23 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
