import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第十五条（节选）　张家口堡保护范围内不得建设污染文物保护单位、历史建筑及其环境的设施，不得进行可能影响文物保护单位、历史建筑安全及其环境的活动。
并列禁止记录核对
-/
def check_31bb5a12b321_15 : Rule :=
  ⟨"张家口堡保护范围内", ["不得建设污染文物保护单位、历史建筑及其环境的设施", "不得进行可能影响文物保护单位、历史建筑安全及其环境的活动"]⟩
theorem rule_31bb5a12b321_15 (e : Evidence) :
    (review check_31bb5a12b321_15 e = .noneOccurred ↔
      check_31bb5a12b321_15.prohibitions ≠ [] ∧ e.scope check_31bb5a12b321_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_31bb5a12b321_15.prohibitions, e.occurred s = .no) ∧
    (review check_31bb5a12b321_15 e = .prohibitedSeen ↔
      check_31bb5a12b321_15.prohibitions ≠ [] ∧ e.scope check_31bb5a12b321_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_31bb5a12b321_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_31bb5a12b321_15 e
example : tests check_31bb5a12b321_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十三条（节选）　对驶离施工现场的车辆进行有效冲洗清理，确保车辆清洁，不得污染路面。
单项禁止记录核对
-/
def check_7241e41a0088_33 : Rule :=
  ⟨"对驶离施工现场的车辆进行有效冲洗清理，确保车辆清洁，", ["不得污染路面"]⟩
theorem rule_7241e41a0088_33 (e : Evidence) :
    (review check_7241e41a0088_33 e = .noneOccurred ↔
      check_7241e41a0088_33.prohibitions ≠ [] ∧ e.scope check_7241e41a0088_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7241e41a0088_33.prohibitions, e.occurred s = .no) ∧
    (review check_7241e41a0088_33 e = .prohibitedSeen ↔
      check_7241e41a0088_33.prohibitions ≠ [] ∧ e.scope check_7241e41a0088_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7241e41a0088_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_7241e41a0088_33 e
example : tests check_7241e41a0088_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十七条（节选）　依法已投入使用的公共、专用停车场，任何单位和个人不得擅自停止使用或者改变用途，不得擅自将公共停车泊位改变为专用停车泊位。
并列禁止记录核对
-/
def check_7ffe1730425c_17 : Rule :=
  ⟨"依法已投入使用的公共、专用停车场，任何单位和个人", ["不得擅自停止使用或者改变用途", "不得擅自将公共停车泊位改变为专用停车泊位"]⟩
theorem rule_7ffe1730425c_17 (e : Evidence) :
    (review check_7ffe1730425c_17 e = .noneOccurred ↔
      check_7ffe1730425c_17.prohibitions ≠ [] ∧ e.scope check_7ffe1730425c_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7ffe1730425c_17.prohibitions, e.occurred s = .no) ∧
    (review check_7ffe1730425c_17 e = .prohibitedSeen ↔
      check_7ffe1730425c_17.prohibitions ≠ [] ∧ e.scope check_7ffe1730425c_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7ffe1730425c_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_7ffe1730425c_17 e
example : tests check_7ffe1730425c_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第二十一条（节选）　业主行使权利不得危及物业的安全，不得损害其他业主的合法权益。
并列禁止记录核对
-/
def check_499e39475d2a_21 : Rule :=
  ⟨"业主行使权利", ["不得危及物业的安全", "不得损害其他业主的合法权益"]⟩
theorem rule_499e39475d2a_21 (e : Evidence) :
    (review check_499e39475d2a_21 e = .noneOccurred ↔
      check_499e39475d2a_21.prohibitions ≠ [] ∧ e.scope check_499e39475d2a_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_499e39475d2a_21.prohibitions, e.occurred s = .no) ∧
    (review check_499e39475d2a_21 e = .prohibitedSeen ↔
      check_499e39475d2a_21.prohibitions ≠ [] ∧ e.scope check_499e39475d2a_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_499e39475d2a_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_499e39475d2a_21 e
example : tests check_499e39475d2a_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
