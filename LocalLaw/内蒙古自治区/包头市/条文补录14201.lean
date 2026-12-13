import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十九条（节选）　城市规划区内的河道禁止采砂。
单项禁止记录核对
-/
def check_882f73f9d970_19 : Rule :=
  ⟨"城市规划区内的河道", ["禁止采砂"]⟩
theorem rule_882f73f9d970_19 (e : Evidence) :
    (review check_882f73f9d970_19 e = .noneOccurred ↔
      check_882f73f9d970_19.prohibitions ≠ [] ∧ e.scope check_882f73f9d970_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_882f73f9d970_19.prohibitions, e.occurred s = .no) ∧
    (review check_882f73f9d970_19 e = .prohibitedSeen ↔
      check_882f73f9d970_19.prohibitions ≠ [] ∧ e.scope check_882f73f9d970_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_882f73f9d970_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_882f73f9d970_19 e
example : tests check_882f73f9d970_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第十条（节选）　任何单位和个人无正当理由不得阻挠经依法批准的燃气工程项目的施工。
单项禁止记录核对
-/
def check_7ab5320e6888_10 : Rule :=
  ⟨"任何单位和个人无正当理由", ["不得阻挠经依法批准的燃气工程项目的施工"]⟩
theorem rule_7ab5320e6888_10 (e : Evidence) :
    (review check_7ab5320e6888_10 e = .noneOccurred ↔
      check_7ab5320e6888_10.prohibitions ≠ [] ∧ e.scope check_7ab5320e6888_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7ab5320e6888_10.prohibitions, e.occurred s = .no) ∧
    (review check_7ab5320e6888_10 e = .prohibitedSeen ↔
      check_7ab5320e6888_10.prohibitions ≠ [] ∧ e.scope check_7ab5320e6888_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7ab5320e6888_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_7ab5320e6888_10 e
example : tests check_7ab5320e6888_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第六条（节选）　要合理利用和保护土地资源，保护环境，禁止污染环境的项目进入开发区。
单项禁止记录核对
-/
def check_5fef78e1f209_6 : Rule :=
  ⟨"要合理利用和保护土地资源，保护环境，", ["禁止污染环境的项目进入开发区"]⟩
theorem rule_5fef78e1f209_6 (e : Evidence) :
    (review check_5fef78e1f209_6 e = .noneOccurred ↔
      check_5fef78e1f209_6.prohibitions ≠ [] ∧ e.scope check_5fef78e1f209_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5fef78e1f209_6.prohibitions, e.occurred s = .no) ∧
    (review check_5fef78e1f209_6 e = .prohibitedSeen ↔
      check_5fef78e1f209_6.prohibitions ≠ [] ∧ e.scope check_5fef78e1f209_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5fef78e1f209_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_5fef78e1f209_6 e
example : tests check_5fef78e1f209_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
