import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十九条（节选）　职工一方协商代表在履行平等协商职责期间，除法定情形之外，企业不得与其解除劳动合同。
单项禁止记录核对
-/
def check_fbb1087d55a0_39 : Rule :=
  ⟨"职工一方协商代表在履行平等协商职责期间，除法定情形之外，企业", ["不得与其解除劳动合同"]⟩
theorem rule_fbb1087d55a0_39 (e : Evidence) :
    (review check_fbb1087d55a0_39 e = .noneOccurred ↔
      check_fbb1087d55a0_39.prohibitions ≠ [] ∧ e.scope check_fbb1087d55a0_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fbb1087d55a0_39.prohibitions, e.occurred s = .no) ∧
    (review check_fbb1087d55a0_39 e = .prohibitedSeen ↔
      check_fbb1087d55a0_39.prohibitions ≠ [] ∧ e.scope check_fbb1087d55a0_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fbb1087d55a0_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_fbb1087d55a0_39 e
example : tests check_fbb1087d55a0_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十五条（节选）　职工董事、职工监事在任职期内，除法定情形之外，公司不得与其解除劳动合同。
单项禁止记录核对
-/
def check_fbb1087d55a0_45 : Rule :=
  ⟨"职工董事、职工监事在任职期内，除法定情形之外，公司", ["不得与其解除劳动合同"]⟩
theorem rule_fbb1087d55a0_45 (e : Evidence) :
    (review check_fbb1087d55a0_45 e = .noneOccurred ↔
      check_fbb1087d55a0_45.prohibitions ≠ [] ∧ e.scope check_fbb1087d55a0_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fbb1087d55a0_45.prohibitions, e.occurred s = .no) ∧
    (review check_fbb1087d55a0_45 e = .prohibitedSeen ↔
      check_fbb1087d55a0_45.prohibitions ≠ [] ∧ e.scope check_fbb1087d55a0_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fbb1087d55a0_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_fbb1087d55a0_45 e
example : tests check_fbb1087d55a0_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第十五条（节选）　体育活动的经营者的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_70f79fc066e5_15 : Rule :=
  ⟨"体育活动的经营者的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_70f79fc066e5_15 (e : Evidence) :
    (review check_70f79fc066e5_15 e = .noneOccurred ↔
      check_70f79fc066e5_15.prohibitions ≠ [] ∧ e.scope check_70f79fc066e5_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_70f79fc066e5_15.prohibitions, e.occurred s = .no) ∧
    (review check_70f79fc066e5_15 e = .prohibitedSeen ↔
      check_70f79fc066e5_15.prohibitions ≠ [] ∧ e.scope check_70f79fc066e5_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_70f79fc066e5_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_70f79fc066e5_15 e
example : tests check_70f79fc066e5_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第二十条（节选）　在省人民政府依法划定的地下水禁止开采区内，禁止取用地下水。
并列禁止记录核对
-/
def check_c565a1d273ee_20 : Rule :=
  ⟨"在省人民政府依法划定的地下水", ["禁止开采区内", "禁止取用地下水"]⟩
theorem rule_c565a1d273ee_20 (e : Evidence) :
    (review check_c565a1d273ee_20 e = .noneOccurred ↔
      check_c565a1d273ee_20.prohibitions ≠ [] ∧ e.scope check_c565a1d273ee_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c565a1d273ee_20.prohibitions, e.occurred s = .no) ∧
    (review check_c565a1d273ee_20 e = .prohibitedSeen ↔
      check_c565a1d273ee_20.prohibitions ≠ [] ∧ e.scope check_c565a1d273ee_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c565a1d273ee_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_c565a1d273ee_20 e
example : tests check_c565a1d273ee_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第七十一条（节选）　没有法律、行政法规、地方性法规的依据，市人民政府规章不得设定减损公民、法人和其他组织权利或者增加其义务的规范。
单项禁止记录核对
-/
def check_3c64ec771c33_71 : Rule :=
  ⟨"没有法律、行政法规、地方性法规的依据，市人民政府规章", ["不得设定减损公民、法人和其他组织权利或者增加其义务的规范"]⟩
theorem rule_3c64ec771c33_71 (e : Evidence) :
    (review check_3c64ec771c33_71 e = .noneOccurred ↔
      check_3c64ec771c33_71.prohibitions ≠ [] ∧ e.scope check_3c64ec771c33_71.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3c64ec771c33_71.prohibitions, e.occurred s = .no) ∧
    (review check_3c64ec771c33_71 e = .prohibitedSeen ↔
      check_3c64ec771c33_71.prohibitions ≠ [] ∧ e.scope check_3c64ec771c33_71.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3c64ec771c33_71.prohibitions, e.occurred s = .yes) :=
  outcomes check_3c64ec771c33_71 e
example : tests check_3c64ec771c33_71 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二十五条（节选）　城市供水设施抢修时，有关单位和个人应予以配合，不得阻挠或者干扰抢修工作的进行。
单项禁止记录核对
-/
def check_ae05c865e4a8_25 : Rule :=
  ⟨"城市供水设施抢修时，有关单位和个人应予以配合，", ["不得阻挠或者干扰抢修工作的进行"]⟩
theorem rule_ae05c865e4a8_25 (e : Evidence) :
    (review check_ae05c865e4a8_25 e = .noneOccurred ↔
      check_ae05c865e4a8_25.prohibitions ≠ [] ∧ e.scope check_ae05c865e4a8_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ae05c865e4a8_25.prohibitions, e.occurred s = .no) ∧
    (review check_ae05c865e4a8_25 e = .prohibitedSeen ↔
      check_ae05c865e4a8_25.prohibitions ≠ [] ∧ e.scope check_ae05c865e4a8_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ae05c865e4a8_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_ae05c865e4a8_25 e
example : tests check_ae05c865e4a8_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十七条（节选）　在重点保护区内除必需的市政、园林、环卫和人防工程外，不得进行其他建设活动。
单项禁止记录核对
-/
def check_8b2372de0ece_27 : Rule :=
  ⟨"在重点保护区内除必需的市政、园林、环卫和人防工程外，", ["不得进行其他建设活动"]⟩
theorem rule_8b2372de0ece_27 (e : Evidence) :
    (review check_8b2372de0ece_27 e = .noneOccurred ↔
      check_8b2372de0ece_27.prohibitions ≠ [] ∧ e.scope check_8b2372de0ece_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8b2372de0ece_27.prohibitions, e.occurred s = .no) ∧
    (review check_8b2372de0ece_27 e = .prohibitedSeen ↔
      check_8b2372de0ece_27.prohibitions ≠ [] ∧ e.scope check_8b2372de0ece_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8b2372de0ece_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_8b2372de0ece_27 e
example : tests check_8b2372de0ece_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第九条（节选）　本市行政区域内建筑面积在1500平方米以上或者水泥使用总量在300吨以上的建设工程，禁止使用袋装水泥。
单项禁止记录核对
-/
def check_dda4074896c1_9 : Rule :=
  ⟨"本市行政区域内建筑面积在1500平方米以上或者水泥使用总量在300吨以上的建设工程，", ["禁止使用袋装水泥"]⟩
theorem rule_dda4074896c1_9 (e : Evidence) :
    (review check_dda4074896c1_9 e = .noneOccurred ↔
      check_dda4074896c1_9.prohibitions ≠ [] ∧ e.scope check_dda4074896c1_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dda4074896c1_9.prohibitions, e.occurred s = .no) ∧
    (review check_dda4074896c1_9 e = .prohibitedSeen ↔
      check_dda4074896c1_9.prohibitions ≠ [] ∧ e.scope check_dda4074896c1_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dda4074896c1_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_dda4074896c1_9 e
example : tests check_dda4074896c1_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十四条（节选）　任何单位和个人不得擅自将停车场改作他用或者停止使用，不得减少建筑物配建停车位数量，不得擅自变更停车场交通组织。
并列禁止记录核对
-/
def check_e298ba20766e_44 : Rule :=
  ⟨"任何单位和个人", ["不得擅自将停车场改作他用或者停止使用", "不得减少建筑物配建停车位数量", "不得擅自变更停车场交通组织"]⟩
theorem rule_e298ba20766e_44 (e : Evidence) :
    (review check_e298ba20766e_44 e = .noneOccurred ↔
      check_e298ba20766e_44.prohibitions ≠ [] ∧ e.scope check_e298ba20766e_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e298ba20766e_44.prohibitions, e.occurred s = .no) ∧
    (review check_e298ba20766e_44 e = .prohibitedSeen ↔
      check_e298ba20766e_44.prohibitions ≠ [] ∧ e.scope check_e298ba20766e_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e298ba20766e_44.prohibitions, e.occurred s = .yes) :=
  outcomes check_e298ba20766e_44 e
example : tests check_e298ba20766e_44 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十三条（节选）　任何组织和个人在利用档案时，不得在档案上勾画、篡改，不得伪造、损毁、剪裁、抽取档案资料，不得擅自抄录、复制档案，不得泄露档案机密。
并列禁止记录核对
-/
def check_99e3e5a0c876_33 : Rule :=
  ⟨"任何组织和个人在利用档案时，", ["不得在档案上勾画、篡改", "不得伪造、损毁、剪裁、抽取档案资料", "不得擅自抄录、复制档案", "不得泄露档案机密"]⟩
theorem rule_99e3e5a0c876_33 (e : Evidence) :
    (review check_99e3e5a0c876_33 e = .noneOccurred ↔
      check_99e3e5a0c876_33.prohibitions ≠ [] ∧ e.scope check_99e3e5a0c876_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_99e3e5a0c876_33.prohibitions, e.occurred s = .no) ∧
    (review check_99e3e5a0c876_33 e = .prohibitedSeen ↔
      check_99e3e5a0c876_33.prohibitions ≠ [] ∧ e.scope check_99e3e5a0c876_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_99e3e5a0c876_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_99e3e5a0c876_33 e
example : tests check_99e3e5a0c876_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第四条（节选）　经纪人的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_4aaf1f404228_4 : Rule :=
  ⟨"经纪人的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_4aaf1f404228_4 (e : Evidence) :
    (review check_4aaf1f404228_4 e = .noneOccurred ↔
      check_4aaf1f404228_4.prohibitions ≠ [] ∧ e.scope check_4aaf1f404228_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4aaf1f404228_4.prohibitions, e.occurred s = .no) ∧
    (review check_4aaf1f404228_4 e = .prohibitedSeen ↔
      check_4aaf1f404228_4.prohibitions ≠ [] ∧ e.scope check_4aaf1f404228_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4aaf1f404228_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_4aaf1f404228_4 e
example : tests check_4aaf1f404228_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业组织和个体工商户等统计调查对象，均应遵守本条例，如实提供统计资料，不得虚报、瞒报、拒报、迟报，不得伪造、篡改。
并列禁止记录核对
-/
def check_96b0e35bfeda_2 : Rule :=
  ⟨"本市行政区域内的国家机关、社会团体、企业事业组织和个体工商户等统计调查对象，均应遵守本条例，如实提供统计资料，", ["不得虚报、瞒报、拒报、迟报", "不得伪造、篡改"]⟩
theorem rule_96b0e35bfeda_2 (e : Evidence) :
    (review check_96b0e35bfeda_2 e = .noneOccurred ↔
      check_96b0e35bfeda_2.prohibitions ≠ [] ∧ e.scope check_96b0e35bfeda_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_96b0e35bfeda_2.prohibitions, e.occurred s = .no) ∧
    (review check_96b0e35bfeda_2 e = .prohibitedSeen ↔
      check_96b0e35bfeda_2.prohibitions ≠ [] ∧ e.scope check_96b0e35bfeda_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_96b0e35bfeda_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_96b0e35bfeda_2 e
example : tests check_96b0e35bfeda_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第五条（节选）　经市人民代表大会批准的预算和市人大常委会批准的预算调整方案，非经法定程序，不得改变。
单项禁止记录核对
-/
def check_e4794d8d1fb3_5 : Rule :=
  ⟨"经市人民代表大会批准的预算和市人大常委会批准的预算调整方案，非经法定程序，", ["不得改变"]⟩
theorem rule_e4794d8d1fb3_5 (e : Evidence) :
    (review check_e4794d8d1fb3_5 e = .noneOccurred ↔
      check_e4794d8d1fb3_5.prohibitions ≠ [] ∧ e.scope check_e4794d8d1fb3_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e4794d8d1fb3_5.prohibitions, e.occurred s = .no) ∧
    (review check_e4794d8d1fb3_5 e = .prohibitedSeen ↔
      check_e4794d8d1fb3_5.prohibitions ≠ [] ∧ e.scope check_e4794d8d1fb3_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e4794d8d1fb3_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_e4794d8d1fb3_5 e
example : tests check_e4794d8d1fb3_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
