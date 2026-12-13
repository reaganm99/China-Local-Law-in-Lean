import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十五条（节选）　在历史文化街区、历史文化名镇、历史文化名村核心保护范围内，除必要的基础设施和公共服务设施外，不得进行新建、扩建活动。
单项禁止记录核对
-/
def check_5a7a2972cd09_25 : Rule :=
  ⟨"在历史文化街区、历史文化名镇、历史文化名村核心保护范围内，除必要的基础设施和公共服务设施外，", ["不得进行新建、扩建活动"]⟩
theorem rule_5a7a2972cd09_25 (e : Evidence) :
    (review check_5a7a2972cd09_25 e = .noneOccurred ↔
      check_5a7a2972cd09_25.prohibitions ≠ [] ∧ e.scope check_5a7a2972cd09_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5a7a2972cd09_25.prohibitions, e.occurred s = .no) ∧
    (review check_5a7a2972cd09_25 e = .prohibitedSeen ↔
      check_5a7a2972cd09_25.prohibitions ≠ [] ∧ e.scope check_5a7a2972cd09_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5a7a2972cd09_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_5a7a2972cd09_25 e
example : tests check_5a7a2972cd09_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第三十二条（节选）　任何单位和个人，不得擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，妨碍机动车停放和行人通行。
单项禁止记录核对
-/
def check_5464e99e9e12_32 : Rule :=
  ⟨"任何单位和个人，", ["不得擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，妨碍机动车停放和行人通行"]⟩
theorem rule_5464e99e9e12_32 (e : Evidence) :
    (review check_5464e99e9e12_32 e = .noneOccurred ↔
      check_5464e99e9e12_32.prohibitions ≠ [] ∧ e.scope check_5464e99e9e12_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5464e99e9e12_32.prohibitions, e.occurred s = .no) ∧
    (review check_5464e99e9e12_32 e = .prohibitedSeen ↔
      check_5464e99e9e12_32.prohibitions ≠ [] ∧ e.scope check_5464e99e9e12_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5464e99e9e12_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_5464e99e9e12_32 e
example : tests check_5464e99e9e12_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第三十一条（节选）　市场信用信息采集单位不得将自然人社会信用信息采集、归集与其他服务捆绑，强迫或者变相强迫信用主体接受。
单项禁止记录核对
-/
def check_a432044acb04_31 : Rule :=
  ⟨"市场信用信息采集单位", ["不得将自然人社会信用信息采集、归集与其他服务捆绑，强迫或者变相强迫信用主体接受"]⟩
theorem rule_a432044acb04_31 (e : Evidence) :
    (review check_a432044acb04_31 e = .noneOccurred ↔
      check_a432044acb04_31.prohibitions ≠ [] ∧ e.scope check_a432044acb04_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a432044acb04_31.prohibitions, e.occurred s = .no) ∧
    (review check_a432044acb04_31 e = .prohibitedSeen ↔
      check_a432044acb04_31.prohibitions ≠ [] ∧ e.scope check_a432044acb04_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a432044acb04_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_a432044acb04_31 e
example : tests check_a432044acb04_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
