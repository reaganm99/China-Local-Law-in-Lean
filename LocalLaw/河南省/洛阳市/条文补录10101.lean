import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十条（节选）　本市辖区内地下埋藏的一切文物，任何单位和个人不得非法挖掘和私自占有，不得变相买卖或私相授受。
并列禁止记录核对
-/
def check_12c9344db151_20 : Rule :=
  ⟨"本市辖区内地下埋藏的一切文物，任何单位和个人", ["不得非法挖掘和私自占有", "不得变相买卖或私相授受"]⟩
theorem rule_12c9344db151_20 (e : Evidence) :
    (review check_12c9344db151_20 e = .noneOccurred ↔
      check_12c9344db151_20.prohibitions ≠ [] ∧ e.scope check_12c9344db151_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_12c9344db151_20.prohibitions, e.occurred s = .no) ∧
    (review check_12c9344db151_20 e = .prohibitedSeen ↔
      check_12c9344db151_20.prohibitions ≠ [] ∧ e.scope check_12c9344db151_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_12c9344db151_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_12c9344db151_20 e
example : tests check_12c9344db151_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第四十条（节选）　国内外电影、电视摄制单位，除经批准拍摄文物专题电影、电视外，不得在文物保护区内进行其它拍摄活动。
单项禁止记录核对
-/
def check_12c9344db151_40 : Rule :=
  ⟨"国内外电影、电视摄制单位，除经批准拍摄文物专题电影、电视外，", ["不得在文物保护区内进行其它拍摄活动"]⟩
theorem rule_12c9344db151_40 (e : Evidence) :
    (review check_12c9344db151_40 e = .noneOccurred ↔
      check_12c9344db151_40.prohibitions ≠ [] ∧ e.scope check_12c9344db151_40.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_12c9344db151_40.prohibitions, e.occurred s = .no) ∧
    (review check_12c9344db151_40 e = .prohibitedSeen ↔
      check_12c9344db151_40.prohibitions ≠ [] ∧ e.scope check_12c9344db151_40.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_12c9344db151_40.prohibitions, e.occurred s = .yes) :=
  outcomes check_12c9344db151_40 e
example : tests check_12c9344db151_40 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十六条（节选）　在城市公共供水管网覆盖的区域，除对水质有特殊要求外，禁止凿井取用地下水。
单项禁止记录核对
-/
def check_a9d4d3f23301_16 : Rule :=
  ⟨"在城市公共供水管网覆盖的区域，除对水质有特殊要求外，", ["禁止凿井取用地下水"]⟩
theorem rule_a9d4d3f23301_16 (e : Evidence) :
    (review check_a9d4d3f23301_16 e = .noneOccurred ↔
      check_a9d4d3f23301_16.prohibitions ≠ [] ∧ e.scope check_a9d4d3f23301_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a9d4d3f23301_16.prohibitions, e.occurred s = .no) ∧
    (review check_a9d4d3f23301_16 e = .prohibitedSeen ↔
      check_a9d4d3f23301_16.prohibitions ≠ [] ∧ e.scope check_a9d4d3f23301_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a9d4d3f23301_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_a9d4d3f23301_16 e
example : tests check_a9d4d3f23301_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第十条（节选）　对地热水、矿泉水等稀缺水资源实施有效保护，根据资源总量和政府相关规定控制开采，严格按计划取水，严禁未经许可擅自开采。
单项禁止记录核对
-/
def check_e0e9044255aa_10 : Rule :=
  ⟨"对地热水、矿泉水等稀缺水资源实施有效保护，根据资源总量和政府相关规定控制开采，严格按计划取水，", ["严禁未经许可擅自开采"]⟩
theorem rule_e0e9044255aa_10 (e : Evidence) :
    (review check_e0e9044255aa_10 e = .noneOccurred ↔
      check_e0e9044255aa_10.prohibitions ≠ [] ∧ e.scope check_e0e9044255aa_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e0e9044255aa_10.prohibitions, e.occurred s = .no) ∧
    (review check_e0e9044255aa_10 e = .prohibitedSeen ↔
      check_e0e9044255aa_10.prohibitions ≠ [] ∧ e.scope check_e0e9044255aa_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e0e9044255aa_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_e0e9044255aa_10 e
example : tests check_e0e9044255aa_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
