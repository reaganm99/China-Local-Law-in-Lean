import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第五条（节选）　经批准的计划和计划调整方案，非经法定程序，不得调整。
单项禁止记录核对
-/
def check_16199372f0d1_5 : Rule :=
  ⟨"经批准的计划和计划调整方案，非经法定程序，", ["不得调整"]⟩
theorem rule_16199372f0d1_5 (e : Evidence) :
    (review check_16199372f0d1_5 e = .noneOccurred ↔
      check_16199372f0d1_5.prohibitions ≠ [] ∧ e.scope check_16199372f0d1_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_16199372f0d1_5.prohibitions, e.occurred s = .no) ∧
    (review check_16199372f0d1_5 e = .prohibitedSeen ↔
      check_16199372f0d1_5.prohibitions ≠ [] ∧ e.scope check_16199372f0d1_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_16199372f0d1_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_16199372f0d1_5 e
example : tests check_16199372f0d1_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十七条（节选）　在规定的城市公共供水管道及其附属设施的地面和地下的安全保护范围内，禁止挖坑取土或者修建建筑物、构筑物等危害供水设施安全的活动。
单项禁止记录核对
-/
def check_76fc65901529_17 : Rule :=
  ⟨"在规定的城市公共供水管道及其附属设施的地面和地下的安全保护范围内，", ["禁止挖坑取土或者修建建筑物、构筑物等危害供水设施安全的活动"]⟩
theorem rule_76fc65901529_17 (e : Evidence) :
    (review check_76fc65901529_17 e = .noneOccurred ↔
      check_76fc65901529_17.prohibitions ≠ [] ∧ e.scope check_76fc65901529_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_76fc65901529_17.prohibitions, e.occurred s = .no) ∧
    (review check_76fc65901529_17 e = .prohibitedSeen ↔
      check_76fc65901529_17.prohibitions ≠ [] ∧ e.scope check_76fc65901529_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_76fc65901529_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_76fc65901529_17 e
example : tests check_76fc65901529_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十八条（节选）　火车、长途汽车进入市区，船舶进入市区内港区，禁止向铁路两侧、道路及水域倾倒废弃物。
单项禁止记录核对
-/
def check_839286ba6fc9_28 : Rule :=
  ⟨"火车、长途汽车进入市区，船舶进入市区内港区，", ["禁止向铁路两侧、道路及水域倾倒废弃物"]⟩
theorem rule_839286ba6fc9_28 (e : Evidence) :
    (review check_839286ba6fc9_28 e = .noneOccurred ↔
      check_839286ba6fc9_28.prohibitions ≠ [] ∧ e.scope check_839286ba6fc9_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_839286ba6fc9_28.prohibitions, e.occurred s = .no) ∧
    (review check_839286ba6fc9_28 e = .prohibitedSeen ↔
      check_839286ba6fc9_28.prohibitions ≠ [] ∧ e.scope check_839286ba6fc9_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_839286ba6fc9_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_839286ba6fc9_28 e
example : tests check_839286ba6fc9_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十二条（节选）　专项资金全额缴入国库，纳入同级财政预算，用于发展散装水泥、预拌混凝土和预拌砂浆事业，任何单位和个人不得截留、挤占、挪用专项资金。
单项禁止记录核对
-/
def check_1f655f44a267_22 : Rule :=
  ⟨"专项资金全额缴入国库，纳入同级财政预算，用于发展散装水泥、预拌混凝土和预拌砂浆事业，任何单位和个人", ["不得截留、挤占、挪用专项资金"]⟩
theorem rule_1f655f44a267_22 (e : Evidence) :
    (review check_1f655f44a267_22 e = .noneOccurred ↔
      check_1f655f44a267_22.prohibitions ≠ [] ∧ e.scope check_1f655f44a267_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1f655f44a267_22.prohibitions, e.occurred s = .no) ∧
    (review check_1f655f44a267_22 e = .prohibitedSeen ↔
      check_1f655f44a267_22.prohibitions ≠ [] ∧ e.scope check_1f655f44a267_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1f655f44a267_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_1f655f44a267_22 e
example : tests check_1f655f44a267_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
