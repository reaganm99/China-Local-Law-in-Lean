import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十三条（节选）　幼儿园除收取保育教育费、伙食费、夜间住宿费等国家、省、市明确规定的项目外，不得以任何名义收取其他费用。
单项禁止记录核对
-/
def check_fc7537a5f477_13 : Rule :=
  ⟨"幼儿园除收取保育教育费、伙食费、夜间住宿费等国家、省、市明确规定的项目外，", ["不得以任何名义收取其他费用"]⟩
theorem rule_fc7537a5f477_13 (e : Evidence) :
    (review check_fc7537a5f477_13 e = .noneOccurred ↔
      check_fc7537a5f477_13.prohibitions ≠ [] ∧ e.scope check_fc7537a5f477_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fc7537a5f477_13.prohibitions, e.occurred s = .no) ∧
    (review check_fc7537a5f477_13 e = .prohibitedSeen ↔
      check_fc7537a5f477_13.prohibitions ≠ [] ∧ e.scope check_fc7537a5f477_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fc7537a5f477_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_fc7537a5f477_13 e
example : tests check_fc7537a5f477_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十六条（节选）　民营经济组织的财产权、经营权以及法定代表人、实际控制人、主要管理人员、关键技术人员等的人身权、财产权等合法权益受到法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_ff4d8589746a_26 : Rule :=
  ⟨"民营经济组织的财产权、经营权以及法定代表人、实际控制人、主要管理人员、关键技术人员等的人身权、财产权等合法权益受到法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_ff4d8589746a_26 (e : Evidence) :
    (review check_ff4d8589746a_26 e = .noneOccurred ↔
      check_ff4d8589746a_26.prohibitions ≠ [] ∧ e.scope check_ff4d8589746a_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ff4d8589746a_26.prohibitions, e.occurred s = .no) ∧
    (review check_ff4d8589746a_26 e = .prohibitedSeen ↔
      check_ff4d8589746a_26.prohibitions ≠ [] ∧ e.scope check_ff4d8589746a_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ff4d8589746a_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_ff4d8589746a_26 e
example : tests check_ff4d8589746a_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
