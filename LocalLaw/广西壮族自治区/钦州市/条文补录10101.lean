import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第十八条（节选）　传统村落核心保护区内不得进行新建、改建、扩建或者重建活动。
单项禁止记录核对
-/
def check_7e4f1afb9755_18 : Rule :=
  ⟨"传统村落核心保护区内", ["不得进行新建、改建、扩建或者重建活动"]⟩
theorem rule_7e4f1afb9755_18 (e : Evidence) :
    (review check_7e4f1afb9755_18 e = .noneOccurred ↔
      check_7e4f1afb9755_18.prohibitions ≠ [] ∧ e.scope check_7e4f1afb9755_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7e4f1afb9755_18.prohibitions, e.occurred s = .no) ∧
    (review check_7e4f1afb9755_18 e = .prohibitedSeen ↔
      check_7e4f1afb9755_18.prohibitions ≠ [] ∧ e.scope check_7e4f1afb9755_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7e4f1afb9755_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_7e4f1afb9755_18 e
example : tests check_7e4f1afb9755_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第三十条（节选）　从事废旧物品回收，车辆清洗、维修，餐饮等经营活动的单位和个人，不得倾倒和排放污泥、污水、废油、餐饮废水等废弃物污染路面和公共场地。
单项禁止记录核对
-/
def check_b837ab368e97_30 : Rule :=
  ⟨"从事废旧物品回收，车辆清洗、维修，餐饮等经营活动的单位和个人，", ["不得倾倒和排放污泥、污水、废油、餐饮废水等废弃物污染路面和公共场地"]⟩
theorem rule_b837ab368e97_30 (e : Evidence) :
    (review check_b837ab368e97_30 e = .noneOccurred ↔
      check_b837ab368e97_30.prohibitions ≠ [] ∧ e.scope check_b837ab368e97_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b837ab368e97_30.prohibitions, e.occurred s = .no) ∧
    (review check_b837ab368e97_30 e = .prohibitedSeen ↔
      check_b837ab368e97_30.prohibitions ≠ [] ∧ e.scope check_b837ab368e97_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b837ab368e97_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_b837ab368e97_30 e
example : tests check_b837ab368e97_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
