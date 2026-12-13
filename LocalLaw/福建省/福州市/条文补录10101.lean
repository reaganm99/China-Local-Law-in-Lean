import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十九条（节选）　本市实行雨水与污水分流，不得将生活污水排入雨水收集管网。
单项禁止记录核对
-/
def check_7b43cc60864e_29 : Rule :=
  ⟨"本市实行雨水与污水分流，", ["不得将生活污水排入雨水收集管网"]⟩
theorem rule_7b43cc60864e_29 (e : Evidence) :
    (review check_7b43cc60864e_29 e = .noneOccurred ↔
      check_7b43cc60864e_29.prohibitions ≠ [] ∧ e.scope check_7b43cc60864e_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7b43cc60864e_29.prohibitions, e.occurred s = .no) ∧
    (review check_7b43cc60864e_29 e = .prohibitedSeen ↔
      check_7b43cc60864e_29.prohibitions ≠ [] ∧ e.scope check_7b43cc60864e_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7b43cc60864e_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_7b43cc60864e_29 e
example : tests check_7b43cc60864e_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第二十四条（节选）　民办学校存续期间，出资人不得以任何方式抽逃办学投资，不得挪用办学经费。
并列禁止记录核对
-/
def check_03b79c1e8901_24 : Rule :=
  ⟨"民办学校存续期间，出资人", ["不得以任何方式抽逃办学投资", "不得挪用办学经费"]⟩
theorem rule_03b79c1e8901_24 (e : Evidence) :
    (review check_03b79c1e8901_24 e = .noneOccurred ↔
      check_03b79c1e8901_24.prohibitions ≠ [] ∧ e.scope check_03b79c1e8901_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_03b79c1e8901_24.prohibitions, e.occurred s = .no) ∧
    (review check_03b79c1e8901_24 e = .prohibitedSeen ↔
      check_03b79c1e8901_24.prohibitions ≠ [] ∧ e.scope check_03b79c1e8901_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_03b79c1e8901_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_03b79c1e8901_24 e
example : tests check_03b79c1e8901_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十二条（节选）　在闽江下游北港河段，船舶除执行公务需要外，禁止在午、夜间使用高音喇叭。
单项禁止记录核对
-/
def check_64e94754a8af_12 : Rule :=
  ⟨"在闽江下游北港河段，船舶除执行公务需要外，", ["禁止在午、夜间使用高音喇叭"]⟩
theorem rule_64e94754a8af_12 (e : Evidence) :
    (review check_64e94754a8af_12 e = .noneOccurred ↔
      check_64e94754a8af_12.prohibitions ≠ [] ∧ e.scope check_64e94754a8af_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_64e94754a8af_12.prohibitions, e.occurred s = .no) ∧
    (review check_64e94754a8af_12 e = .prohibitedSeen ↔
      check_64e94754a8af_12.prohibitions ≠ [] ∧ e.scope check_64e94754a8af_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_64e94754a8af_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_64e94754a8af_12 e
example : tests check_64e94754a8af_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十条（节选）　蔬菜基地不得抛荒，不得擅自改作它用。
并列禁止记录核对
-/
def check_32a5609c54be_20 : Rule :=
  ⟨"蔬菜基地", ["不得抛荒", "不得擅自改作它用"]⟩
theorem rule_32a5609c54be_20 (e : Evidence) :
    (review check_32a5609c54be_20 e = .noneOccurred ↔
      check_32a5609c54be_20.prohibitions ≠ [] ∧ e.scope check_32a5609c54be_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_32a5609c54be_20.prohibitions, e.occurred s = .no) ∧
    (review check_32a5609c54be_20 e = .prohibitedSeen ↔
      check_32a5609c54be_20.prohibitions ≠ [] ∧ e.scope check_32a5609c54be_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_32a5609c54be_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_32a5609c54be_20 e
example : tests check_32a5609c54be_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
