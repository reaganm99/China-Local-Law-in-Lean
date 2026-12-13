import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第十五条（节选）　海滨一级保护区内，禁止填海毁坏沙滩，保持苏马湾、大沙湾和连岛北部的完整性。
单项禁止记录核对
-/
def check_e5b45b057b67_15 : Rule :=
  ⟨"海滨一级保护区内，", ["禁止填海毁坏沙滩，保持苏马湾、大沙湾和连岛北部的完整性"]⟩
theorem rule_e5b45b057b67_15 (e : Evidence) :
    (review check_e5b45b057b67_15 e = .noneOccurred ↔
      check_e5b45b057b67_15.prohibitions ≠ [] ∧ e.scope check_e5b45b057b67_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e5b45b057b67_15.prohibitions, e.occurred s = .no) ∧
    (review check_e5b45b057b67_15 e = .prohibitedSeen ↔
      check_e5b45b057b67_15.prohibitions ≠ [] ∧ e.scope check_e5b45b057b67_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e5b45b057b67_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_e5b45b057b67_15 e
example : tests check_e5b45b057b67_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十六条（节选）　新建项目禁止配套建设自备燃煤电站。
单项禁止记录核对
-/
def check_30fd59594ff7_26 : Rule :=
  ⟨"新建项目", ["禁止配套建设自备燃煤电站"]⟩
theorem rule_30fd59594ff7_26 (e : Evidence) :
    (review check_30fd59594ff7_26 e = .noneOccurred ↔
      check_30fd59594ff7_26.prohibitions ≠ [] ∧ e.scope check_30fd59594ff7_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_30fd59594ff7_26.prohibitions, e.occurred s = .no) ∧
    (review check_30fd59594ff7_26 e = .prohibitedSeen ↔
      check_30fd59594ff7_26.prohibitions ≠ [] ∧ e.scope check_30fd59594ff7_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_30fd59594ff7_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_30fd59594ff7_26 e
example : tests check_30fd59594ff7_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十六条（节选）　建设项目的环境影响报告书、报告表未经有审批权的生态环境主管部门审查或者审查后未予批准的，建设单位不得开工建设。
单项禁止记录核对
-/
def check_f5c26ac4078e_16 : Rule :=
  ⟨"建设项目的环境影响报告书、报告表未经有审批权的生态环境主管部门审查或者审查后未予批准的，建设单位", ["不得开工建设"]⟩
theorem rule_f5c26ac4078e_16 (e : Evidence) :
    (review check_f5c26ac4078e_16 e = .noneOccurred ↔
      check_f5c26ac4078e_16.prohibitions ≠ [] ∧ e.scope check_f5c26ac4078e_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5c26ac4078e_16.prohibitions, e.occurred s = .no) ∧
    (review check_f5c26ac4078e_16 e = .prohibitedSeen ↔
      check_f5c26ac4078e_16.prohibitions ≠ [] ∧ e.scope check_f5c26ac4078e_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5c26ac4078e_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_f5c26ac4078e_16 e
example : tests check_f5c26ac4078e_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二条（节选）　本省采取必要措施，促进男女平等，消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益。
单项禁止记录核对
-/
def check_d09616cdb5f5_2 : Rule :=
  ⟨"本省采取必要措施，促进男女平等，消除对妇女一切形式的歧视，", ["禁止排斥、限制妇女依法享有和行使各项权益"]⟩
theorem rule_d09616cdb5f5_2 (e : Evidence) :
    (review check_d09616cdb5f5_2 e = .noneOccurred ↔
      check_d09616cdb5f5_2.prohibitions ≠ [] ∧ e.scope check_d09616cdb5f5_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d09616cdb5f5_2.prohibitions, e.occurred s = .no) ∧
    (review check_d09616cdb5f5_2 e = .prohibitedSeen ↔
      check_d09616cdb5f5_2.prohibitions ≠ [] ∧ e.scope check_d09616cdb5f5_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d09616cdb5f5_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_d09616cdb5f5_2 e
example : tests check_d09616cdb5f5_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十五条（节选）　妇女享有与男子平等的继承权，不得以风俗习惯、婚姻状况等为由，剥夺妇女依法享有的继承权。
单项禁止记录核对
-/
def check_d09616cdb5f5_45 : Rule :=
  ⟨"妇女享有与男子平等的继承权，", ["不得以风俗习惯、婚姻状况等为由，剥夺妇女依法享有的继承权"]⟩
theorem rule_d09616cdb5f5_45 (e : Evidence) :
    (review check_d09616cdb5f5_45 e = .noneOccurred ↔
      check_d09616cdb5f5_45.prohibitions ≠ [] ∧ e.scope check_d09616cdb5f5_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d09616cdb5f5_45.prohibitions, e.occurred s = .no) ∧
    (review check_d09616cdb5f5_45 e = .prohibitedSeen ↔
      check_d09616cdb5f5_45.prohibitions ≠ [] ∧ e.scope check_d09616cdb5f5_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d09616cdb5f5_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_d09616cdb5f5_45 e
example : tests check_d09616cdb5f5_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四十八条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点不得通过设置功德箱、奉献箱、乜贴箱等方式，接受和变相接受宗教性质的捐赠。
单项禁止记录核对
-/
def check_35d9f85b351c_48 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点", ["不得通过设置功德箱、奉献箱、乜贴箱等方式，接受和变相接受宗教性质的捐赠"]⟩
theorem rule_35d9f85b351c_48 (e : Evidence) :
    (review check_35d9f85b351c_48 e = .noneOccurred ↔
      check_35d9f85b351c_48.prohibitions ≠ [] ∧ e.scope check_35d9f85b351c_48.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_35d9f85b351c_48.prohibitions, e.occurred s = .no) ∧
    (review check_35d9f85b351c_48 e = .prohibitedSeen ↔
      check_35d9f85b351c_48.prohibitions ≠ [] ∧ e.scope check_35d9f85b351c_48.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_35d9f85b351c_48.prohibitions, e.occurred s = .yes) :=
  outcomes check_35d9f85b351c_48 e
example : tests check_35d9f85b351c_48 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第五十五条（节选）　外国人不得以任何名义或者形式成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校、举办宗教培训班，不得在中国公民中发展教徒、委任宗教教职人员以及进行其他非法传教活动，不得擅自招收以培养宗教教职人员为目的的出国留学人员，不得散发宗教宣传品。
并列禁止记录核对
-/
def check_35d9f85b351c_55 : Rule :=
  ⟨"外国人", ["不得以任何名义或者形式成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校、举办宗教培训班", "不得在中国公民中发展教徒、委任宗教教职人员以及进行其他非法传教活动", "不得擅自招收以培养宗教教职人员为目的的出国留学人员", "不得散发宗教宣传品"]⟩
theorem rule_35d9f85b351c_55 (e : Evidence) :
    (review check_35d9f85b351c_55 e = .noneOccurred ↔
      check_35d9f85b351c_55.prohibitions ≠ [] ∧ e.scope check_35d9f85b351c_55.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_35d9f85b351c_55.prohibitions, e.occurred s = .no) ∧
    (review check_35d9f85b351c_55 e = .prohibitedSeen ↔
      check_35d9f85b351c_55.prohibitions ≠ [] ∧ e.scope check_35d9f85b351c_55.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_35d9f85b351c_55.prohibitions, e.occurred s = .yes) :=
  outcomes check_35d9f85b351c_55 e
example : tests check_35d9f85b351c_55 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二十三条（节选）　鼓励、引导农业劳动者和农业生产经营组织自愿应用农业技术，任何单位或者个人不得强迫。
单项禁止记录核对
-/
def check_ca67efd60384_23 : Rule :=
  ⟨"鼓励、引导农业劳动者和农业生产经营组织自愿应用农业技术，任何单位或者个人", ["不得强迫"]⟩
theorem rule_ca67efd60384_23 (e : Evidence) :
    (review check_ca67efd60384_23 e = .noneOccurred ↔
      check_ca67efd60384_23.prohibitions ≠ [] ∧ e.scope check_ca67efd60384_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca67efd60384_23.prohibitions, e.occurred s = .no) ∧
    (review check_ca67efd60384_23 e = .prohibitedSeen ↔
      check_ca67efd60384_23.prohibitions ≠ [] ∧ e.scope check_ca67efd60384_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca67efd60384_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_ca67efd60384_23 e
example : tests check_ca67efd60384_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第十六条（节选）　经营者之间不得联手实施损害其他竞争对手权益，限制或者妨碍公平竞争的行为。
单项禁止记录核对
-/
def check_25d9b6c42f86_16 : Rule :=
  ⟨"经营者之间", ["不得联手实施损害其他竞争对手权益，限制或者妨碍公平竞争的行为"]⟩
theorem rule_25d9b6c42f86_16 (e : Evidence) :
    (review check_25d9b6c42f86_16 e = .noneOccurred ↔
      check_25d9b6c42f86_16.prohibitions ≠ [] ∧ e.scope check_25d9b6c42f86_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_25d9b6c42f86_16.prohibitions, e.occurred s = .no) ∧
    (review check_25d9b6c42f86_16 e = .prohibitedSeen ↔
      check_25d9b6c42f86_16.prohibitions ≠ [] ∧ e.scope check_25d9b6c42f86_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_25d9b6c42f86_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_25d9b6c42f86_16 e
example : tests check_25d9b6c42f86_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十二条（节选）　从事广播电视节目传送业务的机构不得利用所拥有的网络、频率或者其他资源擅自开办广播电视节目，不得为非法开办的节目以及来源非法的广播电视信号提供传送服务。
并列禁止记录核对
-/
def check_5d84512d94fc_12 : Rule :=
  ⟨"从事广播电视节目传送业务的机构", ["不得利用所拥有的网络、频率或者其他资源擅自开办广播电视节目", "不得为非法开办的节目以及来源非法的广播电视信号提供传送服务"]⟩
theorem rule_5d84512d94fc_12 (e : Evidence) :
    (review check_5d84512d94fc_12 e = .noneOccurred ↔
      check_5d84512d94fc_12.prohibitions ≠ [] ∧ e.scope check_5d84512d94fc_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5d84512d94fc_12.prohibitions, e.occurred s = .no) ∧
    (review check_5d84512d94fc_12 e = .prohibitedSeen ↔
      check_5d84512d94fc_12.prohibitions ≠ [] ∧ e.scope check_5d84512d94fc_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5d84512d94fc_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_5d84512d94fc_12 e
example : tests check_5d84512d94fc_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五十二条（节选）　招标文件中没有规定的评标标准和方法不得作为评标的依据。
单项禁止记录核对
-/
def check_1f012bf1d8d5_52 : Rule :=
  ⟨"招标文件中没有规定的评标标准和方法", ["不得作为评标的依据"]⟩
theorem rule_1f012bf1d8d5_52 (e : Evidence) :
    (review check_1f012bf1d8d5_52 e = .noneOccurred ↔
      check_1f012bf1d8d5_52.prohibitions ≠ [] ∧ e.scope check_1f012bf1d8d5_52.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1f012bf1d8d5_52.prohibitions, e.occurred s = .no) ∧
    (review check_1f012bf1d8d5_52 e = .prohibitedSeen ↔
      check_1f012bf1d8d5_52.prohibitions ≠ [] ∧ e.scope check_1f012bf1d8d5_52.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1f012bf1d8d5_52.prohibitions, e.occurred s = .yes) :=
  outcomes check_1f012bf1d8d5_52 e
example : tests check_1f012bf1d8d5_52 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第三十二条（节选）　任何个人和未经批准的单位，不得向本省管理海域倾倒任何废弃物。
单项禁止记录核对
-/
def check_aed9ba28e3b9_32 : Rule :=
  ⟨"任何个人和未经批准的单位，", ["不得向本省管理海域倾倒任何废弃物"]⟩
theorem rule_aed9ba28e3b9_32 (e : Evidence) :
    (review check_aed9ba28e3b9_32 e = .noneOccurred ↔
      check_aed9ba28e3b9_32.prohibitions ≠ [] ∧ e.scope check_aed9ba28e3b9_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aed9ba28e3b9_32.prohibitions, e.occurred s = .no) ∧
    (review check_aed9ba28e3b9_32 e = .prohibitedSeen ↔
      check_aed9ba28e3b9_32.prohibitions ≠ [] ∧ e.scope check_aed9ba28e3b9_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aed9ba28e3b9_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_aed9ba28e3b9_32 e
example : tests check_aed9ba28e3b9_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第六十二条（节选）　物业管理区域内按照规划建设的公共建筑和共用设施，不得擅自改变用途。
单项禁止记录核对
-/
def check_4ba1afce5484_62 : Rule :=
  ⟨"物业管理区域内按照规划建设的公共建筑和共用设施，", ["不得擅自改变用途"]⟩
theorem rule_4ba1afce5484_62 (e : Evidence) :
    (review check_4ba1afce5484_62 e = .noneOccurred ↔
      check_4ba1afce5484_62.prohibitions ≠ [] ∧ e.scope check_4ba1afce5484_62.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4ba1afce5484_62.prohibitions, e.occurred s = .no) ∧
    (review check_4ba1afce5484_62 e = .prohibitedSeen ↔
      check_4ba1afce5484_62.prohibitions ≠ [] ∧ e.scope check_4ba1afce5484_62.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4ba1afce5484_62.prohibitions, e.occurred s = .yes) :=
  outcomes check_4ba1afce5484_62 e
example : tests check_4ba1afce5484_62 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十五条（节选）　捐赠人不得指定捐赠人的利害关系人作为受益人，不得附加不合理条件，不得利用捐赠从事营利活动。
并列禁止记录核对
-/
def check_b65dfe32da79_25 : Rule :=
  ⟨"捐赠人", ["不得指定捐赠人的利害关系人作为受益人", "不得附加不合理条件", "不得利用捐赠从事营利活动"]⟩
theorem rule_b65dfe32da79_25 (e : Evidence) :
    (review check_b65dfe32da79_25 e = .noneOccurred ↔
      check_b65dfe32da79_25.prohibitions ≠ [] ∧ e.scope check_b65dfe32da79_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b65dfe32da79_25.prohibitions, e.occurred s = .no) ∧
    (review check_b65dfe32da79_25 e = .prohibitedSeen ↔
      check_b65dfe32da79_25.prohibitions ≠ [] ∧ e.scope check_b65dfe32da79_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b65dfe32da79_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_b65dfe32da79_25 e
example : tests check_b65dfe32da79_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第三条（节选）　老年人依法享有宪法和法律、法规规定的各项权利，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_a0eebf2a4b94_3 : Rule :=
  ⟨"老年人依法享有宪法和法律、法规规定的各项权利，任何组织和个人", ["不得侵犯"]⟩
theorem rule_a0eebf2a4b94_3 (e : Evidence) :
    (review check_a0eebf2a4b94_3 e = .noneOccurred ↔
      check_a0eebf2a4b94_3.prohibitions ≠ [] ∧ e.scope check_a0eebf2a4b94_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a0eebf2a4b94_3.prohibitions, e.occurred s = .no) ∧
    (review check_a0eebf2a4b94_3 e = .prohibitedSeen ↔
      check_a0eebf2a4b94_3.prohibitions ≠ [] ∧ e.scope check_a0eebf2a4b94_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a0eebf2a4b94_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_a0eebf2a4b94_3 e
example : tests check_a0eebf2a4b94_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第六十六条（节选）　行政规范性文件不得与法律、法规、规章相抵触。
单项禁止记录核对
-/
def check_9058c6e11002_66 : Rule :=
  ⟨"行政规范性文件", ["不得与法律、法规、规章相抵触"]⟩
theorem rule_9058c6e11002_66 (e : Evidence) :
    (review check_9058c6e11002_66 e = .noneOccurred ↔
      check_9058c6e11002_66.prohibitions ≠ [] ∧ e.scope check_9058c6e11002_66.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9058c6e11002_66.prohibitions, e.occurred s = .no) ∧
    (review check_9058c6e11002_66 e = .prohibitedSeen ↔
      check_9058c6e11002_66.prohibitions ≠ [] ∧ e.scope check_9058c6e11002_66.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9058c6e11002_66.prohibitions, e.occurred s = .yes) :=
  outcomes check_9058c6e11002_66 e
example : tests check_9058c6e11002_66 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第九条（节选）　经营者用于贸易结算的里程计价器、停车和通信等计时收费装置、水和蒸汽流量计以及提供用户使用的水表、电表、燃气表、热量表等计量器具，未经依法检定合格，不得安装和使用。
单项禁止记录核对
-/
def check_cd12087beec2_9 : Rule :=
  ⟨"经营者用于贸易结算的里程计价器、停车和通信等计时收费装置、水和蒸汽流量计以及提供用户使用的水表、电表、燃气表、热量表等计量器具，未经依法检定合格，", ["不得安装和使用"]⟩
theorem rule_cd12087beec2_9 (e : Evidence) :
    (review check_cd12087beec2_9 e = .noneOccurred ↔
      check_cd12087beec2_9.prohibitions ≠ [] ∧ e.scope check_cd12087beec2_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cd12087beec2_9.prohibitions, e.occurred s = .no) ∧
    (review check_cd12087beec2_9 e = .prohibitedSeen ↔
      check_cd12087beec2_9.prohibitions ≠ [] ∧ e.scope check_cd12087beec2_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cd12087beec2_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_cd12087beec2_9 e
example : tests check_cd12087beec2_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十八条（节选）　经营者不得利用异物增大商品的量值或者以其他方法改变贸易量值，损害用户、消费者的利益。
单项禁止记录核对
-/
def check_cd12087beec2_18 : Rule :=
  ⟨"经营者", ["不得利用异物增大商品的量值或者以其他方法改变贸易量值，损害用户、消费者的利益"]⟩
theorem rule_cd12087beec2_18 (e : Evidence) :
    (review check_cd12087beec2_18 e = .noneOccurred ↔
      check_cd12087beec2_18.prohibitions ≠ [] ∧ e.scope check_cd12087beec2_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cd12087beec2_18.prohibitions, e.occurred s = .no) ∧
    (review check_cd12087beec2_18 e = .prohibitedSeen ↔
      check_cd12087beec2_18.prohibitions ≠ [] ∧ e.scope check_cd12087beec2_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cd12087beec2_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_cd12087beec2_18 e
example : tests check_cd12087beec2_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十九条（节选）　在行洪区内禁止设置有碍行洪的各类建筑物和障碍物，禁止种植高秆作物。
并列禁止记录核对
-/
def check_3744af96fb70_19 : Rule :=
  ⟨"在行洪区内", ["禁止设置有碍行洪的各类建筑物和障碍物", "禁止种植高秆作物"]⟩
theorem rule_3744af96fb70_19 (e : Evidence) :
    (review check_3744af96fb70_19 e = .noneOccurred ↔
      check_3744af96fb70_19.prohibitions ≠ [] ∧ e.scope check_3744af96fb70_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3744af96fb70_19.prohibitions, e.occurred s = .no) ∧
    (review check_3744af96fb70_19 e = .prohibitedSeen ↔
      check_3744af96fb70_19.prohibitions ≠ [] ∧ e.scope check_3744af96fb70_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3744af96fb70_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_3744af96fb70_19 e
example : tests check_3744af96fb70_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第二十六条（节选）　非税收入汇缴零余额账户内的资金由执收单位按照规定及时解缴国库或者非税收入财政专户，非税收入财政专户内应缴国库的资金由财政部门按照收入级次和规定的预算科目及时解缴国库，不得拖延和滞留。
单项禁止记录核对
-/
def check_77baf3d05e85_26 : Rule :=
  ⟨"非税收入汇缴零余额账户内的资金由执收单位按照规定及时解缴国库或者非税收入财政专户，非税收入财政专户内应缴国库的资金由财政部门按照收入级次和规定的预算科目及时解缴国库，", ["不得拖延和滞留"]⟩
theorem rule_77baf3d05e85_26 (e : Evidence) :
    (review check_77baf3d05e85_26 e = .noneOccurred ↔
      check_77baf3d05e85_26.prohibitions ≠ [] ∧ e.scope check_77baf3d05e85_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_77baf3d05e85_26.prohibitions, e.occurred s = .no) ∧
    (review check_77baf3d05e85_26 e = .prohibitedSeen ↔
      check_77baf3d05e85_26.prohibitions ≠ [] ∧ e.scope check_77baf3d05e85_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_77baf3d05e85_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_77baf3d05e85_26 e
example : tests check_77baf3d05e85_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十九条（节选）　风景名胜区的土地，任何单位和个人都不得侵占。
单项禁止记录核对
-/
def check_2f536304f663_19 : Rule :=
  ⟨"风景名胜区的土地，任何单位和个人都", ["不得侵占"]⟩
theorem rule_2f536304f663_19 (e : Evidence) :
    (review check_2f536304f663_19 e = .noneOccurred ↔
      check_2f536304f663_19.prohibitions ≠ [] ∧ e.scope check_2f536304f663_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2f536304f663_19.prohibitions, e.occurred s = .no) ∧
    (review check_2f536304f663_19 e = .prohibitedSeen ↔
      check_2f536304f663_19.prohibitions ≠ [] ∧ e.scope check_2f536304f663_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2f536304f663_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_2f536304f663_19 e
example : tests check_2f536304f663_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
