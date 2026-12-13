import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二十二条（节选）　贯通历史城区内部河道以及内部河道与外围水系，保护历史城区的骨干水系，合理恢复重要历史河道，不得占用、围圈、填埋、堵截水体、水面。
单项禁止记录核对
-/
def check_cb9e1d1b3a21_22 : Rule :=
  ⟨"贯通历史城区内部河道以及内部河道与外围水系，保护历史城区的骨干水系，合理恢复重要历史河道，", ["不得占用、围圈、填埋、堵截水体、水面"]⟩
theorem rule_cb9e1d1b3a21_22 (e : Evidence) :
    (review check_cb9e1d1b3a21_22 e = .noneOccurred ↔
      check_cb9e1d1b3a21_22.prohibitions ≠ [] ∧ e.scope check_cb9e1d1b3a21_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cb9e1d1b3a21_22.prohibitions, e.occurred s = .no) ∧
    (review check_cb9e1d1b3a21_22 e = .prohibitedSeen ↔
      check_cb9e1d1b3a21_22.prohibitions ≠ [] ∧ e.scope check_cb9e1d1b3a21_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cb9e1d1b3a21_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_cb9e1d1b3a21_22 e
example : tests check_cb9e1d1b3a21_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十八条（节选）　建设工程禁止使用侧向式、水平封闭式、折叠提升式等非自重自动关闭式防火卷帘。
单项禁止记录核对
-/
def check_5f98bc38da1f_18 : Rule :=
  ⟨"建设工程", ["禁止使用侧向式、水平封闭式、折叠提升式等非自重自动关闭式防火卷帘"]⟩
theorem rule_5f98bc38da1f_18 (e : Evidence) :
    (review check_5f98bc38da1f_18 e = .noneOccurred ↔
      check_5f98bc38da1f_18.prohibitions ≠ [] ∧ e.scope check_5f98bc38da1f_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f98bc38da1f_18.prohibitions, e.occurred s = .no) ∧
    (review check_5f98bc38da1f_18 e = .prohibitedSeen ↔
      check_5f98bc38da1f_18.prohibitions ≠ [] ∧ e.scope check_5f98bc38da1f_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f98bc38da1f_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_5f98bc38da1f_18 e
example : tests check_5f98bc38da1f_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十五条（节选）　用于出租的住房除厨房外，其他区域不得放置、使用瓶装液化石油气。
单项禁止记录核对
-/
def check_5f98bc38da1f_25 : Rule :=
  ⟨"用于出租的住房除厨房外，其他区域", ["不得放置、使用瓶装液化石油气"]⟩
theorem rule_5f98bc38da1f_25 (e : Evidence) :
    (review check_5f98bc38da1f_25 e = .noneOccurred ↔
      check_5f98bc38da1f_25.prohibitions ≠ [] ∧ e.scope check_5f98bc38da1f_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f98bc38da1f_25.prohibitions, e.occurred s = .no) ∧
    (review check_5f98bc38da1f_25 e = .prohibitedSeen ↔
      check_5f98bc38da1f_25.prohibitions ≠ [] ∧ e.scope check_5f98bc38da1f_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f98bc38da1f_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_5f98bc38da1f_25 e
example : tests check_5f98bc38da1f_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
