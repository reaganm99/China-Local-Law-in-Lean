import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十二条（节选）　经营者不得利用虚假的或者使人误解的价格手段，诱骗消费者或者其他经营者与其交易。
单项禁止记录核对
-/
def check_a3d6ad48f021_12 : Rule :=
  ⟨"经营者", ["不得利用虚假的或者使人误解的价格手段，诱骗消费者或者其他经营者与其交易"]⟩
theorem rule_a3d6ad48f021_12 (e : Evidence) :
    (review check_a3d6ad48f021_12 e = .noneOccurred ↔
      check_a3d6ad48f021_12.prohibitions ≠ [] ∧ e.scope check_a3d6ad48f021_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a3d6ad48f021_12.prohibitions, e.occurred s = .no) ∧
    (review check_a3d6ad48f021_12 e = .prohibitedSeen ↔
      check_a3d6ad48f021_12.prohibitions ≠ [] ∧ e.scope check_a3d6ad48f021_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a3d6ad48f021_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_a3d6ad48f021_12 e
example : tests check_a3d6ad48f021_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第十二条（节选）　公众通信、广播电视、互联网等业务经营者不得与建筑物建设单位、物业服务企业、业主委员会等订立排他性、垄断性协议，或者以其他方式实施排他性、垄断性行为。
单项禁止记录核对
-/
def check_37bd207a107a_12 : Rule :=
  ⟨"公众通信、广播电视、互联网等业务经营者", ["不得与建筑物建设单位、物业服务企业、业主委员会等订立排他性、垄断性协议，或者以其他方式实施排他性、垄断性行为"]⟩
theorem rule_37bd207a107a_12 (e : Evidence) :
    (review check_37bd207a107a_12 e = .noneOccurred ↔
      check_37bd207a107a_12.prohibitions ≠ [] ∧ e.scope check_37bd207a107a_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_37bd207a107a_12.prohibitions, e.occurred s = .no) ∧
    (review check_37bd207a107a_12 e = .prohibitedSeen ↔
      check_37bd207a107a_12.prohibitions ≠ [] ∧ e.scope check_37bd207a107a_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_37bd207a107a_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_37bd207a107a_12 e
example : tests check_37bd207a107a_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第二十九条（节选）　公证书自出具之日起生效，非经法定程序，不得撤销、变更。
单项禁止记录核对
-/
def check_76c26e2caae5_29 : Rule :=
  ⟨"公证书自出具之日起生效，非经法定程序，", ["不得撤销、变更"]⟩
theorem rule_76c26e2caae5_29 (e : Evidence) :
    (review check_76c26e2caae5_29 e = .noneOccurred ↔
      check_76c26e2caae5_29.prohibitions ≠ [] ∧ e.scope check_76c26e2caae5_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_76c26e2caae5_29.prohibitions, e.occurred s = .no) ∧
    (review check_76c26e2caae5_29 e = .prohibitedSeen ↔
      check_76c26e2caae5_29.prohibitions ≠ [] ∧ e.scope check_76c26e2caae5_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_76c26e2caae5_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_76c26e2caae5_29 e
example : tests check_76c26e2caae5_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三十六条（节选）　公证员不得兼任与职责相违背的其他职务，不得利用办理公证业务之便谋取不正当利益。
并列禁止记录核对
-/
def check_76c26e2caae5_36 : Rule :=
  ⟨"公证员", ["不得兼任与职责相违背的其他职务", "不得利用办理公证业务之便谋取不正当利益"]⟩
theorem rule_76c26e2caae5_36 (e : Evidence) :
    (review check_76c26e2caae5_36 e = .noneOccurred ↔
      check_76c26e2caae5_36.prohibitions ≠ [] ∧ e.scope check_76c26e2caae5_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_76c26e2caae5_36.prohibitions, e.occurred s = .no) ∧
    (review check_76c26e2caae5_36 e = .prohibitedSeen ↔
      check_76c26e2caae5_36.prohibitions ≠ [] ∧ e.scope check_76c26e2caae5_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_76c26e2caae5_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_76c26e2caae5_36 e
example : tests check_76c26e2caae5_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十七条（节选）　宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房不得转让、抵押或者作为实物投资。
单项禁止记录核对
-/
def check_761811f510b9_27 : Rule :=
  ⟨"宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房", ["不得转让、抵押或者作为实物投资"]⟩
theorem rule_761811f510b9_27 (e : Evidence) :
    (review check_761811f510b9_27 e = .noneOccurred ↔
      check_761811f510b9_27.prohibitions ≠ [] ∧ e.scope check_761811f510b9_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_761811f510b9_27.prohibitions, e.occurred s = .no) ∧
    (review check_761811f510b9_27 e = .prohibitedSeen ↔
      check_761811f510b9_27.prohibitions ≠ [] ∧ e.scope check_761811f510b9_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_761811f510b9_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_761811f510b9_27 e
example : tests check_761811f510b9_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第十三条（节选）　国土空间规划未经法定程序不得修改。
单项禁止记录核对
-/
def check_9f8569187095_13 : Rule :=
  ⟨"国土空间规划未经法定程序", ["不得修改"]⟩
theorem rule_9f8569187095_13 (e : Evidence) :
    (review check_9f8569187095_13 e = .noneOccurred ↔
      check_9f8569187095_13.prohibitions ≠ [] ∧ e.scope check_9f8569187095_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9f8569187095_13.prohibitions, e.occurred s = .no) ∧
    (review check_9f8569187095_13 e = .prohibitedSeen ↔
      check_9f8569187095_13.prohibitions ≠ [] ∧ e.scope check_9f8569187095_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9f8569187095_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_9f8569187095_13 e
example : tests check_9f8569187095_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十六条（节选）　职工董事、职工监事在任期内，除个人严重过失外，单位不得与其解除劳动合同或者作不利其履行职责的岗位变动。
单项禁止记录核对
-/
def check_62a0a78be093_16 : Rule :=
  ⟨"职工董事、职工监事在任期内，除个人严重过失外，单位", ["不得与其解除劳动合同或者作不利其履行职责的岗位变动"]⟩
theorem rule_62a0a78be093_16 (e : Evidence) :
    (review check_62a0a78be093_16 e = .noneOccurred ↔
      check_62a0a78be093_16.prohibitions ≠ [] ∧ e.scope check_62a0a78be093_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_62a0a78be093_16.prohibitions, e.occurred s = .no) ∧
    (review check_62a0a78be093_16 e = .prohibitedSeen ↔
      check_62a0a78be093_16.prohibitions ≠ [] ∧ e.scope check_62a0a78be093_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_62a0a78be093_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_62a0a78be093_16 e
example : tests check_62a0a78be093_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第五条（节选）　归侨、侨眷享有宪法和法律规定的公民权利，并履行宪法和法律规定的公民义务，任何组织或个人不得歧视。
单项禁止记录核对
-/
def check_e5efa481b26e_5 : Rule :=
  ⟨"归侨、侨眷享有宪法和法律规定的公民权利，并履行宪法和法律规定的公民义务，任何组织或个人", ["不得歧视"]⟩
theorem rule_e5efa481b26e_5 (e : Evidence) :
    (review check_e5efa481b26e_5 e = .noneOccurred ↔
      check_e5efa481b26e_5.prohibitions ≠ [] ∧ e.scope check_e5efa481b26e_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e5efa481b26e_5.prohibitions, e.occurred s = .no) ∧
    (review check_e5efa481b26e_5 e = .prohibitedSeen ↔
      check_e5efa481b26e_5.prohibitions ≠ [] ∧ e.scope check_e5efa481b26e_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e5efa481b26e_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_e5efa481b26e_5 e
example : tests check_e5efa481b26e_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第八条（节选）　各级归国华侨联合会是归侨、侨眷依法成立的社会团体，其合法权益受法律保护，任何单位或个人不得侵犯。
单项禁止记录核对
-/
def check_e5efa481b26e_8 : Rule :=
  ⟨"各级归国华侨联合会是归侨、侨眷依法成立的社会团体，其合法权益受法律保护，任何单位或个人", ["不得侵犯"]⟩
theorem rule_e5efa481b26e_8 (e : Evidence) :
    (review check_e5efa481b26e_8 e = .noneOccurred ↔
      check_e5efa481b26e_8.prohibitions ≠ [] ∧ e.scope check_e5efa481b26e_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e5efa481b26e_8.prohibitions, e.occurred s = .no) ∧
    (review check_e5efa481b26e_8 e = .prohibitedSeen ↔
      check_e5efa481b26e_8.prohibitions ≠ [] ∧ e.scope check_e5efa481b26e_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e5efa481b26e_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_e5efa481b26e_8 e
example : tests check_e5efa481b26e_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第四十九条（节选）　民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_3156a40e9e32_49 : Rule :=
  ⟨"民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_3156a40e9e32_49 (e : Evidence) :
    (review check_3156a40e9e32_49 e = .noneOccurred ↔
      check_3156a40e9e32_49.prohibitions ≠ [] ∧ e.scope check_3156a40e9e32_49.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3156a40e9e32_49.prohibitions, e.occurred s = .no) ∧
    (review check_3156a40e9e32_49 e = .prohibitedSeen ↔
      check_3156a40e9e32_49.prohibitions ≠ [] ∧ e.scope check_3156a40e9e32_49.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3156a40e9e32_49.prohibitions, e.occurred s = .yes) :=
  outcomes check_3156a40e9e32_49 e
example : tests check_3156a40e9e32_49 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第五条（节选）　国家和社会加强吸烟危害健康的宣传教育，禁止或者限制在公共交通工具和公共场所吸烟，劝阻青少年吸烟，禁止中小学生吸烟。
并列禁止记录核对
-/
def check_88171c16cdfe_5 : Rule :=
  ⟨"国家和社会加强吸烟危害健康的宣传教育，", ["禁止或者限制在公共交通工具和公共场所吸烟，劝阻青少年吸烟", "禁止中小学生吸烟"]⟩
theorem rule_88171c16cdfe_5 (e : Evidence) :
    (review check_88171c16cdfe_5 e = .noneOccurred ↔
      check_88171c16cdfe_5.prohibitions ≠ [] ∧ e.scope check_88171c16cdfe_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_88171c16cdfe_5.prohibitions, e.occurred s = .no) ∧
    (review check_88171c16cdfe_5 e = .prohibitedSeen ↔
      check_88171c16cdfe_5.prohibitions ≠ [] ∧ e.scope check_88171c16cdfe_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_88171c16cdfe_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_88171c16cdfe_5 e
example : tests check_88171c16cdfe_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十八条（节选）　投标人不得相互串通，抬高或压低标价，不得与建设单位及其代理人串通，排挤其他投标人的公平竞争。
并列禁止记录核对
-/
def check_7e4076edc1b0_18 : Rule :=
  ⟨"投标人", ["不得相互串通，抬高或压低标价", "不得与建设单位及其代理人串通，排挤其他投标人的公平竞争"]⟩
theorem rule_7e4076edc1b0_18 (e : Evidence) :
    (review check_7e4076edc1b0_18 e = .noneOccurred ↔
      check_7e4076edc1b0_18.prohibitions ≠ [] ∧ e.scope check_7e4076edc1b0_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7e4076edc1b0_18.prohibitions, e.occurred s = .no) ∧
    (review check_7e4076edc1b0_18 e = .prohibitedSeen ↔
      check_7e4076edc1b0_18.prohibitions ≠ [] ∧ e.scope check_7e4076edc1b0_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7e4076edc1b0_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_7e4076edc1b0_18 e
example : tests check_7e4076edc1b0_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第二十条（节选）　流出方自主决定林权流转和流转方式，依照合同约定获得流转收益，并协助流入方依法申请林权登记，不得干预流入方依照合同开展的正常生产经营活动。
单项禁止记录核对
-/
def check_bad1e7055965_20 : Rule :=
  ⟨"流出方自主决定林权流转和流转方式，依照合同约定获得流转收益，并协助流入方依法申请林权登记，", ["不得干预流入方依照合同开展的正常生产经营活动"]⟩
theorem rule_bad1e7055965_20 (e : Evidence) :
    (review check_bad1e7055965_20 e = .noneOccurred ↔
      check_bad1e7055965_20.prohibitions ≠ [] ∧ e.scope check_bad1e7055965_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bad1e7055965_20.prohibitions, e.occurred s = .no) ∧
    (review check_bad1e7055965_20 e = .prohibitedSeen ↔
      check_bad1e7055965_20.prohibitions ≠ [] ∧ e.scope check_bad1e7055965_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bad1e7055965_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_bad1e7055965_20 e
example : tests check_bad1e7055965_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二十四条（节选）　游览区内的林木，除抚育性或者更新性采伐外，禁止采伐。
单项禁止记录核对
-/
def check_e7ee7db05ead_24 : Rule :=
  ⟨"游览区内的林木，除抚育性或者更新性采伐外，", ["禁止采伐"]⟩
theorem rule_e7ee7db05ead_24 (e : Evidence) :
    (review check_e7ee7db05ead_24 e = .noneOccurred ↔
      check_e7ee7db05ead_24.prohibitions ≠ [] ∧ e.scope check_e7ee7db05ead_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e7ee7db05ead_24.prohibitions, e.occurred s = .no) ∧
    (review check_e7ee7db05ead_24 e = .prohibitedSeen ↔
      check_e7ee7db05ead_24.prohibitions ≠ [] ∧ e.scope check_e7ee7db05ead_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e7ee7db05ead_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_e7ee7db05ead_24 e
example : tests check_e7ee7db05ead_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第三十四条（节选）　水路运输辅助业务经营者不得为无运输经营资格或者超越经营范围的经营者及其船舶提供服务，不得未接受委托强行代办业务，不得以不正当竞争手段从事经营活动。
并列禁止记录核对
-/
def check_ecdabc431c35_34 : Rule :=
  ⟨"水路运输辅助业务经营者", ["不得为无运输经营资格或者超越经营范围的经营者及其船舶提供服务", "不得未接受委托强行代办业务", "不得以不正当竞争手段从事经营活动"]⟩
theorem rule_ecdabc431c35_34 (e : Evidence) :
    (review check_ecdabc431c35_34 e = .noneOccurred ↔
      check_ecdabc431c35_34.prohibitions ≠ [] ∧ e.scope check_ecdabc431c35_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ecdabc431c35_34.prohibitions, e.occurred s = .no) ∧
    (review check_ecdabc431c35_34 e = .prohibitedSeen ↔
      check_ecdabc431c35_34.prohibitions ≠ [] ∧ e.scope check_ecdabc431c35_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ecdabc431c35_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_ecdabc431c35_34 e
example : tests check_ecdabc431c35_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十六条（节选）　消费者要求在发票等购货凭证或者服务单据上记载商品或者服务名称、价格、数量、等级、质量等内容的，经营者不得拒绝。
单项禁止记录核对
-/
def check_eb3019d1c5c5_16 : Rule :=
  ⟨"消费者要求在发票等购货凭证或者服务单据上记载商品或者服务名称、价格、数量、等级、质量等内容的，经营者", ["不得拒绝"]⟩
theorem rule_eb3019d1c5c5_16 (e : Evidence) :
    (review check_eb3019d1c5c5_16 e = .noneOccurred ↔
      check_eb3019d1c5c5_16.prohibitions ≠ [] ∧ e.scope check_eb3019d1c5c5_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eb3019d1c5c5_16.prohibitions, e.occurred s = .no) ∧
    (review check_eb3019d1c5c5_16 e = .prohibitedSeen ↔
      check_eb3019d1c5c5_16.prohibitions ≠ [] ∧ e.scope check_eb3019d1c5c5_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eb3019d1c5c5_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_eb3019d1c5c5_16 e
example : tests check_eb3019d1c5c5_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二十七条（节选）　经营者不得以消费者为查验商品拆开商品包装，或者对商品进行了调试为由，拒绝退货。
单项禁止记录核对
-/
def check_eb3019d1c5c5_27 : Rule :=
  ⟨"经营者", ["不得以消费者为查验商品拆开商品包装，或者对商品进行了调试为由，拒绝退货"]⟩
theorem rule_eb3019d1c5c5_27 (e : Evidence) :
    (review check_eb3019d1c5c5_27 e = .noneOccurred ↔
      check_eb3019d1c5c5_27.prohibitions ≠ [] ∧ e.scope check_eb3019d1c5c5_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eb3019d1c5c5_27.prohibitions, e.occurred s = .no) ∧
    (review check_eb3019d1c5c5_27 e = .prohibitedSeen ↔
      check_eb3019d1c5c5_27.prohibitions ≠ [] ∧ e.scope check_eb3019d1c5c5_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eb3019d1c5c5_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_eb3019d1c5c5_27 e
example : tests check_eb3019d1c5c5_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十九条（节选）　科普组织和科普工作者不得弄虚作假、采取欺骗手段，骗取表彰和奖励。
单项禁止记录核对
-/
def check_253f3f6f4997_19 : Rule :=
  ⟨"科普组织和科普工作者", ["不得弄虚作假、采取欺骗手段，骗取表彰和奖励"]⟩
theorem rule_253f3f6f4997_19 (e : Evidence) :
    (review check_253f3f6f4997_19 e = .noneOccurred ↔
      check_253f3f6f4997_19.prohibitions ≠ [] ∧ e.scope check_253f3f6f4997_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_253f3f6f4997_19.prohibitions, e.occurred s = .no) ∧
    (review check_253f3f6f4997_19 e = .prohibitedSeen ↔
      check_253f3f6f4997_19.prohibitions ≠ [] ∧ e.scope check_253f3f6f4997_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_253f3f6f4997_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_253f3f6f4997_19 e
example : tests check_253f3f6f4997_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
