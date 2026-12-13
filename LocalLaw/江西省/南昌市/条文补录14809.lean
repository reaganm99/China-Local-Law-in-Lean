import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十九条（节选）　地方性法规的解释不得与地方性法规原意相违背。
单项禁止记录核对
-/
def check_3147a4f1ca12_59 : Rule :=
  ⟨"地方性法规的解释", ["不得与地方性法规原意相违背"]⟩
theorem rule_3147a4f1ca12_59 (e : Evidence) :
    (review check_3147a4f1ca12_59 e = .noneOccurred ↔
      check_3147a4f1ca12_59.prohibitions ≠ [] ∧ e.scope check_3147a4f1ca12_59.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3147a4f1ca12_59.prohibitions, e.occurred s = .no) ∧
    (review check_3147a4f1ca12_59 e = .prohibitedSeen ↔
      check_3147a4f1ca12_59.prohibitions ≠ [] ∧ e.scope check_3147a4f1ca12_59.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3147a4f1ca12_59.prohibitions, e.occurred s = .yes) :=
  outcomes check_3147a4f1ca12_59 e
example : tests check_3147a4f1ca12_59 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第二十七条（节选）　铁轮式、履带式机动车辆，未经防汛指挥机构批准，不得在堤上行驶。
单项禁止记录核对
-/
def check_0baf3510cd0c_27 : Rule :=
  ⟨"铁轮式、履带式机动车辆，未经防汛指挥机构批准，", ["不得在堤上行驶"]⟩
theorem rule_0baf3510cd0c_27 (e : Evidence) :
    (review check_0baf3510cd0c_27 e = .noneOccurred ↔
      check_0baf3510cd0c_27.prohibitions ≠ [] ∧ e.scope check_0baf3510cd0c_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0baf3510cd0c_27.prohibitions, e.occurred s = .no) ∧
    (review check_0baf3510cd0c_27 e = .prohibitedSeen ↔
      check_0baf3510cd0c_27.prohibitions ≠ [] ∧ e.scope check_0baf3510cd0c_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0baf3510cd0c_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_0baf3510cd0c_27 e
example : tests check_0baf3510cd0c_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十五条（节选）　保存的藏品、文献资料，禁止出卖和赠送。
单项禁止记录核对
-/
def check_93f65d7999e0_15 : Rule :=
  ⟨"保存的藏品、文献资料，", ["禁止出卖和赠送"]⟩
theorem rule_93f65d7999e0_15 (e : Evidence) :
    (review check_93f65d7999e0_15 e = .noneOccurred ↔
      check_93f65d7999e0_15.prohibitions ≠ [] ∧ e.scope check_93f65d7999e0_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_93f65d7999e0_15.prohibitions, e.occurred s = .no) ∧
    (review check_93f65d7999e0_15 e = .prohibitedSeen ↔
      check_93f65d7999e0_15.prohibitions ≠ [] ∧ e.scope check_93f65d7999e0_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_93f65d7999e0_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_93f65d7999e0_15 e
example : tests check_93f65d7999e0_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
