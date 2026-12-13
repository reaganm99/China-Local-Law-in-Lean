import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文节选
第八条（节选）　传统风貌建筑保护名录不得擅自调整或者撤销。
单项禁止记录核对
-/
def check_c6754fa86e76_8 : Rule :=
  ⟨"传统风貌建筑保护名录", ["不得擅自调整或者撤销"]⟩
theorem rule_c6754fa86e76_8 (e : Evidence) :
    (review check_c6754fa86e76_8 e = .noneOccurred ↔
      check_c6754fa86e76_8.prohibitions ≠ [] ∧ e.scope check_c6754fa86e76_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c6754fa86e76_8.prohibitions, e.occurred s = .no) ∧
    (review check_c6754fa86e76_8 e = .prohibitedSeen ↔
      check_c6754fa86e76_8.prohibitions ≠ [] ∧ e.scope check_c6754fa86e76_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c6754fa86e76_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_c6754fa86e76_8 e
example : tests check_c6754fa86e76_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十条（节选）　行政行为一经作出，非因法定事由并经法定程序，不得撤回、撤销、变更。
单项禁止记录核对
-/
def check_d6ee9170b8fc_10 : Rule :=
  ⟨"行政行为一经作出，非因法定事由并经法定程序，", ["不得撤回、撤销、变更"]⟩
theorem rule_d6ee9170b8fc_10 (e : Evidence) :
    (review check_d6ee9170b8fc_10 e = .noneOccurred ↔
      check_d6ee9170b8fc_10.prohibitions ≠ [] ∧ e.scope check_d6ee9170b8fc_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d6ee9170b8fc_10.prohibitions, e.occurred s = .no) ∧
    (review check_d6ee9170b8fc_10 e = .prohibitedSeen ↔
      check_d6ee9170b8fc_10.prohibitions ≠ [] ∧ e.scope check_d6ee9170b8fc_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d6ee9170b8fc_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_d6ee9170b8fc_10 e
example : tests check_d6ee9170b8fc_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十四条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点不得组织、举行宗教活动，不得接受宗教性的捐赠，不得设置用于集体宗教活动的宗教设施。
并列禁止记录核对
-/
def check_e73e734fcea9_24 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点", ["不得组织、举行宗教活动", "不得接受宗教性的捐赠", "不得设置用于集体宗教活动的宗教设施"]⟩
theorem rule_e73e734fcea9_24 (e : Evidence) :
    (review check_e73e734fcea9_24 e = .noneOccurred ↔
      check_e73e734fcea9_24.prohibitions ≠ [] ∧ e.scope check_e73e734fcea9_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e73e734fcea9_24.prohibitions, e.occurred s = .no) ∧
    (review check_e73e734fcea9_24 e = .prohibitedSeen ↔
      check_e73e734fcea9_24.prohibitions ≠ [] ∧ e.scope check_e73e734fcea9_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e73e734fcea9_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_e73e734fcea9_24 e
example : tests check_e73e734fcea9_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十一条（节选）　在省人民政府批准的禁止电动自行车上道路行驶的区域内，禁止电动自行车上道路行驶。
并列禁止记录核对
-/
def check_670724c0a563_11 : Rule :=
  ⟨"在省人民政府批准的", ["禁止电动自行车上道路行驶的区域内", "禁止电动自行车上道路行驶"]⟩
theorem rule_670724c0a563_11 (e : Evidence) :
    (review check_670724c0a563_11 e = .noneOccurred ↔
      check_670724c0a563_11.prohibitions ≠ [] ∧ e.scope check_670724c0a563_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_670724c0a563_11.prohibitions, e.occurred s = .no) ∧
    (review check_670724c0a563_11 e = .prohibitedSeen ↔
      check_670724c0a563_11.prohibitions ≠ [] ∧ e.scope check_670724c0a563_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_670724c0a563_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_670724c0a563_11 e
example : tests check_670724c0a563_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
