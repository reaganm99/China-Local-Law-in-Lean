import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十八条（节选）　旅行社不得诱骗旅游者参加旅游活动或者购买相关产品和服务，不得收受其他旅游经营者以回扣、佣金、人头费或者奖励费等各种名义给予的不正当利益。
并列禁止记录核对
-/
def check_c815a808ddc9_38 : Rule :=
  ⟨"旅行社", ["不得诱骗旅游者参加旅游活动或者购买相关产品和服务", "不得收受其他旅游经营者以回扣、佣金、人头费或者奖励费等各种名义给予的不正当利益"]⟩
theorem rule_c815a808ddc9_38 (e : Evidence) :
    (review check_c815a808ddc9_38 e = .noneOccurred ↔
      check_c815a808ddc9_38.prohibitions ≠ [] ∧ e.scope check_c815a808ddc9_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c815a808ddc9_38.prohibitions, e.occurred s = .no) ∧
    (review check_c815a808ddc9_38 e = .prohibitedSeen ↔
      check_c815a808ddc9_38.prohibitions ≠ [] ∧ e.scope check_c815a808ddc9_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c815a808ddc9_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_c815a808ddc9_38 e
example : tests check_c815a808ddc9_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第五十九条（节选）　业主交存的住宅专项维修资金归业主所有，专项用于住宅共用部位、共用设施设备保修期满后的维修和更新、改造，不得挪作他用。
单项禁止记录核对
-/
def check_a896823fe225_59 : Rule :=
  ⟨"业主交存的住宅专项维修资金归业主所有，专项用于住宅共用部位、共用设施设备保修期满后的维修和更新、改造，", ["不得挪作他用"]⟩
theorem rule_a896823fe225_59 (e : Evidence) :
    (review check_a896823fe225_59 e = .noneOccurred ↔
      check_a896823fe225_59.prohibitions ≠ [] ∧ e.scope check_a896823fe225_59.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a896823fe225_59.prohibitions, e.occurred s = .no) ∧
    (review check_a896823fe225_59 e = .prohibitedSeen ↔
      check_a896823fe225_59.prohibitions ≠ [] ∧ e.scope check_a896823fe225_59.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a896823fe225_59.prohibitions, e.occurred s = .yes) :=
  outcomes check_a896823fe225_59 e
example : tests check_a896823fe225_59 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十五条（节选）　通信、广播电视等线路设施与电力线路设施之间一般不得交叉跨越、搭挂。
单项禁止记录核对
-/
def check_c52397c7c526_25 : Rule :=
  ⟨"通信、广播电视等线路设施与电力线路设施之间一般", ["不得交叉跨越、搭挂"]⟩
theorem rule_c52397c7c526_25 (e : Evidence) :
    (review check_c52397c7c526_25 e = .noneOccurred ↔
      check_c52397c7c526_25.prohibitions ≠ [] ∧ e.scope check_c52397c7c526_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c52397c7c526_25.prohibitions, e.occurred s = .no) ∧
    (review check_c52397c7c526_25 e = .prohibitedSeen ↔
      check_c52397c7c526_25.prohibitions ≠ [] ∧ e.scope check_c52397c7c526_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c52397c7c526_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_c52397c7c526_25 e
example : tests check_c52397c7c526_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
