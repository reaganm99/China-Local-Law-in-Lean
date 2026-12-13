import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第二十条（节选）　任何单位和个人不得擅自拆除、闲置、改装污染控制装置，不得擅自删除、修改远程排放管理系统中存储、处理、传输的数据。
并列禁止记录核对
-/
def check_610e69c3c7a6_20 : Rule :=
  ⟨"任何单位和个人", ["不得擅自拆除、闲置、改装污染控制装置", "不得擅自删除、修改远程排放管理系统中存储、处理、传输的数据"]⟩
theorem rule_610e69c3c7a6_20 (e : Evidence) :
    (review check_610e69c3c7a6_20 e = .noneOccurred ↔
      check_610e69c3c7a6_20.prohibitions ≠ [] ∧ e.scope check_610e69c3c7a6_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_610e69c3c7a6_20.prohibitions, e.occurred s = .no) ∧
    (review check_610e69c3c7a6_20 e = .prohibitedSeen ↔
      check_610e69c3c7a6_20.prohibitions ≠ [] ∧ e.scope check_610e69c3c7a6_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_610e69c3c7a6_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_610e69c3c7a6_20 e
example : tests check_610e69c3c7a6_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
