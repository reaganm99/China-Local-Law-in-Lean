import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第九条（节选）　市人大常委会组成人员五人以上联名，向市人大常委会提出讨论、决定重大事项的议案，由市人大常委会主任会议决定是否提请常委会会议审议，或者先交市人大有关专门委员会审议、提出报告，再决定是否提请常委会会议审议。
联名路径人数下限
-/
def check_d4c2df3fc5cd_9 : Rule :=
  ⟨"市人大常委会组成人员五人以上联名，向市人大常委会提出讨论、决定重大事项的议案，由市人大常委会主任会议决定是否提请常委会会议审议，或者先交市人大有关专门委员会审议、提出报告，再决定是否提请常委会会议审议。", .count 5, false⟩
theorem rule_d4c2df3fc5cd_9 (e : Evidence) :
    review check_d4c2df3fc5cd_9 e = .met ↔ e.scope check_d4c2df3fc5cd_9.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_d4c2df3fc5cd_9 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_d4c2df3fc5cd_9.minimum e.total e.uniqueSigners = true :=
  met_iff check_d4c2df3fc5cd_9 e
example : tests check_d4c2df3fc5cd_9 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十条（节选）　市和区人民代表大会十分之一以上的代表联名，有权提议组织关于特定问题的调查委员会，由大会主席团提请大会全体会议决定。
联名路径比例下限
-/
def check_05ecc0f8c64e_20 : Rule :=
  ⟨"市和区人民代表大会十分之一以上的代表联名，有权提议组织关于特定问题的调查委员会，由大会主席团提请大会全体会议决定。", .ratio 1 10, false⟩
theorem rule_05ecc0f8c64e_20 (e : Evidence) :
    review check_05ecc0f8c64e_20 e = .met ↔ e.scope check_05ecc0f8c64e_20.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_05ecc0f8c64e_20 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_05ecc0f8c64e_20.minimum e.total e.uniqueSigners = true :=
  met_iff check_05ecc0f8c64e_20 e
example : tests check_05ecc0f8c64e_20 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
