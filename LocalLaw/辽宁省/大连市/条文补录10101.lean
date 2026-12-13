import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第三十一条（节选）　限制并逐步禁止使用公共供水浇灌园林、冲刷车辆和机具。
单项禁止记录核对
-/
def check_eebe28fada6e_31 : Rule :=
  ⟨"限制并逐步", ["禁止使用公共供水浇灌园林、冲刷车辆和机具"]⟩
theorem rule_eebe28fada6e_31 (e : Evidence) :
    (review check_eebe28fada6e_31 e = .noneOccurred ↔
      check_eebe28fada6e_31.prohibitions ≠ [] ∧ e.scope check_eebe28fada6e_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eebe28fada6e_31.prohibitions, e.occurred s = .no) ∧
    (review check_eebe28fada6e_31 e = .prohibitedSeen ↔
      check_eebe28fada6e_31.prohibitions ≠ [] ∧ e.scope check_eebe28fada6e_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eebe28fada6e_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_eebe28fada6e_31 e
example : tests check_eebe28fada6e_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第二十二条（节选）　客运出租汽车营运号牌和经营资格证、车辆营运证和准运标志、驾驶员从业资格证，不得出租、出借、涂改和伪造。
单项禁止记录核对
-/
def check_968474dd1085_22 : Rule :=
  ⟨"客运出租汽车营运号牌和经营资格证、车辆营运证和准运标志、驾驶员从业资格证，", ["不得出租、出借、涂改和伪造"]⟩
theorem rule_968474dd1085_22 (e : Evidence) :
    (review check_968474dd1085_22 e = .noneOccurred ↔
      check_968474dd1085_22.prohibitions ≠ [] ∧ e.scope check_968474dd1085_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_968474dd1085_22.prohibitions, e.occurred s = .no) ∧
    (review check_968474dd1085_22 e = .prohibitedSeen ↔
      check_968474dd1085_22.prohibitions ≠ [] ∧ e.scope check_968474dd1085_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_968474dd1085_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_968474dd1085_22 e
example : tests check_968474dd1085_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十四条（节选）　《种子经营许可证》不得转让或转借他人使用，不得伪造、涂改和出租。
并列禁止记录核对
-/
def check_11720c215635_14 : Rule :=
  ⟨"《种子经营许可证》", ["不得转让或转借他人使用", "不得伪造、涂改和出租"]⟩
theorem rule_11720c215635_14 (e : Evidence) :
    (review check_11720c215635_14 e = .noneOccurred ↔
      check_11720c215635_14.prohibitions ≠ [] ∧ e.scope check_11720c215635_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11720c215635_14.prohibitions, e.occurred s = .no) ∧
    (review check_11720c215635_14 e = .prohibitedSeen ↔
      check_11720c215635_14.prohibitions ≠ [] ∧ e.scope check_11720c215635_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11720c215635_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_11720c215635_14 e
example : tests check_11720c215635_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十四条（节选）　在轨道交通地面线路及高架线路保护范围内，不得修建、设置妨碍行车瞭望和安全的建筑物、构筑物、广告牌匾，不得种植妨碍行车瞭望和安全的树木。
并列禁止记录核对
-/
def check_146540e08c10_44 : Rule :=
  ⟨"在轨道交通地面线路及高架线路保护范围内，", ["不得修建、设置妨碍行车瞭望和安全的建筑物、构筑物、广告牌匾", "不得种植妨碍行车瞭望和安全的树木"]⟩
theorem rule_146540e08c10_44 (e : Evidence) :
    (review check_146540e08c10_44 e = .noneOccurred ↔
      check_146540e08c10_44.prohibitions ≠ [] ∧ e.scope check_146540e08c10_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_146540e08c10_44.prohibitions, e.occurred s = .no) ∧
    (review check_146540e08c10_44 e = .prohibitedSeen ↔
      check_146540e08c10_44.prohibitions ≠ [] ∧ e.scope check_146540e08c10_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_146540e08c10_44.prohibitions, e.occurred s = .yes) :=
  outcomes check_146540e08c10_44 e
example : tests check_146540e08c10_44 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
