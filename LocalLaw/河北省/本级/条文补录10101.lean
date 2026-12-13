import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第九条（节选）　中小企业的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_8d41e432a84e_9 : Rule :=
  ⟨"中小企业的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_8d41e432a84e_9 (e : Evidence) :
    (review check_8d41e432a84e_9 e = .noneOccurred ↔
      check_8d41e432a84e_9.prohibitions ≠ [] ∧ e.scope check_8d41e432a84e_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8d41e432a84e_9.prohibitions, e.occurred s = .no) ∧
    (review check_8d41e432a84e_9 e = .prohibitedSeen ↔
      check_8d41e432a84e_9.prohibitions ≠ [] ∧ e.scope check_8d41e432a84e_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8d41e432a84e_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_8d41e432a84e_9 e
example : tests check_8d41e432a84e_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第八条（节选）　代表不得利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动，以此牟取个人、小团体和特定关系人的利益。
单项禁止记录核对
-/
def check_4a7ff8c618e2_8 : Rule :=
  ⟨"代表", ["不得利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动，以此牟取个人、小团体和特定关系人的利益"]⟩
theorem rule_4a7ff8c618e2_8 (e : Evidence) :
    (review check_4a7ff8c618e2_8 e = .noneOccurred ↔
      check_4a7ff8c618e2_8.prohibitions ≠ [] ∧ e.scope check_4a7ff8c618e2_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4a7ff8c618e2_8.prohibitions, e.occurred s = .no) ∧
    (review check_4a7ff8c618e2_8 e = .prohibitedSeen ↔
      check_4a7ff8c618e2_8.prohibitions ≠ [] ∧ e.scope check_4a7ff8c618e2_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4a7ff8c618e2_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_4a7ff8c618e2_8 e
example : tests check_4a7ff8c618e2_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十七条（节选）　对担任领导职务的科技人员的科技成果转化收益分配实行公开公示制度，不得利用职权侵占他人科技成果转化收益。
单项禁止记录核对
-/
def check_71bf86719977_47 : Rule :=
  ⟨"对担任领导职务的科技人员的科技成果转化收益分配实行公开公示制度，", ["不得利用职权侵占他人科技成果转化收益"]⟩
theorem rule_71bf86719977_47 (e : Evidence) :
    (review check_71bf86719977_47 e = .noneOccurred ↔
      check_71bf86719977_47.prohibitions ≠ [] ∧ e.scope check_71bf86719977_47.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_71bf86719977_47.prohibitions, e.occurred s = .no) ∧
    (review check_71bf86719977_47 e = .prohibitedSeen ↔
      check_71bf86719977_47.prohibitions ≠ [] ∧ e.scope check_71bf86719977_47.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_71bf86719977_47.prohibitions, e.occurred s = .yes) :=
  outcomes check_71bf86719977_47 e
example : tests check_71bf86719977_47 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第三十一条（节选）　原户籍在本集体经济组织的现役义务兵、符合国家有关规定的士官和大中专院校的在校生、毕业生、服刑人员，在土地承包期内，发包方不得收回或者调出其原承包地。
单项禁止记录核对
-/
def check_178af47c225c_31 : Rule :=
  ⟨"原户籍在本集体经济组织的现役义务兵、符合国家有关规定的士官和大中专院校的在校生、毕业生、服刑人员，在土地承包期内，发包方", ["不得收回或者调出其原承包地"]⟩
theorem rule_178af47c225c_31 (e : Evidence) :
    (review check_178af47c225c_31 e = .noneOccurred ↔
      check_178af47c225c_31.prohibitions ≠ [] ∧ e.scope check_178af47c225c_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_178af47c225c_31.prohibitions, e.occurred s = .no) ∧
    (review check_178af47c225c_31 e = .prohibitedSeen ↔
      check_178af47c225c_31.prohibitions ≠ [] ∧ e.scope check_178af47c225c_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_178af47c225c_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_178af47c225c_31 e
example : tests check_178af47c225c_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第十七条（节选）　用人单位招用农民工不得收取或者变相收取抵押金、保证金以及其他不合理费用，不得扣押居民身份证、居住证、驾驶证、资格证、毕业证等证件。
并列禁止记录核对
-/
def check_452f45bcf5e9_17 : Rule :=
  ⟨"用人单位招用农民工", ["不得收取或者变相收取抵押金、保证金以及其他不合理费用", "不得扣押居民身份证、居住证、驾驶证、资格证、毕业证等证件"]⟩
theorem rule_452f45bcf5e9_17 (e : Evidence) :
    (review check_452f45bcf5e9_17 e = .noneOccurred ↔
      check_452f45bcf5e9_17.prohibitions ≠ [] ∧ e.scope check_452f45bcf5e9_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_452f45bcf5e9_17.prohibitions, e.occurred s = .no) ∧
    (review check_452f45bcf5e9_17 e = .prohibitedSeen ↔
      check_452f45bcf5e9_17.prohibitions ≠ [] ∧ e.scope check_452f45bcf5e9_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_452f45bcf5e9_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_452f45bcf5e9_17 e
example : tests check_452f45bcf5e9_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第二十七条（节选）　建筑工程实行总承包的，工程总承包企业负责所承包工程农民工工资支付，不得以工程款未到位为由拖欠农民工工资。
单项禁止记录核对
-/
def check_452f45bcf5e9_27 : Rule :=
  ⟨"建筑工程实行总承包的，工程总承包企业负责所承包工程农民工工资支付，", ["不得以工程款未到位为由拖欠农民工工资"]⟩
theorem rule_452f45bcf5e9_27 (e : Evidence) :
    (review check_452f45bcf5e9_27 e = .noneOccurred ↔
      check_452f45bcf5e9_27.prohibitions ≠ [] ∧ e.scope check_452f45bcf5e9_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_452f45bcf5e9_27.prohibitions, e.occurred s = .no) ∧
    (review check_452f45bcf5e9_27 e = .prohibitedSeen ↔
      check_452f45bcf5e9_27.prohibitions ≠ [] ∧ e.scope check_452f45bcf5e9_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_452f45bcf5e9_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_452f45bcf5e9_27 e
example : tests check_452f45bcf5e9_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第十三条（节选）　任何单位和个人不得拒绝、阻碍劳动和社会保障监察人员执行公务，不得提供虚假资料或者出具伪证，不得隐匿、毁灭有关证据。
并列禁止记录核对
-/
def check_d625ad9909b8_13 : Rule :=
  ⟨"任何单位和个人", ["不得拒绝、阻碍劳动和社会保障监察人员执行公务", "不得提供虚假资料或者出具伪证", "不得隐匿、毁灭有关证据"]⟩
theorem rule_d625ad9909b8_13 (e : Evidence) :
    (review check_d625ad9909b8_13 e = .noneOccurred ↔
      check_d625ad9909b8_13.prohibitions ≠ [] ∧ e.scope check_d625ad9909b8_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d625ad9909b8_13.prohibitions, e.occurred s = .no) ∧
    (review check_d625ad9909b8_13 e = .prohibitedSeen ↔
      check_d625ad9909b8_13.prohibitions ≠ [] ∧ e.scope check_d625ad9909b8_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d625ad9909b8_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_d625ad9909b8_13 e
example : tests check_d625ad9909b8_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第三十条（节选）　因治理产生的合法权益，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_205d0eab00a0_30 : Rule :=
  ⟨"因治理产生的合法权益，任何单位和个人", ["不得侵犯"]⟩
theorem rule_205d0eab00a0_30 (e : Evidence) :
    (review check_205d0eab00a0_30 e = .noneOccurred ↔
      check_205d0eab00a0_30.prohibitions ≠ [] ∧ e.scope check_205d0eab00a0_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_205d0eab00a0_30.prohibitions, e.occurred s = .no) ∧
    (review check_205d0eab00a0_30 e = .prohibitedSeen ↔
      check_205d0eab00a0_30.prohibitions ≠ [] ∧ e.scope check_205d0eab00a0_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_205d0eab00a0_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_205d0eab00a0_30 e
example : tests check_205d0eab00a0_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第四十二条（节选）　计划经省人民代表大会审查和批准后，未经法定程序，不得调整。
单项禁止记录核对
-/
def check_d0deee9a156b_42 : Rule :=
  ⟨"计划经省人民代表大会审查和批准后，未经法定程序，", ["不得调整"]⟩
theorem rule_d0deee9a156b_42 (e : Evidence) :
    (review check_d0deee9a156b_42 e = .noneOccurred ↔
      check_d0deee9a156b_42.prohibitions ≠ [] ∧ e.scope check_d0deee9a156b_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d0deee9a156b_42.prohibitions, e.occurred s = .no) ∧
    (review check_d0deee9a156b_42 e = .prohibitedSeen ↔
      check_d0deee9a156b_42.prohibitions ≠ [] ∧ e.scope check_d0deee9a156b_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d0deee9a156b_42.prohibitions, e.occurred s = .yes) :=
  outcomes check_d0deee9a156b_42 e
example : tests check_d0deee9a156b_42 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十一条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的宗教临时活动地点不得组织、举行宗教活动，不得接受宗教性的捐赠。
并列禁止记录核对
-/
def check_111af4b3a8ea_41 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的宗教临时活动地点", ["不得组织、举行宗教活动", "不得接受宗教性的捐赠"]⟩
theorem rule_111af4b3a8ea_41 (e : Evidence) :
    (review check_111af4b3a8ea_41 e = .noneOccurred ↔
      check_111af4b3a8ea_41.prohibitions ≠ [] ∧ e.scope check_111af4b3a8ea_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_111af4b3a8ea_41.prohibitions, e.occurred s = .no) ∧
    (review check_111af4b3a8ea_41 e = .prohibitedSeen ↔
      check_111af4b3a8ea_41.prohibitions ≠ [] ∧ e.scope check_111af4b3a8ea_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_111af4b3a8ea_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_111af4b3a8ea_41 e
example : tests check_111af4b3a8ea_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第二十八条（节选）　评标委员会成员不得与任何投标人或者与招标结果有利害关系的人进行私下接触，不得收受投标人、中介人、其他利害关系人的财物或者其他好处，不得透露对投标文件的评审和比较、中标候选人的推荐情况以及与评标有关的其他情况。
并列禁止记录核对
-/
def check_8362e02d1fea_28 : Rule :=
  ⟨"评标委员会成员", ["不得与任何投标人或者与招标结果有利害关系的人进行私下接触", "不得收受投标人、中介人、其他利害关系人的财物或者其他好处", "不得透露对投标文件的评审和比较、中标候选人的推荐情况以及与评标有关的其他情况"]⟩
theorem rule_8362e02d1fea_28 (e : Evidence) :
    (review check_8362e02d1fea_28 e = .noneOccurred ↔
      check_8362e02d1fea_28.prohibitions ≠ [] ∧ e.scope check_8362e02d1fea_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8362e02d1fea_28.prohibitions, e.occurred s = .no) ∧
    (review check_8362e02d1fea_28 e = .prohibitedSeen ↔
      check_8362e02d1fea_28.prohibitions ≠ [] ∧ e.scope check_8362e02d1fea_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8362e02d1fea_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_8362e02d1fea_28 e
example : tests check_8362e02d1fea_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第三十二条（节选）　货运汽车挂车、半挂车、平板车、起重车、自动倾卸车和拖拉机挂车车厢内禁止载人。
单项禁止记录核对
-/
def check_50416c5d08e1_32 : Rule :=
  ⟨"货运汽车挂车、半挂车、平板车、起重车、自动倾卸车和拖拉机挂车车厢内", ["禁止载人"]⟩
theorem rule_50416c5d08e1_32 (e : Evidence) :
    (review check_50416c5d08e1_32 e = .noneOccurred ↔
      check_50416c5d08e1_32.prohibitions ≠ [] ∧ e.scope check_50416c5d08e1_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50416c5d08e1_32.prohibitions, e.occurred s = .no) ∧
    (review check_50416c5d08e1_32 e = .prohibitedSeen ↔
      check_50416c5d08e1_32.prohibitions ≠ [] ∧ e.scope check_50416c5d08e1_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50416c5d08e1_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_50416c5d08e1_32 e
example : tests check_50416c5d08e1_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十二条（节选）　物业服务经营者与业主签订物业服务合同，不得在法律、行政法规规定的事由外，约定停水、停电、停暖、停气等内容。
单项禁止记录核对
-/
def check_e832468b6ebf_32 : Rule :=
  ⟨"物业服务经营者与业主签订物业服务合同，", ["不得在法律、行政法规规定的事由外，约定停水、停电、停暖、停气等内容"]⟩
theorem rule_e832468b6ebf_32 (e : Evidence) :
    (review check_e832468b6ebf_32 e = .noneOccurred ↔
      check_e832468b6ebf_32.prohibitions ≠ [] ∧ e.scope check_e832468b6ebf_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e832468b6ebf_32.prohibitions, e.occurred s = .no) ∧
    (review check_e832468b6ebf_32 e = .prohibitedSeen ↔
      check_e832468b6ebf_32.prohibitions ≠ [] ∧ e.scope check_e832468b6ebf_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e832468b6ebf_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_e832468b6ebf_32 e
example : tests check_e832468b6ebf_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十二条（节选）　矿山企业和个体采矿户不得以任何形式擅自允许其他单位或个人开采其矿区范围内的矿产资源。
单项禁止记录核对
-/
def check_b5e7776a47e1_22 : Rule :=
  ⟨"矿山企业和个体采矿户", ["不得以任何形式擅自允许其他单位或个人开采其矿区范围内的矿产资源"]⟩
theorem rule_b5e7776a47e1_22 (e : Evidence) :
    (review check_b5e7776a47e1_22 e = .noneOccurred ↔
      check_b5e7776a47e1_22.prohibitions ≠ [] ∧ e.scope check_b5e7776a47e1_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b5e7776a47e1_22.prohibitions, e.occurred s = .no) ∧
    (review check_b5e7776a47e1_22 e = .prohibitedSeen ↔
      check_b5e7776a47e1_22.prohibitions ≠ [] ∧ e.scope check_b5e7776a47e1_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b5e7776a47e1_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_b5e7776a47e1_22 e
example : tests check_b5e7776a47e1_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十三条（节选）　小作坊不得接受委托生产加工或者分装食品。
单项禁止记录核对
-/
def check_aa22771d1c87_23 : Rule :=
  ⟨"小作坊", ["不得接受委托生产加工或者分装食品"]⟩
theorem rule_aa22771d1c87_23 (e : Evidence) :
    (review check_aa22771d1c87_23 e = .noneOccurred ↔
      check_aa22771d1c87_23.prohibitions ≠ [] ∧ e.scope check_aa22771d1c87_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aa22771d1c87_23.prohibitions, e.occurred s = .no) ∧
    (review check_aa22771d1c87_23 e = .prohibitedSeen ↔
      check_aa22771d1c87_23.prohibitions ≠ [] ∧ e.scope check_aa22771d1c87_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aa22771d1c87_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_aa22771d1c87_23 e
example : tests check_aa22771d1c87_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
