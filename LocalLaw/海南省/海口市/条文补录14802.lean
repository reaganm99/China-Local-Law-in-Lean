import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十四条（节选）　污水处理费由市水行政主管部门按照规定统一征收，实行财政专户管理，专项用于城镇污水处理设施的建设、运行和污泥处理处置，不得挪作他用。
单项禁止记录核对
-/
def check_e7d249ff2f7c_54 : Rule :=
  ⟨"污水处理费由市水行政主管部门按照规定统一征收，实行财政专户管理，专项用于城镇污水处理设施的建设、运行和污泥处理处置，", ["不得挪作他用"]⟩
theorem rule_e7d249ff2f7c_54 (e : Evidence) :
    (review check_e7d249ff2f7c_54 e = .noneOccurred ↔
      check_e7d249ff2f7c_54.prohibitions ≠ [] ∧ e.scope check_e7d249ff2f7c_54.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e7d249ff2f7c_54.prohibitions, e.occurred s = .no) ∧
    (review check_e7d249ff2f7c_54 e = .prohibitedSeen ↔
      check_e7d249ff2f7c_54.prohibitions ≠ [] ∧ e.scope check_e7d249ff2f7c_54.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e7d249ff2f7c_54.prohibitions, e.occurred s = .yes) :=
  outcomes check_e7d249ff2f7c_54 e
example : tests check_e7d249ff2f7c_54 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
