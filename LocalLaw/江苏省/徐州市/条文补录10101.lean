import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第二十八条（节选）　出租汽车不得从事或者变相从事道路旅客班线运输经营。
单项禁止记录核对
-/
def check_c6581baf50d3_28 : Rule :=
  ⟨"出租汽车", ["不得从事或者变相从事道路旅客班线运输经营"]⟩
theorem rule_c6581baf50d3_28 (e : Evidence) :
    (review check_c6581baf50d3_28 e = .noneOccurred ↔
      check_c6581baf50d3_28.prohibitions ≠ [] ∧ e.scope check_c6581baf50d3_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c6581baf50d3_28.prohibitions, e.occurred s = .no) ∧
    (review check_c6581baf50d3_28 e = .prohibitedSeen ↔
      check_c6581baf50d3_28.prohibitions ≠ [] ∧ e.scope check_c6581baf50d3_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c6581baf50d3_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_c6581baf50d3_28 e
example : tests check_c6581baf50d3_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第三十八条（节选）　城乡供水设施用地受法律保护，不得非法侵占或者擅自改变用途。
单项禁止记录核对
-/
def check_150bbff7aa16_38 : Rule :=
  ⟨"城乡供水设施用地受法律保护，", ["不得非法侵占或者擅自改变用途"]⟩
theorem rule_150bbff7aa16_38 (e : Evidence) :
    (review check_150bbff7aa16_38 e = .noneOccurred ↔
      check_150bbff7aa16_38.prohibitions ≠ [] ∧ e.scope check_150bbff7aa16_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_150bbff7aa16_38.prohibitions, e.occurred s = .no) ∧
    (review check_150bbff7aa16_38 e = .prohibitedSeen ↔
      check_150bbff7aa16_38.prohibitions ≠ [] ∧ e.scope check_150bbff7aa16_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_150bbff7aa16_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_150bbff7aa16_38 e
example : tests check_150bbff7aa16_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第四十二条（节选）　旅行社不得将旅游客运业务交给未取得相应客运经营资格的单位或者个人承运。
单项禁止记录核对
-/
def check_fd78f67ece92_42 : Rule :=
  ⟨"旅行社", ["不得将旅游客运业务交给未取得相应客运经营资格的单位或者个人承运"]⟩
theorem rule_fd78f67ece92_42 (e : Evidence) :
    (review check_fd78f67ece92_42 e = .noneOccurred ↔
      check_fd78f67ece92_42.prohibitions ≠ [] ∧ e.scope check_fd78f67ece92_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fd78f67ece92_42.prohibitions, e.occurred s = .no) ∧
    (review check_fd78f67ece92_42 e = .prohibitedSeen ↔
      check_fd78f67ece92_42.prohibitions ≠ [] ∧ e.scope check_fd78f67ece92_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fd78f67ece92_42.prohibitions, e.occurred s = .yes) :=
  outcomes check_fd78f67ece92_42 e
example : tests check_fd78f67ece92_42 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第九条（节选）　任何单位和个人不得擅自占用景区土地，或者改变其规划用途。
单项禁止记录核对
-/
def check_60a15d8de365_9 : Rule :=
  ⟨"任何单位和个人", ["不得擅自占用景区土地，或者改变其规划用途"]⟩
theorem rule_60a15d8de365_9 (e : Evidence) :
    (review check_60a15d8de365_9 e = .noneOccurred ↔
      check_60a15d8de365_9.prohibitions ≠ [] ∧ e.scope check_60a15d8de365_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_60a15d8de365_9.prohibitions, e.occurred s = .no) ∧
    (review check_60a15d8de365_9 e = .prohibitedSeen ↔
      check_60a15d8de365_9.prohibitions ≠ [] ∧ e.scope check_60a15d8de365_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_60a15d8de365_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_60a15d8de365_9 e
example : tests check_60a15d8de365_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
