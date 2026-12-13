import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十条（节选）　物业管理区域内，物业服务企业不得为业主指定搬运、装修等特约服务，或者采取其他方式限制业主自由选择搬运、装修等服务。
单项禁止记录核对
-/
def check_19c266686d9d_30 : Rule :=
  ⟨"物业管理区域内，物业服务企业", ["不得为业主指定搬运、装修等特约服务，或者采取其他方式限制业主自由选择搬运、装修等服务"]⟩
theorem rule_19c266686d9d_30 (e : Evidence) :
    (review check_19c266686d9d_30 e = .noneOccurred ↔
      check_19c266686d9d_30.prohibitions ≠ [] ∧ e.scope check_19c266686d9d_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_19c266686d9d_30.prohibitions, e.occurred s = .no) ∧
    (review check_19c266686d9d_30 e = .prohibitedSeen ↔
      check_19c266686d9d_30.prohibitions ≠ [] ∧ e.scope check_19c266686d9d_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_19c266686d9d_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_19c266686d9d_30 e
example : tests check_19c266686d9d_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
