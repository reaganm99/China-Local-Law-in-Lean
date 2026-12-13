import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十条（节选）　非经主席团或者常务主席会议决定，会议日程不得变更。
单项禁止记录核对
-/
def check_b6a7b4277352_20 : Rule :=
  ⟨"非经主席团或者常务主席会议决定，会议日程", ["不得变更"]⟩
theorem rule_b6a7b4277352_20 (e : Evidence) :
    (review check_b6a7b4277352_20 e = .noneOccurred ↔
      check_b6a7b4277352_20.prohibitions ≠ [] ∧ e.scope check_b6a7b4277352_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b6a7b4277352_20.prohibitions, e.occurred s = .no) ∧
    (review check_b6a7b4277352_20 e = .prohibitedSeen ↔
      check_b6a7b4277352_20.prohibitions ≠ [] ∧ e.scope check_b6a7b4277352_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b6a7b4277352_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_b6a7b4277352_20 e
example : tests check_b6a7b4277352_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十一条（节选）　各级人民政府应加强民用散煤管理，禁止销售不符合民用散煤质量标准的煤炭，禁止褐煤、洗中煤、煤泥等低质劣质煤炭作为民用煤使用。
并列禁止记录核对
-/
def check_d442be7e0010_21 : Rule :=
  ⟨"各级人民政府应加强民用散煤管理，", ["禁止销售不符合民用散煤质量标准的煤炭", "禁止褐煤、洗中煤、煤泥等低质劣质煤炭作为民用煤使用"]⟩
theorem rule_d442be7e0010_21 (e : Evidence) :
    (review check_d442be7e0010_21 e = .noneOccurred ↔
      check_d442be7e0010_21.prohibitions ≠ [] ∧ e.scope check_d442be7e0010_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d442be7e0010_21.prohibitions, e.occurred s = .no) ∧
    (review check_d442be7e0010_21 e = .prohibitedSeen ↔
      check_d442be7e0010_21.prohibitions ≠ [] ∧ e.scope check_d442be7e0010_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d442be7e0010_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_d442be7e0010_21 e
example : tests check_d442be7e0010_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
