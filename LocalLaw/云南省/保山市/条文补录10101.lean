import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第二十三条（节选）　二级保护区内还禁止设置影响田园城市风貌的大型商业广告牌。
单项禁止记录核对
-/
def check_d7ca7bd1ef78_23 : Rule :=
  ⟨"二级保护区内还", ["禁止设置影响田园城市风貌的大型商业广告牌"]⟩
theorem rule_d7ca7bd1ef78_23 (e : Evidence) :
    (review check_d7ca7bd1ef78_23 e = .noneOccurred ↔
      check_d7ca7bd1ef78_23.prohibitions ≠ [] ∧ e.scope check_d7ca7bd1ef78_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d7ca7bd1ef78_23.prohibitions, e.occurred s = .no) ∧
    (review check_d7ca7bd1ef78_23 e = .prohibitedSeen ↔
      check_d7ca7bd1ef78_23.prohibitions ≠ [] ∧ e.scope check_d7ca7bd1ef78_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d7ca7bd1ef78_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_d7ca7bd1ef78_23 e
example : tests check_d7ca7bd1ef78_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
