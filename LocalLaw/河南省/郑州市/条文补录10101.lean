import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_61601bbe5521_6 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_61601bbe5521_6 (e : Evidence) :
    (review check_61601bbe5521_6 e = .noneOccurred ↔
      check_61601bbe5521_6.prohibitions ≠ [] ∧ e.scope check_61601bbe5521_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_61601bbe5521_6.prohibitions, e.occurred s = .no) ∧
    (review check_61601bbe5521_6 e = .prohibitedSeen ↔
      check_61601bbe5521_6.prohibitions ≠ [] ∧ e.scope check_61601bbe5521_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_61601bbe5521_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_61601bbe5521_6 e
example : tests check_61601bbe5521_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十三条（节选）　行人不得在车行道上推销商品、散发宣传品及其他物品，不得实施妨碍道路交通安全的其他行为。
并列禁止记录核对
-/
def check_aa2dbb1b1725_23 : Rule :=
  ⟨"行人", ["不得在车行道上推销商品、散发宣传品及其他物品", "不得实施妨碍道路交通安全的其他行为"]⟩
theorem rule_aa2dbb1b1725_23 (e : Evidence) :
    (review check_aa2dbb1b1725_23 e = .noneOccurred ↔
      check_aa2dbb1b1725_23.prohibitions ≠ [] ∧ e.scope check_aa2dbb1b1725_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aa2dbb1b1725_23.prohibitions, e.occurred s = .no) ∧
    (review check_aa2dbb1b1725_23 e = .prohibitedSeen ↔
      check_aa2dbb1b1725_23.prohibitions ≠ [] ∧ e.scope check_aa2dbb1b1725_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aa2dbb1b1725_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_aa2dbb1b1725_23 e
example : tests check_aa2dbb1b1725_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第三十七条（节选）　监督检查不得影响被检查单位的正常生产经营活动。
单项禁止记录核对
-/
def check_679eae8673c3_37 : Rule :=
  ⟨"监督检查", ["不得影响被检查单位的正常生产经营活动"]⟩
theorem rule_679eae8673c3_37 (e : Evidence) :
    (review check_679eae8673c3_37 e = .noneOccurred ↔
      check_679eae8673c3_37.prohibitions ≠ [] ∧ e.scope check_679eae8673c3_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_679eae8673c3_37.prohibitions, e.occurred s = .no) ∧
    (review check_679eae8673c3_37 e = .prohibitedSeen ↔
      check_679eae8673c3_37.prohibitions ≠ [] ∧ e.scope check_679eae8673c3_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_679eae8673c3_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_679eae8673c3_37 e
example : tests check_679eae8673c3_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第十八条（节选）　非本市市区常住户口和未办理本市市区暂住户口证的公民，不得在本市市区发动、组织、参加市区公民的集会、游行、示威。
单项禁止记录核对
-/
def check_7acf1d803c0b_18 : Rule :=
  ⟨"非本市市区常住户口和未办理本市市区暂住户口证的公民，", ["不得在本市市区发动、组织、参加市区公民的集会、游行、示威"]⟩
theorem rule_7acf1d803c0b_18 (e : Evidence) :
    (review check_7acf1d803c0b_18 e = .noneOccurred ↔
      check_7acf1d803c0b_18.prohibitions ≠ [] ∧ e.scope check_7acf1d803c0b_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7acf1d803c0b_18.prohibitions, e.occurred s = .no) ∧
    (review check_7acf1d803c0b_18 e = .prohibitedSeen ↔
      check_7acf1d803c0b_18.prohibitions ≠ [] ∧ e.scope check_7acf1d803c0b_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7acf1d803c0b_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_7acf1d803c0b_18 e
example : tests check_7acf1d803c0b_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
