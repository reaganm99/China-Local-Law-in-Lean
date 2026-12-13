import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十一条（节选）　对依法设立的政府性基金、涉企行政事业性收费、涉企保证金以及实行政府定价的经营服务性收费，实行目录清单管理并向社会公开，不得收取目录清单之外的费用和保证金。
单项禁止记录核对
-/
def check_b99e924cb398_31 : Rule :=
  ⟨"对依法设立的政府性基金、涉企行政事业性收费、涉企保证金以及实行政府定价的经营服务性收费，实行目录清单管理并向社会公开，", ["不得收取目录清单之外的费用和保证金"]⟩
theorem rule_b99e924cb398_31 (e : Evidence) :
    (review check_b99e924cb398_31 e = .noneOccurred ↔
      check_b99e924cb398_31.prohibitions ≠ [] ∧ e.scope check_b99e924cb398_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b99e924cb398_31.prohibitions, e.occurred s = .no) ∧
    (review check_b99e924cb398_31 e = .prohibitedSeen ↔
      check_b99e924cb398_31.prohibitions ≠ [] ∧ e.scope check_b99e924cb398_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b99e924cb398_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_b99e924cb398_31 e
example : tests check_b99e924cb398_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十九条（节选）　民营经济组织不得伪造事实或者采用其他非法手段，骗取或者套取民营经济发展专项资金。
单项禁止记录核对
-/
def check_a9054735f30c_39 : Rule :=
  ⟨"民营经济组织", ["不得伪造事实或者采用其他非法手段，骗取或者套取民营经济发展专项资金"]⟩
theorem rule_a9054735f30c_39 (e : Evidence) :
    (review check_a9054735f30c_39 e = .noneOccurred ↔
      check_a9054735f30c_39.prohibitions ≠ [] ∧ e.scope check_a9054735f30c_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a9054735f30c_39.prohibitions, e.occurred s = .no) ∧
    (review check_a9054735f30c_39 e = .prohibitedSeen ↔
      check_a9054735f30c_39.prohibitions ≠ [] ∧ e.scope check_a9054735f30c_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a9054735f30c_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_a9054735f30c_39 e
example : tests check_a9054735f30c_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十条（节选）　法定节假日、休息日的全天，工作日的十二时至十四时、十八时至次日八时，不得在已竣工交付使用的住宅楼、商铺、办公楼等建筑物内，使用电钻、电锯、电刨、冲击钻等产生噪声污染的工具进行室内装修作业。
单项禁止记录核对
-/
def check_c18dfeedc321_30 : Rule :=
  ⟨"法定节假日、休息日的全天，工作日的十二时至十四时、十八时至次日八时，", ["不得在已竣工交付使用的住宅楼、商铺、办公楼等建筑物内，使用电钻、电锯、电刨、冲击钻等产生噪声污染的工具进行室内装修作业"]⟩
theorem rule_c18dfeedc321_30 (e : Evidence) :
    (review check_c18dfeedc321_30 e = .noneOccurred ↔
      check_c18dfeedc321_30.prohibitions ≠ [] ∧ e.scope check_c18dfeedc321_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c18dfeedc321_30.prohibitions, e.occurred s = .no) ∧
    (review check_c18dfeedc321_30 e = .prohibitedSeen ↔
      check_c18dfeedc321_30.prohibitions ≠ [] ∧ e.scope check_c18dfeedc321_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c18dfeedc321_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_c18dfeedc321_30 e
example : tests check_c18dfeedc321_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十条（节选）　对经批准占用、挖掘市政设施的施工和市政设施的养护、维修工作，任何单位或个人不得阻挠。
单项禁止记录核对
-/
def check_bf2c6b460b4e_20 : Rule :=
  ⟨"对经批准占用、挖掘市政设施的施工和市政设施的养护、维修工作，任何单位或个人", ["不得阻挠"]⟩
theorem rule_bf2c6b460b4e_20 (e : Evidence) :
    (review check_bf2c6b460b4e_20 e = .noneOccurred ↔
      check_bf2c6b460b4e_20.prohibitions ≠ [] ∧ e.scope check_bf2c6b460b4e_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bf2c6b460b4e_20.prohibitions, e.occurred s = .no) ∧
    (review check_bf2c6b460b4e_20 e = .prohibitedSeen ↔
      check_bf2c6b460b4e_20.prohibitions ≠ [] ∧ e.scope check_bf2c6b460b4e_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bf2c6b460b4e_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_bf2c6b460b4e_20 e
example : tests check_bf2c6b460b4e_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第二十六条（节选）　凡本市行政区域内的机关、团体、企业事业单位，均应根据国家和省、市有关规定，按时完成转业干部、退役士兵接收安置任务，不得拒收。
单项禁止记录核对
-/
def check_2947e2d52673_26 : Rule :=
  ⟨"凡本市行政区域内的机关、团体、企业事业单位，均应根据国家和省、市有关规定，按时完成转业干部、退役士兵接收安置任务，", ["不得拒收"]⟩
theorem rule_2947e2d52673_26 (e : Evidence) :
    (review check_2947e2d52673_26 e = .noneOccurred ↔
      check_2947e2d52673_26.prohibitions ≠ [] ∧ e.scope check_2947e2d52673_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2947e2d52673_26.prohibitions, e.occurred s = .no) ∧
    (review check_2947e2d52673_26 e = .prohibitedSeen ↔
      check_2947e2d52673_26.prohibitions ≠ [] ∧ e.scope check_2947e2d52673_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2947e2d52673_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_2947e2d52673_26 e
example : tests check_2947e2d52673_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第十五条（节选）　国有不可移动文物不得转让、抵押，不得作为企业资产经营，不得将辟为参观游览场所的国有文物保护单位及其管理机构整体交由企业管理。
并列禁止记录核对
-/
def check_c88ce677dfa7_15 : Rule :=
  ⟨"国有不可移动文物", ["不得转让、抵押", "不得作为企业资产经营", "不得将辟为参观游览场所的国有文物保护单位及其管理机构整体交由企业管理"]⟩
theorem rule_c88ce677dfa7_15 (e : Evidence) :
    (review check_c88ce677dfa7_15 e = .noneOccurred ↔
      check_c88ce677dfa7_15.prohibitions ≠ [] ∧ e.scope check_c88ce677dfa7_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c88ce677dfa7_15.prohibitions, e.occurred s = .no) ∧
    (review check_c88ce677dfa7_15 e = .prohibitedSeen ↔
      check_c88ce677dfa7_15.prohibitions ≠ [] ∧ e.scope check_c88ce677dfa7_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c88ce677dfa7_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_c88ce677dfa7_15 e
example : tests check_c88ce677dfa7_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十七条（节选）　在道路测试中的车辆，除测试人员和用于模拟货物的配重外，不得搭载其他与测试无关的人员或者货物。
单项禁止记录核对
-/
def check_58d4255729b2_17 : Rule :=
  ⟨"在道路测试中的车辆，除测试人员和用于模拟货物的配重外，", ["不得搭载其他与测试无关的人员或者货物"]⟩
theorem rule_58d4255729b2_17 (e : Evidence) :
    (review check_58d4255729b2_17 e = .noneOccurred ↔
      check_58d4255729b2_17.prohibitions ≠ [] ∧ e.scope check_58d4255729b2_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_58d4255729b2_17.prohibitions, e.occurred s = .no) ∧
    (review check_58d4255729b2_17 e = .prohibitedSeen ↔
      check_58d4255729b2_17.prohibitions ≠ [] ∧ e.scope check_58d4255729b2_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_58d4255729b2_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_58d4255729b2_17 e
example : tests check_58d4255729b2_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第十三条（节选）　统计调查方案所规定的指标涵义、调查范围、计算方法、分类目录、调查表式、统计编码等，未经批准该统计调查方案的机关同意，任何单位或者个人不得修改。
单项禁止记录核对
-/
def check_5a98621ecafb_13 : Rule :=
  ⟨"统计调查方案所规定的指标涵义、调查范围、计算方法、分类目录、调查表式、统计编码等，未经批准该统计调查方案的机关同意，任何单位或者个人", ["不得修改"]⟩
theorem rule_5a98621ecafb_13 (e : Evidence) :
    (review check_5a98621ecafb_13 e = .noneOccurred ↔
      check_5a98621ecafb_13.prohibitions ≠ [] ∧ e.scope check_5a98621ecafb_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5a98621ecafb_13.prohibitions, e.occurred s = .no) ∧
    (review check_5a98621ecafb_13 e = .prohibitedSeen ↔
      check_5a98621ecafb_13.prohibitions ≠ [] ∧ e.scope check_5a98621ecafb_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5a98621ecafb_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_5a98621ecafb_13 e
example : tests check_5a98621ecafb_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第六条（节选）　经本级人民代表大会批准的预算，非经法定程序，不得改变。
单项禁止记录核对
-/
def check_b0a200cd1d0b_6 : Rule :=
  ⟨"经本级人民代表大会批准的预算，非经法定程序，", ["不得改变"]⟩
theorem rule_b0a200cd1d0b_6 (e : Evidence) :
    (review check_b0a200cd1d0b_6 e = .noneOccurred ↔
      check_b0a200cd1d0b_6.prohibitions ≠ [] ∧ e.scope check_b0a200cd1d0b_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b0a200cd1d0b_6.prohibitions, e.occurred s = .no) ∧
    (review check_b0a200cd1d0b_6 e = .prohibitedSeen ↔
      check_b0a200cd1d0b_6.prohibitions ≠ [] ∧ e.scope check_b0a200cd1d0b_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b0a200cd1d0b_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_b0a200cd1d0b_6 e
example : tests check_b0a200cd1d0b_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
