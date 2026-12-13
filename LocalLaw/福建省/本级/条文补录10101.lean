import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十八条（节选）　沿海区域自平均大潮高潮线起向陆地延伸二百米范围内、特殊岸段一百米范围内，除防灾减灾项目建设需要外，不得新建、改建、扩建其他建筑物、构筑物。
单项禁止记录核对
-/
def check_f566009be44a_18 : Rule :=
  ⟨"沿海区域自平均大潮高潮线起向陆地延伸二百米范围内、特殊岸段一百米范围内，除防灾减灾项目建设需要外，", ["不得新建、改建、扩建其他建筑物、构筑物"]⟩
theorem rule_f566009be44a_18 (e : Evidence) :
    (review check_f566009be44a_18 e = .noneOccurred ↔
      check_f566009be44a_18.prohibitions ≠ [] ∧ e.scope check_f566009be44a_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f566009be44a_18.prohibitions, e.occurred s = .no) ∧
    (review check_f566009be44a_18 e = .prohibitedSeen ↔
      check_f566009be44a_18.prohibitions ≠ [] ∧ e.scope check_f566009be44a_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f566009be44a_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_f566009be44a_18 e
example : tests check_f566009be44a_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第十条（节选）　职工有依法参加和组织工会的权利，企业应予支持，不得阻挠。
单项禁止记录核对
-/
def check_f623fb229e98_10 : Rule :=
  ⟨"职工有依法参加和组织工会的权利，企业应予支持，", ["不得阻挠"]⟩
theorem rule_f623fb229e98_10 (e : Evidence) :
    (review check_f623fb229e98_10 e = .noneOccurred ↔
      check_f623fb229e98_10.prohibitions ≠ [] ∧ e.scope check_f623fb229e98_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f623fb229e98_10.prohibitions, e.occurred s = .no) ∧
    (review check_f623fb229e98_10 e = .prohibitedSeen ↔
      check_f623fb229e98_10.prohibitions ≠ [] ∧ e.scope check_f623fb229e98_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f623fb229e98_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_f623fb229e98_10 e
example : tests check_f623fb229e98_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第六条（节选）　中小企业的财产权、经营权、公平竞争权等合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_26a4d8af53d9_6 : Rule :=
  ⟨"中小企业的财产权、经营权、公平竞争权等合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_26a4d8af53d9_6 (e : Evidence) :
    (review check_26a4d8af53d9_6 e = .noneOccurred ↔
      check_26a4d8af53d9_6.prohibitions ≠ [] ∧ e.scope check_26a4d8af53d9_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_26a4d8af53d9_6.prohibitions, e.occurred s = .no) ∧
    (review check_26a4d8af53d9_6 e = .prohibitedSeen ↔
      check_26a4d8af53d9_6.prohibitions ≠ [] ∧ e.scope check_26a4d8af53d9_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_26a4d8af53d9_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_26a4d8af53d9_6 e
example : tests check_26a4d8af53d9_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十条（节选）　农村义务工和劳动积累工以出劳为主，不得强制以资代劳。
单项禁止记录核对
-/
def check_0e82387f850e_10 : Rule :=
  ⟨"农村义务工和劳动积累工以出劳为主，", ["不得强制以资代劳"]⟩
theorem rule_0e82387f850e_10 (e : Evidence) :
    (review check_0e82387f850e_10 e = .noneOccurred ↔
      check_0e82387f850e_10.prohibitions ≠ [] ∧ e.scope check_0e82387f850e_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0e82387f850e_10.prohibitions, e.occurred s = .no) ∧
    (review check_0e82387f850e_10 e = .prohibitedSeen ↔
      check_0e82387f850e_10.prohibitions ≠ [] ∧ e.scope check_0e82387f850e_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0e82387f850e_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_0e82387f850e_10 e
example : tests check_0e82387f850e_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第二十三条（节选）　经依法批准的历史文化名城、街区、名镇、名村和传统村落保护规划，不得擅自修改。
单项禁止记录核对
-/
def check_87beb5c038b7_23 : Rule :=
  ⟨"经依法批准的历史文化名城、街区、名镇、名村和传统村落保护规划，", ["不得擅自修改"]⟩
theorem rule_87beb5c038b7_23 (e : Evidence) :
    (review check_87beb5c038b7_23 e = .noneOccurred ↔
      check_87beb5c038b7_23.prohibitions ≠ [] ∧ e.scope check_87beb5c038b7_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_87beb5c038b7_23.prohibitions, e.occurred s = .no) ∧
    (review check_87beb5c038b7_23 e = .prohibitedSeen ↔
      check_87beb5c038b7_23.prohibitions ≠ [] ∧ e.scope check_87beb5c038b7_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_87beb5c038b7_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_87beb5c038b7_23 e
example : tests check_87beb5c038b7_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十三条（节选）　各选区对依法提名推荐的代表候选人，要如实上报，不得任意调换增减。
单项禁止记录核对
-/
def check_27c48bbf3fdd_33 : Rule :=
  ⟨"各选区对依法提名推荐的代表候选人，要如实上报，", ["不得任意调换增减"]⟩
theorem rule_27c48bbf3fdd_33 (e : Evidence) :
    (review check_27c48bbf3fdd_33 e = .noneOccurred ↔
      check_27c48bbf3fdd_33.prohibitions ≠ [] ∧ e.scope check_27c48bbf3fdd_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_27c48bbf3fdd_33.prohibitions, e.occurred s = .no) ∧
    (review check_27c48bbf3fdd_33 e = .prohibitedSeen ↔
      check_27c48bbf3fdd_33.prohibitions ≠ [] ∧ e.scope check_27c48bbf3fdd_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_27c48bbf3fdd_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_27c48bbf3fdd_33 e
example : tests check_27c48bbf3fdd_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十六条（节选）　基本养老保险基金实行收支两条线管理，并全部用于职工基本养老保险，禁止挤占、挪用和挥霍浪费。
单项禁止记录核对
-/
def check_ba140424a521_36 : Rule :=
  ⟨"基本养老保险基金实行收支两条线管理，并全部用于职工基本养老保险，", ["禁止挤占、挪用和挥霍浪费"]⟩
theorem rule_ba140424a521_36 (e : Evidence) :
    (review check_ba140424a521_36 e = .noneOccurred ↔
      check_ba140424a521_36.prohibitions ≠ [] ∧ e.scope check_ba140424a521_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ba140424a521_36.prohibitions, e.occurred s = .no) ∧
    (review check_ba140424a521_36 e = .prohibitedSeen ↔
      check_ba140424a521_36.prohibitions ≠ [] ∧ e.scope check_ba140424a521_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ba140424a521_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_ba140424a521_36 e
example : tests check_ba140424a521_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十三条（节选）　保护区地块的四至范围、面积与用途不得随意改变。
单项禁止记录核对
-/
def check_bd5961d96c6d_13 : Rule :=
  ⟨"保护区地块的四至范围、面积与用途", ["不得随意改变"]⟩
theorem rule_bd5961d96c6d_13 (e : Evidence) :
    (review check_bd5961d96c6d_13 e = .noneOccurred ↔
      check_bd5961d96c6d_13.prohibitions ≠ [] ∧ e.scope check_bd5961d96c6d_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bd5961d96c6d_13.prohibitions, e.occurred s = .no) ∧
    (review check_bd5961d96c6d_13 e = .prohibitedSeen ↔
      check_bd5961d96c6d_13.prohibitions ≠ [] ∧ e.scope check_bd5961d96c6d_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bd5961d96c6d_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_bd5961d96c6d_13 e
example : tests check_bd5961d96c6d_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十一条（节选）　夫妻关系中任何一方不得实施严重损害夫妻共同财产利益的行为。
单项禁止记录核对
-/
def check_6b6067f62677_41 : Rule :=
  ⟨"夫妻关系中任何一方", ["不得实施严重损害夫妻共同财产利益的行为"]⟩
theorem rule_6b6067f62677_41 (e : Evidence) :
    (review check_6b6067f62677_41 e = .noneOccurred ↔
      check_6b6067f62677_41.prohibitions ≠ [] ∧ e.scope check_6b6067f62677_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6b6067f62677_41.prohibitions, e.occurred s = .no) ∧
    (review check_6b6067f62677_41 e = .prohibitedSeen ↔
      check_6b6067f62677_41.prohibitions ≠ [] ∧ e.scope check_6b6067f62677_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6b6067f62677_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_6b6067f62677_41 e
example : tests check_6b6067f62677_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十四条（节选）　建筑物的命名要遵守国家有关规定，不得使用不科学、不规范、名不副实、格调低俗的名称。
单项禁止记录核对
-/
def check_7c0a4edf3beb_14 : Rule :=
  ⟨"建筑物的命名要遵守国家有关规定，", ["不得使用不科学、不规范、名不副实、格调低俗的名称"]⟩
theorem rule_7c0a4edf3beb_14 (e : Evidence) :
    (review check_7c0a4edf3beb_14 e = .noneOccurred ↔
      check_7c0a4edf3beb_14.prohibitions ≠ [] ∧ e.scope check_7c0a4edf3beb_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c0a4edf3beb_14.prohibitions, e.occurred s = .no) ∧
    (review check_7c0a4edf3beb_14 e = .prohibitedSeen ↔
      check_7c0a4edf3beb_14.prohibitions ≠ [] ∧ e.scope check_7c0a4edf3beb_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c0a4edf3beb_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_7c0a4edf3beb_14 e
example : tests check_7c0a4edf3beb_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十六条（节选）　在公共场所的用字不得单独使用外国文字或者汉语拼音。
单项禁止记录核对
-/
def check_7c0a4edf3beb_16 : Rule :=
  ⟨"在公共场所的用字", ["不得单独使用外国文字或者汉语拼音"]⟩
theorem rule_7c0a4edf3beb_16 (e : Evidence) :
    (review check_7c0a4edf3beb_16 e = .noneOccurred ↔
      check_7c0a4edf3beb_16.prohibitions ≠ [] ∧ e.scope check_7c0a4edf3beb_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c0a4edf3beb_16.prohibitions, e.occurred s = .no) ∧
    (review check_7c0a4edf3beb_16 e = .prohibitedSeen ↔
      check_7c0a4edf3beb_16.prohibitions ≠ [] ∧ e.scope check_7c0a4edf3beb_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c0a4edf3beb_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_7c0a4edf3beb_16 e
example : tests check_7c0a4edf3beb_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第六条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_8bb9819fece5_6 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_8bb9819fece5_6 (e : Evidence) :
    (review check_8bb9819fece5_6 e = .noneOccurred ↔
      check_8bb9819fece5_6.prohibitions ≠ [] ∧ e.scope check_8bb9819fece5_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8bb9819fece5_6.prohibitions, e.occurred s = .no) ∧
    (review check_8bb9819fece5_6 e = .prohibitedSeen ↔
      check_8bb9819fece5_6.prohibitions ≠ [] ∧ e.scope check_8bb9819fece5_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8bb9819fece5_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_8bb9819fece5_6 e
example : tests check_8bb9819fece5_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二条（节选）　少数民族公民合法权益受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_1c6b2fd5b196_2 : Rule :=
  ⟨"少数民族公民合法权益受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_1c6b2fd5b196_2 (e : Evidence) :
    (review check_1c6b2fd5b196_2 e = .noneOccurred ↔
      check_1c6b2fd5b196_2.prohibitions ≠ [] ∧ e.scope check_1c6b2fd5b196_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1c6b2fd5b196_2.prohibitions, e.occurred s = .no) ∧
    (review check_1c6b2fd5b196_2 e = .prohibitedSeen ↔
      check_1c6b2fd5b196_2.prohibitions ≠ [] ∧ e.scope check_1c6b2fd5b196_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1c6b2fd5b196_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_1c6b2fd5b196_2 e
example : tests check_1c6b2fd5b196_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十三条（节选）　出租房屋的，不得为增加租住人数，擅自改动房屋承重结构和拆改室内设施，危害房屋使用安全。
单项禁止记录核对
-/
def check_acc8978a5a84_23 : Rule :=
  ⟨"出租房屋的，", ["不得为增加租住人数，擅自改动房屋承重结构和拆改室内设施，危害房屋使用安全"]⟩
theorem rule_acc8978a5a84_23 (e : Evidence) :
    (review check_acc8978a5a84_23 e = .noneOccurred ↔
      check_acc8978a5a84_23.prohibitions ≠ [] ∧ e.scope check_acc8978a5a84_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_acc8978a5a84_23.prohibitions, e.occurred s = .no) ∧
    (review check_acc8978a5a84_23 e = .prohibitedSeen ↔
      check_acc8978a5a84_23.prohibitions ≠ [] ∧ e.scope check_acc8978a5a84_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_acc8978a5a84_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_acc8978a5a84_23 e
example : tests check_acc8978a5a84_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第七条（节选）　经营者不得以售楼广告、设计说明、实物样楼或者其他方式对房屋质量、售后服务、环境状况作不实表示，不得误导和欺诈消费者。
并列禁止记录核对
-/
def check_63ac0f9702a5_7 : Rule :=
  ⟨"经营者", ["不得以售楼广告、设计说明、实物样楼或者其他方式对房屋质量、售后服务、环境状况作不实表示", "不得误导和欺诈消费者"]⟩
theorem rule_63ac0f9702a5_7 (e : Evidence) :
    (review check_63ac0f9702a5_7 e = .noneOccurred ↔
      check_63ac0f9702a5_7.prohibitions ≠ [] ∧ e.scope check_63ac0f9702a5_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_63ac0f9702a5_7.prohibitions, e.occurred s = .no) ∧
    (review check_63ac0f9702a5_7 e = .prohibitedSeen ↔
      check_63ac0f9702a5_7.prohibitions ≠ [] ∧ e.scope check_63ac0f9702a5_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_63ac0f9702a5_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_63ac0f9702a5_7 e
example : tests check_63ac0f9702a5_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十六条（节选）　投标人之间不得相互串通投标。
单项禁止记录核对
-/
def check_e6718b0a6d5c_36 : Rule :=
  ⟨"投标人之间", ["不得相互串通投标"]⟩
theorem rule_e6718b0a6d5c_36 (e : Evidence) :
    (review check_e6718b0a6d5c_36 e = .noneOccurred ↔
      check_e6718b0a6d5c_36.prohibitions ≠ [] ∧ e.scope check_e6718b0a6d5c_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e6718b0a6d5c_36.prohibitions, e.occurred s = .no) ∧
    (review check_e6718b0a6d5c_36 e = .prohibitedSeen ↔
      check_e6718b0a6d5c_36.prohibitions ≠ [] ∧ e.scope check_e6718b0a6d5c_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e6718b0a6d5c_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_e6718b0a6d5c_36 e
example : tests check_e6718b0a6d5c_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十七条（节选）　招标人与投标人之间不得串通投标。
单项禁止记录核对
-/
def check_e6718b0a6d5c_37 : Rule :=
  ⟨"招标人与投标人之间", ["不得串通投标"]⟩
theorem rule_e6718b0a6d5c_37 (e : Evidence) :
    (review check_e6718b0a6d5c_37 e = .noneOccurred ↔
      check_e6718b0a6d5c_37.prohibitions ≠ [] ∧ e.scope check_e6718b0a6d5c_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e6718b0a6d5c_37.prohibitions, e.occurred s = .no) ∧
    (review check_e6718b0a6d5c_37 e = .prohibitedSeen ↔
      check_e6718b0a6d5c_37.prohibitions ≠ [] ∧ e.scope check_e6718b0a6d5c_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e6718b0a6d5c_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_e6718b0a6d5c_37 e
example : tests check_e6718b0a6d5c_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十一条（节选）　在特别保护地带，除保护需要并经批准外，禁止进行任何建设活动。
单项禁止记录核对
-/
def check_0bc4ca759e9e_11 : Rule :=
  ⟨"在特别保护地带，除保护需要并经批准外，", ["禁止进行任何建设活动"]⟩
theorem rule_0bc4ca759e9e_11 (e : Evidence) :
    (review check_0bc4ca759e9e_11 e = .noneOccurred ↔
      check_0bc4ca759e9e_11.prohibitions ≠ [] ∧ e.scope check_0bc4ca759e9e_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0bc4ca759e9e_11.prohibitions, e.occurred s = .no) ∧
    (review check_0bc4ca759e9e_11 e = .prohibitedSeen ↔
      check_0bc4ca759e9e_11.prohibitions ≠ [] ∧ e.scope check_0bc4ca759e9e_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0bc4ca759e9e_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_0bc4ca759e9e_11 e
example : tests check_0bc4ca759e9e_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十一条（节选）　经依法登记的海域使用权受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_5d90097a694d_21 : Rule :=
  ⟨"经依法登记的海域使用权受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_5d90097a694d_21 (e : Evidence) :
    (review check_5d90097a694d_21 e = .noneOccurred ↔
      check_5d90097a694d_21.prohibitions ≠ [] ∧ e.scope check_5d90097a694d_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5d90097a694d_21.prohibitions, e.occurred s = .no) ∧
    (review check_5d90097a694d_21 e = .prohibitedSeen ↔
      check_5d90097a694d_21.prohibitions ≠ [] ∧ e.scope check_5d90097a694d_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5d90097a694d_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_5d90097a694d_21 e
example : tests check_5d90097a694d_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十八条（节选）　公共场所和公共交通工具内除指定地点外禁止吸烟。
单项禁止记录核对
-/
def check_25d68d00f837_18 : Rule :=
  ⟨"公共场所和公共交通工具内除指定地点外", ["禁止吸烟"]⟩
theorem rule_25d68d00f837_18 (e : Evidence) :
    (review check_25d68d00f837_18 e = .noneOccurred ↔
      check_25d68d00f837_18.prohibitions ≠ [] ∧ e.scope check_25d68d00f837_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_25d68d00f837_18.prohibitions, e.occurred s = .no) ∧
    (review check_25d68d00f837_18 e = .prohibitedSeen ↔
      check_25d68d00f837_18.prohibitions ≠ [] ∧ e.scope check_25d68d00f837_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_25d68d00f837_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_25d68d00f837_18 e
example : tests check_25d68d00f837_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十四条（节选）　二级保护的生态公益林除经依法批准的基础设施、省级以上的重点民生保障项目和公共事业项目之外，禁止开发。
单项禁止记录核对
-/
def check_f4396bc09c9d_24 : Rule :=
  ⟨"二级保护的生态公益林除经依法批准的基础设施、省级以上的重点民生保障项目和公共事业项目之外，", ["禁止开发"]⟩
theorem rule_f4396bc09c9d_24 (e : Evidence) :
    (review check_f4396bc09c9d_24 e = .noneOccurred ↔
      check_f4396bc09c9d_24.prohibitions ≠ [] ∧ e.scope check_f4396bc09c9d_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f4396bc09c9d_24.prohibitions, e.occurred s = .no) ∧
    (review check_f4396bc09c9d_24 e = .prohibitedSeen ↔
      check_f4396bc09c9d_24.prohibitions ≠ [] ∧ e.scope check_f4396bc09c9d_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f4396bc09c9d_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_f4396bc09c9d_24 e
example : tests check_f4396bc09c9d_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十五条（节选）　三级保护的生态公益林除经依法批准的基础设施、民生保障项目和公共事业项目之外，禁止开发。
单项禁止记录核对
-/
def check_f4396bc09c9d_25 : Rule :=
  ⟨"三级保护的生态公益林除经依法批准的基础设施、民生保障项目和公共事业项目之外，", ["禁止开发"]⟩
theorem rule_f4396bc09c9d_25 (e : Evidence) :
    (review check_f4396bc09c9d_25 e = .noneOccurred ↔
      check_f4396bc09c9d_25.prohibitions ≠ [] ∧ e.scope check_f4396bc09c9d_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f4396bc09c9d_25.prohibitions, e.occurred s = .no) ∧
    (review check_f4396bc09c9d_25 e = .prohibitedSeen ↔
      check_f4396bc09c9d_25.prohibitions ≠ [] ∧ e.scope check_f4396bc09c9d_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f4396bc09c9d_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_f4396bc09c9d_25 e
example : tests check_f4396bc09c9d_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第十一条（节选）　私营企业工会主席、副主席及职工不足十人的私营企业工会小组长，不得在本企业劳动争议仲裁中担任企业一方代理人。
单项禁止记录核对
-/
def check_1c002fee1a01_11 : Rule :=
  ⟨"私营企业工会主席、副主席及职工不足十人的私营企业工会小组长，", ["不得在本企业劳动争议仲裁中担任企业一方代理人"]⟩
theorem rule_1c002fee1a01_11 (e : Evidence) :
    (review check_1c002fee1a01_11 e = .noneOccurred ↔
      check_1c002fee1a01_11.prohibitions ≠ [] ∧ e.scope check_1c002fee1a01_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1c002fee1a01_11.prohibitions, e.occurred s = .no) ∧
    (review check_1c002fee1a01_11 e = .prohibitedSeen ↔
      check_1c002fee1a01_11.prohibitions ≠ [] ∧ e.scope check_1c002fee1a01_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1c002fee1a01_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_1c002fee1a01_11 e
example : tests check_1c002fee1a01_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
