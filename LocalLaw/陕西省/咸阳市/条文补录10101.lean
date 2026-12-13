import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第十六条（节选）　加强中小微企业融资中的不合理附加费用监督检查，清理规范中小微企业融资中的不合理附加费用，禁止商业银行强制搭售产品、超公示标准收费等违规行为。
单项禁止记录核对
-/
def check_5ba6611f49a4_16 : Rule :=
  ⟨"加强中小微企业融资中的不合理附加费用监督检查，清理规范中小微企业融资中的不合理附加费用，", ["禁止商业银行强制搭售产品、超公示标准收费等违规行为"]⟩
theorem rule_5ba6611f49a4_16 (e : Evidence) :
    (review check_5ba6611f49a4_16 e = .noneOccurred ↔
      check_5ba6611f49a4_16.prohibitions ≠ [] ∧ e.scope check_5ba6611f49a4_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5ba6611f49a4_16.prohibitions, e.occurred s = .no) ∧
    (review check_5ba6611f49a4_16 e = .prohibitedSeen ↔
      check_5ba6611f49a4_16.prohibitions ≠ [] ∧ e.scope check_5ba6611f49a4_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5ba6611f49a4_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_5ba6611f49a4_16 e
example : tests check_5ba6611f49a4_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
