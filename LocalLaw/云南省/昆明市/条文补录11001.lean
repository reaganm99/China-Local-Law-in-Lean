import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十四条（节选）　市人民代表大会会议期间，市人大代表10人以上联名，向市人民代表大会提出的地方性法规案，主席团决定不列入会议议程的，按照《昆明市人民代表大会代表议案处理程序的规定》办理。
联名路径人数下限
-/
def check_ad2f08168a05_24 : Rule :=
  ⟨"市人民代表大会会议期间，市人大代表10人以上联名，向市人民代表大会提出的地方性法规案，主席团决定不列入会议议程的，按照《昆明市人民代表大会代表议案处理程序的规定》办理。", .count 10, false⟩
theorem rule_ad2f08168a05_24 (e : Evidence) :
    review check_ad2f08168a05_24 e = .met ↔ e.scope check_ad2f08168a05_24.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_ad2f08168a05_24 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_ad2f08168a05_24.minimum e.total e.uniqueSigners = true :=
  met_iff check_ad2f08168a05_24 e
example : tests check_ad2f08168a05_24 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第十条（节选）　经十分之一以上有选举权的村民或者五分之一以上村民代表联名要求公开的其他村务事项，应当公开。
联名路径比例下限
-/
def check_b486ba50a4e7_10 : Rule :=
  ⟨"经十分之一以上有选举权的村民或者五分之一以上村民代表联名要求公开的其他村务事项，应当公开。", .ratio 1 5, false⟩
theorem rule_b486ba50a4e7_10 (e : Evidence) :
    review check_b486ba50a4e7_10 e = .met ↔ e.scope check_b486ba50a4e7_10.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_b486ba50a4e7_10 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_b486ba50a4e7_10.minimum e.total e.uniqueSigners = true :=
  met_iff check_b486ba50a4e7_10 e
example : tests check_b486ba50a4e7_10 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
