import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第十一条（节选）　依法保护市场主体的财产权和经营自主权、用人自主权等其他合法权益以及企业经营者的人身权、财产权，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_dcc6233eef38_11 : Rule :=
  ⟨"依法保护市场主体的财产权和经营自主权、用人自主权等其他合法权益以及企业经营者的人身权、财产权，任何单位和个人", ["不得侵犯"]⟩
theorem rule_dcc6233eef38_11 (e : Evidence) :
    (review check_dcc6233eef38_11 e = .noneOccurred ↔
      check_dcc6233eef38_11.prohibitions ≠ [] ∧ e.scope check_dcc6233eef38_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dcc6233eef38_11.prohibitions, e.occurred s = .no) ∧
    (review check_dcc6233eef38_11 e = .prohibitedSeen ↔
      check_dcc6233eef38_11.prohibitions ≠ [] ∧ e.scope check_dcc6233eef38_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dcc6233eef38_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_dcc6233eef38_11 e
example : tests check_dcc6233eef38_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十九条（节选）　符合法律、法规规定条件的公路从业单位和从业人员均可进入我区公路建设市场，任何单位和个人不得对公路建设市场实行地方保护，不得歧视符合市场准入条件的外来从业单位和从业人员。
并列禁止记录核对
-/
def check_e82a8b2dd0b1_19 : Rule :=
  ⟨"符合法律、法规规定条件的公路从业单位和从业人员均可进入我区公路建设市场，任何单位和个人", ["不得对公路建设市场实行地方保护", "不得歧视符合市场准入条件的外来从业单位和从业人员"]⟩
theorem rule_e82a8b2dd0b1_19 (e : Evidence) :
    (review check_e82a8b2dd0b1_19 e = .noneOccurred ↔
      check_e82a8b2dd0b1_19.prohibitions ≠ [] ∧ e.scope check_e82a8b2dd0b1_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e82a8b2dd0b1_19.prohibitions, e.occurred s = .no) ∧
    (review check_e82a8b2dd0b1_19 e = .prohibitedSeen ↔
      check_e82a8b2dd0b1_19.prohibitions ≠ [] ∧ e.scope check_e82a8b2dd0b1_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e82a8b2dd0b1_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_e82a8b2dd0b1_19 e
example : tests check_e82a8b2dd0b1_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第三十七条（节选）　拒不出庭作证的，鉴定意见不得作为认定事实的根据。
单项禁止记录核对
-/
def check_81acc089d611_37 : Rule :=
  ⟨"拒不出庭作证的，鉴定意见", ["不得作为认定事实的根据"]⟩
theorem rule_81acc089d611_37 (e : Evidence) :
    (review check_81acc089d611_37 e = .noneOccurred ↔
      check_81acc089d611_37.prohibitions ≠ [] ∧ e.scope check_81acc089d611_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_81acc089d611_37.prohibitions, e.occurred s = .no) ∧
    (review check_81acc089d611_37 e = .prohibitedSeen ↔
      check_81acc089d611_37.prohibitions ≠ [] ∧ e.scope check_81acc089d611_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_81acc089d611_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_81acc089d611_37 e
example : tests check_81acc089d611_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十九条（节选）　居民公约不得与宪法、法律、法规和国家政策相抵触。
单项禁止记录核对
-/
def check_67c994c5df06_19 : Rule :=
  ⟨"居民公约", ["不得与宪法、法律、法规和国家政策相抵触"]⟩
theorem rule_67c994c5df06_19 (e : Evidence) :
    (review check_67c994c5df06_19 e = .noneOccurred ↔
      check_67c994c5df06_19.prohibitions ≠ [] ∧ e.scope check_67c994c5df06_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_67c994c5df06_19.prohibitions, e.occurred s = .no) ∧
    (review check_67c994c5df06_19 e = .prohibitedSeen ↔
      check_67c994c5df06_19.prohibitions ≠ [] ∧ e.scope check_67c994c5df06_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_67c994c5df06_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_67c994c5df06_19 e
example : tests check_67c994c5df06_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第五条（节选）　任何组织和个人不得以民族、户籍、就业期限、就业形式等为理由，不得以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠和限制职工依法参加和组织工会。
并列禁止记录核对
-/
def check_6b3e1c481ee2_5 : Rule :=
  ⟨"任何组织和个人", ["不得以民族、户籍、就业期限、就业形式等为理由", "不得以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠和限制职工依法参加和组织工会"]⟩
theorem rule_6b3e1c481ee2_5 (e : Evidence) :
    (review check_6b3e1c481ee2_5 e = .noneOccurred ↔
      check_6b3e1c481ee2_5.prohibitions ≠ [] ∧ e.scope check_6b3e1c481ee2_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6b3e1c481ee2_5.prohibitions, e.occurred s = .no) ∧
    (review check_6b3e1c481ee2_5 e = .prohibitedSeen ↔
      check_6b3e1c481ee2_5.prohibitions ≠ [] ∧ e.scope check_6b3e1c481ee2_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6b3e1c481ee2_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_6b3e1c481ee2_5 e
example : tests check_6b3e1c481ee2_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第四十八条（节选）　县级以上人民政府水行政主管部门及其水政监督检查人员在依法履行职责时，不得推诿或者拒绝，不得滥用职权或者以权谋私，不得越权执法。
并列禁止记录核对
-/
def check_2a384ddce6c1_48 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及其水政监督检查人员在依法履行职责时，", ["不得推诿或者拒绝", "不得滥用职权或者以权谋私", "不得越权执法"]⟩
theorem rule_2a384ddce6c1_48 (e : Evidence) :
    (review check_2a384ddce6c1_48 e = .noneOccurred ↔
      check_2a384ddce6c1_48.prohibitions ≠ [] ∧ e.scope check_2a384ddce6c1_48.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2a384ddce6c1_48.prohibitions, e.occurred s = .no) ∧
    (review check_2a384ddce6c1_48 e = .prohibitedSeen ↔
      check_2a384ddce6c1_48.prohibitions ≠ [] ∧ e.scope check_2a384ddce6c1_48.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2a384ddce6c1_48.prohibitions, e.occurred s = .yes) :=
  outcomes check_2a384ddce6c1_48 e
example : tests check_2a384ddce6c1_48 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十条（节选）　老年人离婚、再婚，子女或者其他人不得干涉或者歧视。
单项禁止记录核对
-/
def check_d526e8aaf9ea_10 : Rule :=
  ⟨"老年人离婚、再婚，子女或者其他人", ["不得干涉或者歧视"]⟩
theorem rule_d526e8aaf9ea_10 (e : Evidence) :
    (review check_d526e8aaf9ea_10 e = .noneOccurred ↔
      check_d526e8aaf9ea_10.prohibitions ≠ [] ∧ e.scope check_d526e8aaf9ea_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d526e8aaf9ea_10.prohibitions, e.occurred s = .no) ∧
    (review check_d526e8aaf9ea_10 e = .prohibitedSeen ↔
      check_d526e8aaf9ea_10.prohibitions ≠ [] ∧ e.scope check_d526e8aaf9ea_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d526e8aaf9ea_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_d526e8aaf9ea_10 e
example : tests check_d526e8aaf9ea_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十三条（节选）　草原使用权证、草原承包经营权证由自治区人民政府草原行政主管部门统一印制，除按规定收取工本费外，不得收取其他费用。
单项禁止记录核对
-/
def check_8d22e6f31869_13 : Rule :=
  ⟨"草原使用权证、草原承包经营权证由自治区人民政府草原行政主管部门统一印制，除按规定收取工本费外，", ["不得收取其他费用"]⟩
theorem rule_8d22e6f31869_13 (e : Evidence) :
    (review check_8d22e6f31869_13 e = .noneOccurred ↔
      check_8d22e6f31869_13.prohibitions ≠ [] ∧ e.scope check_8d22e6f31869_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8d22e6f31869_13.prohibitions, e.occurred s = .no) ∧
    (review check_8d22e6f31869_13 e = .prohibitedSeen ↔
      check_8d22e6f31869_13.prohibitions ≠ [] ∧ e.scope check_8d22e6f31869_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8d22e6f31869_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_8d22e6f31869_13 e
example : tests check_8d22e6f31869_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十五条（节选）　接受专门教育、专门矫治教育、社区矫正、社会观护、刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利，任何单位和个人不得歧视。
单项禁止记录核对
-/
def check_b7d1c1323c52_35 : Rule :=
  ⟨"接受专门教育、专门矫治教育、社区矫正、社会观护、刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利，任何单位和个人", ["不得歧视"]⟩
theorem rule_b7d1c1323c52_35 (e : Evidence) :
    (review check_b7d1c1323c52_35 e = .noneOccurred ↔
      check_b7d1c1323c52_35.prohibitions ≠ [] ∧ e.scope check_b7d1c1323c52_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b7d1c1323c52_35.prohibitions, e.occurred s = .no) ∧
    (review check_b7d1c1323c52_35 e = .prohibitedSeen ↔
      check_b7d1c1323c52_35.prohibitions ≠ [] ∧ e.scope check_b7d1c1323c52_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b7d1c1323c52_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_b7d1c1323c52_35 e
example : tests check_b7d1c1323c52_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十四条（节选）　机动车不得加装、使用妨碍交通安全的灯具、高音喇叭、大功率音响等装置，不得拆除消音装置，不得加装搭载人员或者货物的装置。
并列禁止记录核对
-/
def check_cd73cbb174f5_24 : Rule :=
  ⟨"机动车", ["不得加装、使用妨碍交通安全的灯具、高音喇叭、大功率音响等装置", "不得拆除消音装置", "不得加装搭载人员或者货物的装置"]⟩
theorem rule_cd73cbb174f5_24 (e : Evidence) :
    (review check_cd73cbb174f5_24 e = .noneOccurred ↔
      check_cd73cbb174f5_24.prohibitions ≠ [] ∧ e.scope check_cd73cbb174f5_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cd73cbb174f5_24.prohibitions, e.occurred s = .no) ∧
    (review check_cd73cbb174f5_24 e = .prohibitedSeen ↔
      check_cd73cbb174f5_24.prohibitions ≠ [] ∧ e.scope check_cd73cbb174f5_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cd73cbb174f5_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_cd73cbb174f5_24 e
example : tests check_cd73cbb174f5_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二十七条（节选）　经本级人民代表大会批准的预算，非经法定程序不得调整。
单项禁止记录核对
-/
def check_fff913ea8e78_27 : Rule :=
  ⟨"经本级人民代表大会批准的预算，非经法定程序", ["不得调整"]⟩
theorem rule_fff913ea8e78_27 (e : Evidence) :
    (review check_fff913ea8e78_27 e = .noneOccurred ↔
      check_fff913ea8e78_27.prohibitions ≠ [] ∧ e.scope check_fff913ea8e78_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fff913ea8e78_27.prohibitions, e.occurred s = .no) ∧
    (review check_fff913ea8e78_27 e = .prohibitedSeen ↔
      check_fff913ea8e78_27.prohibitions ≠ [] ∧ e.scope check_fff913ea8e78_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fff913ea8e78_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_fff913ea8e78_27 e
example : tests check_fff913ea8e78_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
