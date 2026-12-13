import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十九条（节选）　信息基础设施经营者不得与项目建设单位、物业服务企业、业主委员会等签署排他性、垄断性协议，或者以其他方式实施排他性、垄断性行为。
单项禁止记录核对
-/
def check_bc6261e59dc5_19 : Rule :=
  ⟨"信息基础设施经营者", ["不得与项目建设单位、物业服务企业、业主委员会等签署排他性、垄断性协议，或者以其他方式实施排他性、垄断性行为"]⟩
theorem rule_bc6261e59dc5_19 (e : Evidence) :
    (review check_bc6261e59dc5_19 e = .noneOccurred ↔
      check_bc6261e59dc5_19.prohibitions ≠ [] ∧ e.scope check_bc6261e59dc5_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bc6261e59dc5_19.prohibitions, e.occurred s = .no) ∧
    (review check_bc6261e59dc5_19 e = .prohibitedSeen ↔
      check_bc6261e59dc5_19.prohibitions ≠ [] ∧ e.scope check_bc6261e59dc5_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bc6261e59dc5_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_bc6261e59dc5_19 e
example : tests check_bc6261e59dc5_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
