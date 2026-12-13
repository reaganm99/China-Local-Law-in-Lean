import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十六条（节选）　有关政府部门不得以政务服务事项已实现网上全程办理为由，限制经营主体自主选择网上或者现场办理。
单项禁止记录核对
-/
def check_00d0640f5c72_36 : Rule :=
  ⟨"有关政府部门", ["不得以政务服务事项已实现网上全程办理为由，限制经营主体自主选择网上或者现场办理"]⟩
theorem rule_00d0640f5c72_36 (e : Evidence) :
    (review check_00d0640f5c72_36 e = .noneOccurred ↔
      check_00d0640f5c72_36.prohibitions ≠ [] ∧ e.scope check_00d0640f5c72_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00d0640f5c72_36.prohibitions, e.occurred s = .no) ∧
    (review check_00d0640f5c72_36 e = .prohibitedSeen ↔
      check_00d0640f5c72_36.prohibitions ≠ [] ∧ e.scope check_00d0640f5c72_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00d0640f5c72_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_00d0640f5c72_36 e
example : tests check_00d0640f5c72_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十六条（节选）　利用非居住存量土地建设的租赁住房、利用非居住存量房屋改建的租赁住房、利用集体建设用地建设的租赁住房、土地出让相关文件明确要求用于租赁的住房等，不得销售、变相销售，不得用于出租短租住房。
并列禁止记录核对
-/
def check_22d355d9b812_56 : Rule :=
  ⟨"利用非居住存量土地建设的租赁住房、利用非居住存量房屋改建的租赁住房、利用集体建设用地建设的租赁住房、土地出让相关文件明确要求用于租赁的住房等，", ["不得销售、变相销售", "不得用于出租短租住房"]⟩
theorem rule_22d355d9b812_56 (e : Evidence) :
    (review check_22d355d9b812_56 e = .noneOccurred ↔
      check_22d355d9b812_56.prohibitions ≠ [] ∧ e.scope check_22d355d9b812_56.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_22d355d9b812_56.prohibitions, e.occurred s = .no) ∧
    (review check_22d355d9b812_56 e = .prohibitedSeen ↔
      check_22d355d9b812_56.prohibitions ≠ [] ∧ e.scope check_22d355d9b812_56.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_22d355d9b812_56.prohibitions, e.occurred s = .yes) :=
  outcomes check_22d355d9b812_56 e
example : tests check_22d355d9b812_56 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三条（节选）　本市的私营企业和个体工商户是发展首都经济的重要力量，与其他市场主体平等参与市场竞争，其合法权益受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_30c186e41709_3 : Rule :=
  ⟨"本市的私营企业和个体工商户是发展首都经济的重要力量，与其他市场主体平等参与市场竞争，其合法权益受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_30c186e41709_3 (e : Evidence) :
    (review check_30c186e41709_3 e = .noneOccurred ↔
      check_30c186e41709_3.prohibitions ≠ [] ∧ e.scope check_30c186e41709_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_30c186e41709_3.prohibitions, e.occurred s = .no) ∧
    (review check_30c186e41709_3 e = .prohibitedSeen ↔
      check_30c186e41709_3.prohibitions ≠ [] ∧ e.scope check_30c186e41709_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_30c186e41709_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_30c186e41709_3 e
example : tests check_30c186e41709_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第四十七条（节选）　在公园内禁止追逐游客强行兜售物品，影响游览秩序。
单项禁止记录核对
-/
def check_ddf273c16e37_47 : Rule :=
  ⟨"在公园内", ["禁止追逐游客强行兜售物品，影响游览秩序"]⟩
theorem rule_ddf273c16e37_47 (e : Evidence) :
    (review check_ddf273c16e37_47 e = .noneOccurred ↔
      check_ddf273c16e37_47.prohibitions ≠ [] ∧ e.scope check_ddf273c16e37_47.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ddf273c16e37_47.prohibitions, e.occurred s = .no) ∧
    (review check_ddf273c16e37_47 e = .prohibitedSeen ↔
      check_ddf273c16e37_47.prohibitions ≠ [] ∧ e.scope check_ddf273c16e37_47.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ddf273c16e37_47.prohibitions, e.occurred s = .yes) :=
  outcomes check_ddf273c16e37_47 e
example : tests check_ddf273c16e37_47 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第十五条（节选）　经营者制定的格式条款、通知、声明、店堂告示、消费者须知等不得包含概不退款、不补办、解释权归经营者等对消费者不公平、不合理的规定。
单项禁止记录核对
-/
def check_490acade2619_15 : Rule :=
  ⟨"经营者制定的格式条款、通知、声明、店堂告示、消费者须知等", ["不得包含概不退款、不补办、解释权归经营者等对消费者不公平、不合理的规定"]⟩
theorem rule_490acade2619_15 (e : Evidence) :
    (review check_490acade2619_15 e = .noneOccurred ↔
      check_490acade2619_15.prohibitions ≠ [] ∧ e.scope check_490acade2619_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_490acade2619_15.prohibitions, e.occurred s = .no) ∧
    (review check_490acade2619_15 e = .prohibitedSeen ↔
      check_490acade2619_15.prohibitions ≠ [] ∧ e.scope check_490acade2619_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_490acade2619_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_490acade2619_15 e
example : tests check_490acade2619_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十二条（节选）　本市禁止新建、扩建炼油、水泥、炼焦、钢铁、有色金属冶炼、铸造、平板玻璃、陶瓷、沥青防水卷材、人造板、粘土砖等制造加工项目以及非金属矿采选等矿产资源开发项目。
单项禁止记录核对
-/
def check_070b03337fb1_52 : Rule :=
  ⟨"本市", ["禁止新建、扩建炼油、水泥、炼焦、钢铁、有色金属冶炼、铸造、平板玻璃、陶瓷、沥青防水卷材、人造板、粘土砖等制造加工项目以及非金属矿采选等矿产资源开发项目"]⟩
theorem rule_070b03337fb1_52 (e : Evidence) :
    (review check_070b03337fb1_52 e = .noneOccurred ↔
      check_070b03337fb1_52.prohibitions ≠ [] ∧ e.scope check_070b03337fb1_52.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_070b03337fb1_52.prohibitions, e.occurred s = .no) ∧
    (review check_070b03337fb1_52 e = .prohibitedSeen ↔
      check_070b03337fb1_52.prohibitions ≠ [] ∧ e.scope check_070b03337fb1_52.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_070b03337fb1_52.prohibitions, e.occurred s = .yes) :=
  outcomes check_070b03337fb1_52 e
example : tests check_070b03337fb1_52 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十二条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点不得组织、举行宗教活动，不得接受宗教性的捐赠。
并列禁止记录核对
-/
def check_30bb351ee42a_32 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点", ["不得组织、举行宗教活动", "不得接受宗教性的捐赠"]⟩
theorem rule_30bb351ee42a_32 (e : Evidence) :
    (review check_30bb351ee42a_32 e = .noneOccurred ↔
      check_30bb351ee42a_32.prohibitions ≠ [] ∧ e.scope check_30bb351ee42a_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_30bb351ee42a_32.prohibitions, e.occurred s = .no) ∧
    (review check_30bb351ee42a_32 e = .prohibitedSeen ↔
      check_30bb351ee42a_32.prohibitions ≠ [] ∧ e.scope check_30bb351ee42a_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_30bb351ee42a_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_30bb351ee42a_32 e
example : tests check_30bb351ee42a_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第二条（节选）　归侨、侨眷享有宪法和法律赋予的公民的权利，履行宪法和法律规定的公民的义务，任何组织和个人不得歧视。
单项禁止记录核对
-/
def check_5a30ec14cc75_2 : Rule :=
  ⟨"归侨、侨眷享有宪法和法律赋予的公民的权利，履行宪法和法律规定的公民的义务，任何组织和个人", ["不得歧视"]⟩
theorem rule_5a30ec14cc75_2 (e : Evidence) :
    (review check_5a30ec14cc75_2 e = .noneOccurred ↔
      check_5a30ec14cc75_2.prohibitions ≠ [] ∧ e.scope check_5a30ec14cc75_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5a30ec14cc75_2.prohibitions, e.occurred s = .no) ∧
    (review check_5a30ec14cc75_2 e = .prohibitedSeen ↔
      check_5a30ec14cc75_2.prohibitions ≠ [] ∧ e.scope check_5a30ec14cc75_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5a30ec14cc75_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_5a30ec14cc75_2 e
example : tests check_5a30ec14cc75_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十四条（节选）　民办学校在筹备设立期内不得招生。
单项禁止记录核对
-/
def check_637859406bb9_14 : Rule :=
  ⟨"民办学校在筹备设立期内", ["不得招生"]⟩
theorem rule_637859406bb9_14 (e : Evidence) :
    (review check_637859406bb9_14 e = .noneOccurred ↔
      check_637859406bb9_14.prohibitions ≠ [] ∧ e.scope check_637859406bb9_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_637859406bb9_14.prohibitions, e.occurred s = .no) ∧
    (review check_637859406bb9_14 e = .prohibitedSeen ↔
      check_637859406bb9_14.prohibitions ≠ [] ∧ e.scope check_637859406bb9_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_637859406bb9_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_637859406bb9_14 e
example : tests check_637859406bb9_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第十七条（节选）　捕捞许可证不得买卖、出租或者以其他形式非法转让，不得涂改。
并列禁止记录核对
-/
def check_a9d6f84a4a88_17 : Rule :=
  ⟨"捕捞许可证", ["不得买卖、出租或者以其他形式非法转让", "不得涂改"]⟩
theorem rule_a9d6f84a4a88_17 (e : Evidence) :
    (review check_a9d6f84a4a88_17 e = .noneOccurred ↔
      check_a9d6f84a4a88_17.prohibitions ≠ [] ∧ e.scope check_a9d6f84a4a88_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a9d6f84a4a88_17.prohibitions, e.occurred s = .no) ∧
    (review check_a9d6f84a4a88_17 e = .prohibitedSeen ↔
      check_a9d6f84a4a88_17.prohibitions ≠ [] ∧ e.scope check_a9d6f84a4a88_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a9d6f84a4a88_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_a9d6f84a4a88_17 e
example : tests check_a9d6f84a4a88_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十条（节选）　密云水库、怀柔水库禁止垂钓。
单项禁止记录核对
-/
def check_a9d6f84a4a88_20 : Rule :=
  ⟨"密云水库、怀柔水库", ["禁止垂钓"]⟩
theorem rule_a9d6f84a4a88_20 (e : Evidence) :
    (review check_a9d6f84a4a88_20 e = .noneOccurred ↔
      check_a9d6f84a4a88_20.prohibitions ≠ [] ∧ e.scope check_a9d6f84a4a88_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a9d6f84a4a88_20.prohibitions, e.occurred s = .no) ∧
    (review check_a9d6f84a4a88_20 e = .prohibitedSeen ↔
      check_a9d6f84a4a88_20.prohibitions ≠ [] ∧ e.scope check_a9d6f84a4a88_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a9d6f84a4a88_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_a9d6f84a4a88_20 e
example : tests check_a9d6f84a4a88_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第十八条（节选）　在河道、湖泊管理范围内，禁止从事《北京市河湖保护管理条例》第十九条、第二十条所规定的影响河势稳定、危害河岸堤防安全和妨碍河道行洪的行为。
单项禁止记录核对
-/
def check_48a8b1488034_18 : Rule :=
  ⟨"在河道、湖泊管理范围内，", ["禁止从事《北京市河湖保护管理条例》第十九条、第二十条所规定的影响河势稳定、危害河岸堤防安全和妨碍河道行洪的行为"]⟩
theorem rule_48a8b1488034_18 (e : Evidence) :
    (review check_48a8b1488034_18 e = .noneOccurred ↔
      check_48a8b1488034_18.prohibitions ≠ [] ∧ e.scope check_48a8b1488034_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48a8b1488034_18.prohibitions, e.occurred s = .no) ∧
    (review check_48a8b1488034_18 e = .prohibitedSeen ↔
      check_48a8b1488034_18.prohibitions ≠ [] ∧ e.scope check_48a8b1488034_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48a8b1488034_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_48a8b1488034_18 e
example : tests check_48a8b1488034_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十一条（节选）　依法举行的集会、游行、示威，除申请参加的人员外，其他人员不得加入。
单项禁止记录核对
-/
def check_9b2965b41970_11 : Rule :=
  ⟨"依法举行的集会、游行、示威，除申请参加的人员外，其他人员", ["不得加入"]⟩
theorem rule_9b2965b41970_11 (e : Evidence) :
    (review check_9b2965b41970_11 e = .noneOccurred ↔
      check_9b2965b41970_11.prohibitions ≠ [] ∧ e.scope check_9b2965b41970_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9b2965b41970_11.prohibitions, e.occurred s = .no) ∧
    (review check_9b2965b41970_11 e = .prohibitedSeen ↔
      check_9b2965b41970_11.prohibitions ≠ [] ∧ e.scope check_9b2965b41970_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9b2965b41970_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_9b2965b41970_11 e
example : tests check_9b2965b41970_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二十五条（节选）　少数民族公民有保持或者改革自己风俗习惯的自由，任何组织和个人不得干涉。
单项禁止记录核对
-/
def check_3a418b23f3a3_25 : Rule :=
  ⟨"少数民族公民有保持或者改革自己风俗习惯的自由，任何组织和个人", ["不得干涉"]⟩
theorem rule_3a418b23f3a3_25 (e : Evidence) :
    (review check_3a418b23f3a3_25 e = .noneOccurred ↔
      check_3a418b23f3a3_25.prohibitions ≠ [] ∧ e.scope check_3a418b23f3a3_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3a418b23f3a3_25.prohibitions, e.occurred s = .no) ∧
    (review check_3a418b23f3a3_25 e = .prohibitedSeen ↔
      check_3a418b23f3a3_25.prohibitions ≠ [] ∧ e.scope check_3a418b23f3a3_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3a418b23f3a3_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_3a418b23f3a3_25 e
example : tests check_3a418b23f3a3_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三十四条（节选）　宾馆、旅店以及其他公共活动场所，不得以风俗习惯为由，拒绝接待少数民族公民。
单项禁止记录核对
-/
def check_3a418b23f3a3_34 : Rule :=
  ⟨"宾馆、旅店以及其他公共活动场所，", ["不得以风俗习惯为由，拒绝接待少数民族公民"]⟩
theorem rule_3a418b23f3a3_34 (e : Evidence) :
    (review check_3a418b23f3a3_34 e = .noneOccurred ↔
      check_3a418b23f3a3_34.prohibitions ≠ [] ∧ e.scope check_3a418b23f3a3_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3a418b23f3a3_34.prohibitions, e.occurred s = .no) ∧
    (review check_3a418b23f3a3_34 e = .prohibitedSeen ↔
      check_3a418b23f3a3_34.prohibitions ≠ [] ∧ e.scope check_3a418b23f3a3_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3a418b23f3a3_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_3a418b23f3a3_34 e
example : tests check_3a418b23f3a3_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十二条（节选）　技术交易会的举办者不得作虚假宣传，非法牟利。
单项禁止记录核对
-/
def check_c045ca4c6261_12 : Rule :=
  ⟨"技术交易会的举办者", ["不得作虚假宣传，非法牟利"]⟩
theorem rule_c045ca4c6261_12 (e : Evidence) :
    (review check_c045ca4c6261_12 e = .noneOccurred ↔
      check_c045ca4c6261_12.prohibitions ≠ [] ∧ e.scope check_c045ca4c6261_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c045ca4c6261_12.prohibitions, e.occurred s = .no) ∧
    (review check_c045ca4c6261_12 e = .prohibitedSeen ↔
      check_c045ca4c6261_12.prohibitions ≠ [] ∧ e.scope check_c045ca4c6261_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c045ca4c6261_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_c045ca4c6261_12 e
example : tests check_c045ca4c6261_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第十四条（节选）　子女或者其他亲属对老年人再婚不得阻止和歧视，不得干涉老年人再婚后的家庭生活和对自有财产的处置。
并列禁止记录核对
-/
def check_e5aafec255f5_14 : Rule :=
  ⟨"子女或者其他亲属对老年人再婚", ["不得阻止和歧视", "不得干涉老年人再婚后的家庭生活和对自有财产的处置"]⟩
theorem rule_e5aafec255f5_14 (e : Evidence) :
    (review check_e5aafec255f5_14 e = .noneOccurred ↔
      check_e5aafec255f5_14.prohibitions ≠ [] ∧ e.scope check_e5aafec255f5_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e5aafec255f5_14.prohibitions, e.occurred s = .no) ∧
    (review check_e5aafec255f5_14 e = .prohibitedSeen ↔
      check_e5aafec255f5_14.prohibitions ≠ [] ∧ e.scope check_e5aafec255f5_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e5aafec255f5_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_e5aafec255f5_14 e
example : tests check_e5aafec255f5_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十三条（节选）　区人民政府工作部门未经区人民政府统一组织不得对街道办事处工作进行考核。
单项禁止记录核对
-/
def check_bb64a57ec8c1_43 : Rule :=
  ⟨"区人民政府工作部门未经区人民政府统一组织", ["不得对街道办事处工作进行考核"]⟩
theorem rule_bb64a57ec8c1_43 (e : Evidence) :
    (review check_bb64a57ec8c1_43 e = .noneOccurred ↔
      check_bb64a57ec8c1_43.prohibitions ≠ [] ∧ e.scope check_bb64a57ec8c1_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bb64a57ec8c1_43.prohibitions, e.occurred s = .no) ∧
    (review check_bb64a57ec8c1_43 e = .prohibitedSeen ↔
      check_bb64a57ec8c1_43.prohibitions ≠ [] ∧ e.scope check_bb64a57ec8c1_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bb64a57ec8c1_43.prohibitions, e.occurred s = .yes) :=
  outcomes check_bb64a57ec8c1_43 e
example : tests check_bb64a57ec8c1_43 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
