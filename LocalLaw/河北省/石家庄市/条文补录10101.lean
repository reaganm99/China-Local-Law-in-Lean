import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十条（节选）　行政执法检查不得妨碍市场主体正常的生产经营活动，不得索取或者收受财物，不得牟取非法利益。
并列禁止记录核对
-/
def check_cc0a9c3d7703_50 : Rule :=
  ⟨"行政执法检查", ["不得妨碍市场主体正常的生产经营活动", "不得索取或者收受财物", "不得牟取非法利益"]⟩
theorem rule_cc0a9c3d7703_50 (e : Evidence) :
    (review check_cc0a9c3d7703_50 e = .noneOccurred ↔
      check_cc0a9c3d7703_50.prohibitions ≠ [] ∧ e.scope check_cc0a9c3d7703_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cc0a9c3d7703_50.prohibitions, e.occurred s = .no) ∧
    (review check_cc0a9c3d7703_50 e = .prohibitedSeen ↔
      check_cc0a9c3d7703_50.prohibitions ≠ [] ∧ e.scope check_cc0a9c3d7703_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cc0a9c3d7703_50.prohibitions, e.occurred s = .yes) :=
  outcomes check_cc0a9c3d7703_50 e
example : tests check_cc0a9c3d7703_50 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十七条（节选）　死者系国家工作人员或企事业单位职工的，除按上款规定处理外，所在单位不得支付丧葬费和因丧事造成的困难补助费。
单项禁止记录核对
-/
def check_dca72305f2b7_27 : Rule :=
  ⟨"死者系国家工作人员或企事业单位职工的，除按上款规定处理外，所在单位", ["不得支付丧葬费和因丧事造成的困难补助费"]⟩
theorem rule_dca72305f2b7_27 (e : Evidence) :
    (review check_dca72305f2b7_27 e = .noneOccurred ↔
      check_dca72305f2b7_27.prohibitions ≠ [] ∧ e.scope check_dca72305f2b7_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dca72305f2b7_27.prohibitions, e.occurred s = .no) ∧
    (review check_dca72305f2b7_27 e = .prohibitedSeen ↔
      check_dca72305f2b7_27.prohibitions ≠ [] ∧ e.scope check_dca72305f2b7_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dca72305f2b7_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_dca72305f2b7_27 e
example : tests check_dca72305f2b7_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十九条（节选）　重点保护区内，除必需的市政、交通、绿化园林、环卫、人防、水利和与轨道交通设施结合建设的工程，以及经规划批准的或者对现有建筑物、构筑物进行改建、扩建并依法办理许可手续的建设工程外，不得进行其他建设活动。
单项禁止记录核对
-/
def check_a4c2352d23d0_29 : Rule :=
  ⟨"重点保护区内，除必需的市政、交通、绿化园林、环卫、人防、水利和与轨道交通设施结合建设的工程，以及经规划批准的或者对现有建筑物、构筑物进行改建、扩建并依法办理许可手续的建设工程外，", ["不得进行其他建设活动"]⟩
theorem rule_a4c2352d23d0_29 (e : Evidence) :
    (review check_a4c2352d23d0_29 e = .noneOccurred ↔
      check_a4c2352d23d0_29.prohibitions ≠ [] ∧ e.scope check_a4c2352d23d0_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a4c2352d23d0_29.prohibitions, e.occurred s = .no) ∧
    (review check_a4c2352d23d0_29 e = .prohibitedSeen ↔
      check_a4c2352d23d0_29.prohibitions ≠ [] ∧ e.scope check_a4c2352d23d0_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a4c2352d23d0_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_a4c2352d23d0_29 e
example : tests check_a4c2352d23d0_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
