import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第十二条（节选）　织金古城核心保护区内，除建设必要的基础设施和公共服务设施外，不得进行新建、扩建活动。
单项禁止记录核对
-/
def check_3ce9f09745cc_12 : Rule :=
  ⟨"织金古城核心保护区内，除建设必要的基础设施和公共服务设施外，", ["不得进行新建、扩建活动"]⟩
theorem rule_3ce9f09745cc_12 (e : Evidence) :
    (review check_3ce9f09745cc_12 e = .noneOccurred ↔
      check_3ce9f09745cc_12.prohibitions ≠ [] ∧ e.scope check_3ce9f09745cc_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3ce9f09745cc_12.prohibitions, e.occurred s = .no) ∧
    (review check_3ce9f09745cc_12 e = .prohibitedSeen ↔
      check_3ce9f09745cc_12.prohibitions ≠ [] ∧ e.scope check_3ce9f09745cc_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3ce9f09745cc_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_3ce9f09745cc_12 e
example : tests check_3ce9f09745cc_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
