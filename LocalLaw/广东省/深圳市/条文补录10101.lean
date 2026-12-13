import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第五条（节选）　计划、预算一经批准，即具有法律效力，非经法定程序，不得改变。
单项禁止记录核对
-/
def check_4900fe93bf39_5 : Rule :=
  ⟨"计划、预算一经批准，即具有法律效力，非经法定程序，", ["不得改变"]⟩
theorem rule_4900fe93bf39_5 (e : Evidence) :
    (review check_4900fe93bf39_5 e = .noneOccurred ↔
      check_4900fe93bf39_5.prohibitions ≠ [] ∧ e.scope check_4900fe93bf39_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4900fe93bf39_5.prohibitions, e.occurred s = .no) ∧
    (review check_4900fe93bf39_5 e = .prohibitedSeen ↔
      check_4900fe93bf39_5.prohibitions ≠ [] ∧ e.scope check_4900fe93bf39_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4900fe93bf39_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_4900fe93bf39_5 e
example : tests check_4900fe93bf39_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十七条（节选）　法律援助机构不得因未经人民调解程序，拒绝向当事人提供法律援助。
单项禁止记录核对
-/
def check_121760d8b423_17 : Rule :=
  ⟨"法律援助机构", ["不得因未经人民调解程序，拒绝向当事人提供法律援助"]⟩
theorem rule_121760d8b423_17 (e : Evidence) :
    (review check_121760d8b423_17 e = .noneOccurred ↔
      check_121760d8b423_17.prohibitions ≠ [] ∧ e.scope check_121760d8b423_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_121760d8b423_17.prohibitions, e.occurred s = .no) ∧
    (review check_121760d8b423_17 e = .prohibitedSeen ↔
      check_121760d8b423_17.prohibitions ≠ [] ∧ e.scope check_121760d8b423_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_121760d8b423_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_121760d8b423_17 e
example : tests check_121760d8b423_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
