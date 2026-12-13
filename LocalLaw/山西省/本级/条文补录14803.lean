import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十九条（节选）　一级公路禁止拖拉机通行。
单项禁止记录核对
-/
def check_4729a5747ba5_39 : Rule :=
  ⟨"一级公路", ["禁止拖拉机通行"]⟩
theorem rule_4729a5747ba5_39 (e : Evidence) :
    (review check_4729a5747ba5_39 e = .noneOccurred ↔
      check_4729a5747ba5_39.prohibitions ≠ [] ∧ e.scope check_4729a5747ba5_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4729a5747ba5_39.prohibitions, e.occurred s = .no) ∧
    (review check_4729a5747ba5_39 e = .prohibitedSeen ↔
      check_4729a5747ba5_39.prohibitions ≠ [] ∧ e.scope check_4729a5747ba5_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4729a5747ba5_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_4729a5747ba5_39 e
example : tests check_4729a5747ba5_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
