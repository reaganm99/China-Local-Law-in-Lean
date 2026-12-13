import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第十条（节选）　经公布的永久保护绿地，除国家批准的重大建设工程的需要以及法律、行政法规规定的情形外，任何单位和个人不得擅自改变其范围和用途。
单项禁止记录核对
-/
def check_5beb8b9688e2_10 : Rule :=
  ⟨"经公布的永久保护绿地，除国家批准的重大建设工程的需要以及法律、行政法规规定的情形外，任何单位和个人", ["不得擅自改变其范围和用途"]⟩
theorem rule_5beb8b9688e2_10 (e : Evidence) :
    (review check_5beb8b9688e2_10 e = .noneOccurred ↔
      check_5beb8b9688e2_10.prohibitions ≠ [] ∧ e.scope check_5beb8b9688e2_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5beb8b9688e2_10.prohibitions, e.occurred s = .no) ∧
    (review check_5beb8b9688e2_10 e = .prohibitedSeen ↔
      check_5beb8b9688e2_10.prohibitions ≠ [] ∧ e.scope check_5beb8b9688e2_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5beb8b9688e2_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_5beb8b9688e2_10 e
example : tests check_5beb8b9688e2_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第二十条（节选）　特种用途林中的名胜古迹和革命纪念地的林木、自然保护区的森林，严禁采伐。
单项禁止记录核对
-/
def check_f3bf2095b7ad_20 : Rule :=
  ⟨"特种用途林中的名胜古迹和革命纪念地的林木、自然保护区的森林，", ["严禁采伐"]⟩
theorem rule_f3bf2095b7ad_20 (e : Evidence) :
    (review check_f3bf2095b7ad_20 e = .noneOccurred ↔
      check_f3bf2095b7ad_20.prohibitions ≠ [] ∧ e.scope check_f3bf2095b7ad_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f3bf2095b7ad_20.prohibitions, e.occurred s = .no) ∧
    (review check_f3bf2095b7ad_20 e = .prohibitedSeen ↔
      check_f3bf2095b7ad_20.prohibitions ≠ [] ∧ e.scope check_f3bf2095b7ad_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f3bf2095b7ad_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_f3bf2095b7ad_20 e
example : tests check_f3bf2095b7ad_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
