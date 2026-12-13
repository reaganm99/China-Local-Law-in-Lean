import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十六条（节选）　片区管理机构应当真实、准确、及时、完整报送有关统计资料。
义务履行逐份记录核对
-/
def check_3add263d9e0c_16 : Rule :=
  ⟨"片区管理机构", .duty, "真实、准确、及时、完整报送有关统计资料"⟩
theorem rule_3add263d9e0c_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_3add263d9e0c_16 s allSeen xs = positive check_3add263d9e0c_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3add263d9e0c_16 x) ∧
    (review check_3add263d9e0c_16 s allSeen xs = negative check_3add263d9e0c_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3add263d9e0c_16 xs = .no) :=
  ⟨positive_iff check_3add263d9e0c_16 s allSeen xs, negative_iff check_3add263d9e0c_16 s allSeen xs⟩
example : tests check_3add263d9e0c_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四十六条（节选）　省人民政府可以根据本条例制定单项管理规定。
可选行为逐份记录核对
-/
def check_eb2e8e50a99c_46 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定单项管理规定"⟩
theorem rule_eb2e8e50a99c_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb2e8e50a99c_46 s allSeen xs = positive check_eb2e8e50a99c_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb2e8e50a99c_46 x) ∧
    (review check_eb2e8e50a99c_46 s allSeen xs = negative check_eb2e8e50a99c_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb2e8e50a99c_46 xs = .no) :=
  ⟨positive_iff check_eb2e8e50a99c_46 s allSeen xs, negative_iff check_eb2e8e50a99c_46 s allSeen xs⟩
example : tests check_eb2e8e50a99c_46 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十六条（节选）　有关专门委员会和常务委员会工作机构应当汇总整理常务委员会组成人员的审议意见，向主任会议报告。
义务履行逐份记录核对
-/
def check_4ed353778875_26 : Rule :=
  ⟨"有关专门委员会和常务委员会工作机构", .duty, "汇总整理常务委员会组成人员的审议意见，向主任会议报告"⟩
theorem rule_4ed353778875_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_4ed353778875_26 s allSeen xs = positive check_4ed353778875_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4ed353778875_26 x) ∧
    (review check_4ed353778875_26 s allSeen xs = negative check_4ed353778875_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4ed353778875_26 xs = .no) :=
  ⟨positive_iff check_4ed353778875_26 s allSeen xs, negative_iff check_4ed353778875_26 s allSeen xs⟩
example : tests check_4ed353778875_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十条（节选）　企业可以采取科技成果和知识产权入股、科技成果收益分成、股权奖励等方式，与研究开发机构、高等院校和科技人员开展产学研用的合作。
可选行为逐份记录核对
-/
def check_7dea78ae7455_20 : Rule :=
  ⟨"企业", .permission, "采取科技成果和知识产权入股、科技成果收益分成、股权奖励等方式，与研究开发机构、高等院校和科技人员开展产学研用的合作"⟩
theorem rule_7dea78ae7455_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_7dea78ae7455_20 s allSeen xs = positive check_7dea78ae7455_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7dea78ae7455_20 x) ∧
    (review check_7dea78ae7455_20 s allSeen xs = negative check_7dea78ae7455_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7dea78ae7455_20 xs = .no) :=
  ⟨positive_iff check_7dea78ae7455_20 s allSeen xs, negative_iff check_7dea78ae7455_20 s allSeen xs⟩
example : tests check_7dea78ae7455_20 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七十六条（节选）　企业可以网上填报本企业法律文书送达地址，并对填报地址真实性以及及时有效接受人民法院、行政机关和仲裁机构送达的法律文书负责。
可选行为逐份记录核对
-/
def check_db1269d466ad_76 : Rule :=
  ⟨"企业", .permission, "网上填报本企业法律文书送达地址，并对填报地址真实性以及及时有效接受人民法院、行政机关和仲裁机构送达的法律文书负责"⟩
theorem rule_db1269d466ad_76 (s allSeen : Fact) (xs : List Entry) :
    (review check_db1269d466ad_76 s allSeen xs = positive check_db1269d466ad_76.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_db1269d466ad_76 x) ∧
    (review check_db1269d466ad_76 s allSeen xs = negative check_db1269d466ad_76.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_db1269d466ad_76 xs = .no) :=
  ⟨positive_iff check_db1269d466ad_76 s allSeen xs, negative_iff check_db1269d466ad_76 s allSeen xs⟩
example : tests check_db1269d466ad_76 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第九条（节选）　社区居民委员会、村民委员会等基层组织应当组织、推广小型多样的全民健身活动。
义务履行逐份记录核对
-/
def check_1e18a7c7c51a_9 : Rule :=
  ⟨"社区居民委员会、村民委员会等基层组织", .duty, "组织、推广小型多样的全民健身活动"⟩
theorem rule_1e18a7c7c51a_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_1e18a7c7c51a_9 s allSeen xs = positive check_1e18a7c7c51a_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1e18a7c7c51a_9 x) ∧
    (review check_1e18a7c7c51a_9 s allSeen xs = negative check_1e18a7c7c51a_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1e18a7c7c51a_9 xs = .no) :=
  ⟨positive_iff check_1e18a7c7c51a_9 s allSeen xs, negative_iff check_1e18a7c7c51a_9 s allSeen xs⟩
example : tests check_1e18a7c7c51a_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第十五条（节选）　公证机构可以对自然人、法人或者其他组织在有法律意义的文书上签名、捺指印或者盖章的行为，以及使用数据电文、电子签名的行为进行证明。
可选行为逐份记录核对
-/
def check_0b7b3c3720a4_15 : Rule :=
  ⟨"公证机构", .permission, "对自然人、法人或者其他组织在有法律意义的文书上签名、捺指印或者盖章的行为，以及使用数据电文、电子签名的行为进行证明"⟩
theorem rule_0b7b3c3720a4_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b7b3c3720a4_15 s allSeen xs = positive check_0b7b3c3720a4_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b7b3c3720a4_15 x) ∧
    (review check_0b7b3c3720a4_15 s allSeen xs = negative check_0b7b3c3720a4_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b7b3c3720a4_15 xs = .no) :=
  ⟨positive_iff check_0b7b3c3720a4_15 s allSeen xs, negative_iff check_0b7b3c3720a4_15 s allSeen xs⟩
example : tests check_0b7b3c3720a4_15 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十二条（节选）　历史文化名城、名镇和历史文化保护区所在地人民政府应当组织力量，整顿流散文物市场，防止珍贵文物流失。
义务履行逐份记录核对
-/
def check_2890a8c09f0c_32 : Rule :=
  ⟨"历史文化名城、名镇和历史文化保护区所在地人民政府", .duty, "组织力量，整顿流散文物市场，防止珍贵文物流失"⟩
theorem rule_2890a8c09f0c_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_2890a8c09f0c_32 s allSeen xs = positive check_2890a8c09f0c_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2890a8c09f0c_32 x) ∧
    (review check_2890a8c09f0c_32 s allSeen xs = negative check_2890a8c09f0c_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2890a8c09f0c_32 xs = .no) :=
  ⟨positive_iff check_2890a8c09f0c_32 s allSeen xs, negative_iff check_2890a8c09f0c_32 s allSeen xs⟩
example : tests check_2890a8c09f0c_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第四十八条（节选）　省人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_84326c0042c0_48 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_84326c0042c0_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_84326c0042c0_48 s allSeen xs = positive check_84326c0042c0_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84326c0042c0_48 x) ∧
    (review check_84326c0042c0_48 s allSeen xs = negative check_84326c0042c0_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84326c0042c0_48 xs = .no) :=
  ⟨positive_iff check_84326c0042c0_48 s allSeen xs, negative_iff check_84326c0042c0_48 s allSeen xs⟩
example : tests check_84326c0042c0_48 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第五十二条（节选）　地方金融组织应当立足服务当地实体经济，支持中小企业和农民、农业、农村经济组织融资。
义务履行逐份记录核对
-/
def check_76758f2bcbd7_52 : Rule :=
  ⟨"地方金融组织", .duty, "立足服务当地实体经济，支持中小企业和农民、农业、农村经济组织融资"⟩
theorem rule_76758f2bcbd7_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_76758f2bcbd7_52 s allSeen xs = positive check_76758f2bcbd7_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76758f2bcbd7_52 x) ∧
    (review check_76758f2bcbd7_52 s allSeen xs = negative check_76758f2bcbd7_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76758f2bcbd7_52 xs = .no) :=
  ⟨positive_iff check_76758f2bcbd7_52 s allSeen xs, negative_iff check_76758f2bcbd7_52 s allSeen xs⟩
example : tests check_76758f2bcbd7_52 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十九条（节选）　省人民政府可以根据本条例制定具体实施细则。
可选行为逐份记录核对
-/
def check_34af40edb745_39 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定具体实施细则"⟩
theorem rule_34af40edb745_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_34af40edb745_39 s allSeen xs = positive check_34af40edb745_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34af40edb745_39 x) ∧
    (review check_34af40edb745_39 s allSeen xs = negative check_34af40edb745_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34af40edb745_39 xs = .no) :=
  ⟨positive_iff check_34af40edb745_39 s allSeen xs, negative_iff check_34af40edb745_39 s allSeen xs⟩
example : tests check_34af40edb745_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第四条（节选）　太湖风景名胜区所在地县级以上地方人民政府应当正确处理城乡建设与风景名胜资源保护的关系，采取有效措施，加强保护太湖风景名胜区的自然景观、人文景观及其所处的大气、水体、地貌等自然环境；
义务履行逐份记录核对
-/
def check_7cb34833cf75_4 : Rule :=
  ⟨"太湖风景名胜区所在地县级以上地方人民政府", .duty, "正确处理城乡建设与风景名胜资源保护的关系，采取有效措施，加强保护太湖风景名胜区的自然景观、人文景观及其所处的大气、水体、地貌等自然环境"⟩
theorem rule_7cb34833cf75_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_7cb34833cf75_4 s allSeen xs = positive check_7cb34833cf75_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7cb34833cf75_4 x) ∧
    (review check_7cb34833cf75_4 s allSeen xs = negative check_7cb34833cf75_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7cb34833cf75_4 xs = .no) :=
  ⟨positive_iff check_7cb34833cf75_4 s allSeen xs, negative_iff check_7cb34833cf75_4 s allSeen xs⟩
example : tests check_7cb34833cf75_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五条（节选）　工会、共产主义青年团、残疾人联合会等群团组织应当在各自的工作范围内，做好维护妇女权益的工作。
义务履行逐份记录核对
-/
def check_d09616cdb5f5_5 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等群团组织", .duty, "在各自的工作范围内，做好维护妇女权益的工作"⟩
theorem rule_d09616cdb5f5_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_d09616cdb5f5_5 s allSeen xs = positive check_d09616cdb5f5_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d09616cdb5f5_5 x) ∧
    (review check_d09616cdb5f5_5 s allSeen xs = negative check_d09616cdb5f5_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d09616cdb5f5_5 xs = .no) :=
  ⟨positive_iff check_d09616cdb5f5_5 s allSeen xs, negative_iff check_d09616cdb5f5_5 s allSeen xs⟩
example : tests check_d09616cdb5f5_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十六条（节选）　县（市、区）宗教事务部门应当关注流动人口中信教公民的信仰需求，引导其到依法登记的宗教活动场所参加宗教活动。
义务履行逐份记录核对
-/
def check_35d9f85b351c_36 : Rule :=
  ⟨"县（市、区）宗教事务部门", .duty, "关注流动人口中信教公民的信仰需求，引导其到依法登记的宗教活动场所参加宗教活动"⟩
theorem rule_35d9f85b351c_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_35d9f85b351c_36 s allSeen xs = positive check_35d9f85b351c_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_35d9f85b351c_36 x) ∧
    (review check_35d9f85b351c_36 s allSeen xs = negative check_35d9f85b351c_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_35d9f85b351c_36 xs = .no) :=
  ⟨positive_iff check_35d9f85b351c_36 s allSeen xs, negative_iff check_35d9f85b351c_36 s allSeen xs⟩
example : tests check_35d9f85b351c_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十八条（节选）　县级以上的地方各级人民代表大会常务委员会代表工作机构和乡级人民代表大会主席团应当为本级人民代表大会代表制发代表证，便于代表执行代表职务。
义务履行逐份记录核对
-/
def check_082aca1a2496_38 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会代表工作机构和乡级人民代表大会主席团", .duty, "为本级人民代表大会代表制发代表证，便于代表执行代表职务"⟩
theorem rule_082aca1a2496_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_082aca1a2496_38 s allSeen xs = positive check_082aca1a2496_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_082aca1a2496_38 x) ∧
    (review check_082aca1a2496_38 s allSeen xs = negative check_082aca1a2496_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_082aca1a2496_38 xs = .no) :=
  ⟨positive_iff check_082aca1a2496_38 s allSeen xs, negative_iff check_082aca1a2496_38 s allSeen xs⟩
example : tests check_082aca1a2496_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二条（节选）　工会必须遵守、维护宪法，以宪法为根本的活动准则，依照《工会法》和《中国工会章程》独立自主地开展工作。
义务履行逐份记录核对
-/
def check_7c677d2a6b44_2 : Rule :=
  ⟨"工会", .duty, "遵守、维护宪法，以宪法为根本的活动准则，依照《工会法》和《中国工会章程》独立自主地开展工作"⟩
theorem rule_7c677d2a6b44_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_7c677d2a6b44_2 s allSeen xs = positive check_7c677d2a6b44_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7c677d2a6b44_2 x) ∧
    (review check_7c677d2a6b44_2 s allSeen xs = negative check_7c677d2a6b44_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7c677d2a6b44_2 xs = .no) :=
  ⟨positive_iff check_7c677d2a6b44_2 s allSeen xs, negative_iff check_7c677d2a6b44_2 s allSeen xs⟩
example : tests check_7c677d2a6b44_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第七条（节选）　地方各级人民政府和有关单位应当给予支持。
义务履行逐份记录核对
-/
def check_1b8f62231854_7 : Rule :=
  ⟨"地方各级人民政府和有关单位", .duty, "给予支持"⟩
theorem rule_1b8f62231854_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_1b8f62231854_7 s allSeen xs = positive check_1b8f62231854_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1b8f62231854_7 x) ∧
    (review check_1b8f62231854_7 s allSeen xs = negative check_1b8f62231854_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1b8f62231854_7 xs = .no) :=
  ⟨positive_iff check_1b8f62231854_7 s allSeen xs, negative_iff check_1b8f62231854_7 s allSeen xs⟩
example : tests check_1b8f62231854_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第七条（节选）　教师应当模范地遵守《教师法》和其他法律、法规。
义务履行逐份记录核对
-/
def check_59e9445b233c_7 : Rule :=
  ⟨"教师", .duty, "模范地遵守《教师法》和其他法律、法规"⟩
theorem rule_59e9445b233c_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_59e9445b233c_7 s allSeen xs = positive check_59e9445b233c_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59e9445b233c_7 x) ∧
    (review check_59e9445b233c_7 s allSeen xs = negative check_59e9445b233c_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59e9445b233c_7 xs = .no) :=
  ⟨positive_iff check_59e9445b233c_7 s allSeen xs, negative_iff check_59e9445b233c_7 s allSeen xs⟩
example : tests check_59e9445b233c_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三十五条（节选）　乡镇人民政府或者县（市、区）人民政府应当为村民委员会成员以及其他村务工作者提供培训，帮助其提升政治素质、法治意识、政策水平和服务能力。
义务履行逐份记录核对
-/
def check_390bd60ff713_35 : Rule :=
  ⟨"乡镇人民政府或者县（市、区）人民政府", .duty, "为村民委员会成员以及其他村务工作者提供培训，帮助其提升政治素质、法治意识、政策水平和服务能力"⟩
theorem rule_390bd60ff713_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_390bd60ff713_35 s allSeen xs = positive check_390bd60ff713_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_390bd60ff713_35 x) ∧
    (review check_390bd60ff713_35 s allSeen xs = negative check_390bd60ff713_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_390bd60ff713_35 xs = .no) :=
  ⟨positive_iff check_390bd60ff713_35 s allSeen xs, negative_iff check_390bd60ff713_35 s allSeen xs⟩
example : tests check_390bd60ff713_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第二十八条（节选）　幼儿园、中小学、中等职业学校应当了解未成年人家庭教育情况，指导未成年人父母或者其他监护人掌握科学的家庭教育方法。
义务履行逐份记录核对
-/
def check_fe8beeab724c_28 : Rule :=
  ⟨"幼儿园、中小学、中等职业学校", .duty, "了解未成年人家庭教育情况，指导未成年人父母或者其他监护人掌握科学的家庭教育方法"⟩
theorem rule_fe8beeab724c_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_fe8beeab724c_28 s allSeen xs = positive check_fe8beeab724c_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fe8beeab724c_28 x) ∧
    (review check_fe8beeab724c_28 s allSeen xs = negative check_fe8beeab724c_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fe8beeab724c_28 xs = .no) :=
  ⟨positive_iff check_fe8beeab724c_28 s allSeen xs, negative_iff check_fe8beeab724c_28 s allSeen xs⟩
example : tests check_fe8beeab724c_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第二十七条（节选）　企业联合会、企业家协会、工商业联合会等组织应当支持、配合工会依法实施劳动法律监督。
义务履行逐份记录核对
-/
def check_9ceba6c05c3d_27 : Rule :=
  ⟨"企业联合会、企业家协会、工商业联合会等组织", .duty, "支持、配合工会依法实施劳动法律监督"⟩
theorem rule_9ceba6c05c3d_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ceba6c05c3d_27 s allSeen xs = positive check_9ceba6c05c3d_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ceba6c05c3d_27 x) ∧
    (review check_9ceba6c05c3d_27 s allSeen xs = negative check_9ceba6c05c3d_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ceba6c05c3d_27 xs = .no) :=
  ⟨positive_iff check_9ceba6c05c3d_27 s allSeen xs, negative_iff check_9ceba6c05c3d_27 s allSeen xs⟩
example : tests check_9ceba6c05c3d_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第十四条（节选）　用人单位应当在与劳动者约定的日期支付工资；
义务履行逐份记录核对
-/
def check_3a48a7636af6_14 : Rule :=
  ⟨"用人单位", .duty, "在与劳动者约定的日期支付工资"⟩
theorem rule_3a48a7636af6_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a48a7636af6_14 s allSeen xs = positive check_3a48a7636af6_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a48a7636af6_14 x) ∧
    (review check_3a48a7636af6_14 s allSeen xs = negative check_3a48a7636af6_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a48a7636af6_14 xs = .no) :=
  ⟨positive_iff check_3a48a7636af6_14 s allSeen xs, negative_iff check_3a48a7636af6_14 s allSeen xs⟩
example : tests check_3a48a7636af6_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第七条（节选）　广播电视从业人员应当践行社会主义核心价值观，遵守宪法法律法规，恪守职业道德。
义务履行逐份记录核对
-/
def check_5d84512d94fc_7 : Rule :=
  ⟨"广播电视从业人员", .duty, "践行社会主义核心价值观，遵守宪法法律法规，恪守职业道德"⟩
theorem rule_5d84512d94fc_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_5d84512d94fc_7 s allSeen xs = positive check_5d84512d94fc_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5d84512d94fc_7 x) ∧
    (review check_5d84512d94fc_7 s allSeen xs = negative check_5d84512d94fc_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5d84512d94fc_7 xs = .no) :=
  ⟨positive_iff check_5d84512d94fc_7 s allSeen xs, negative_iff check_5d84512d94fc_7 s allSeen xs⟩
example : tests check_5d84512d94fc_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位和城乡基层群众性自治组织，应当做好所属范围内的残疾人工作。
义务履行逐份记录核对
-/
def check_fa87354493a0_7 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和城乡基层群众性自治组织", .duty, "做好所属范围内的残疾人工作"⟩
theorem rule_fa87354493a0_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_fa87354493a0_7 s allSeen xs = positive check_fa87354493a0_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fa87354493a0_7 x) ∧
    (review check_fa87354493a0_7 s allSeen xs = negative check_fa87354493a0_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fa87354493a0_7 xs = .no) :=
  ⟨positive_iff check_fa87354493a0_7 s allSeen xs, negative_iff check_fa87354493a0_7 s allSeen xs⟩
example : tests check_fa87354493a0_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第十九条（节选）　通信、航运、港口、航空等企业及其工作人员应当协助和配合做好水上搜寻救助有关工作。
义务履行逐份记录核对
-/
def check_87c1b1e47fd8_19 : Rule :=
  ⟨"通信、航运、港口、航空等企业及其工作人员", .duty, "协助和配合做好水上搜寻救助有关工作"⟩
theorem rule_87c1b1e47fd8_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_87c1b1e47fd8_19 s allSeen xs = positive check_87c1b1e47fd8_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87c1b1e47fd8_19 x) ∧
    (review check_87c1b1e47fd8_19 s allSeen xs = negative check_87c1b1e47fd8_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87c1b1e47fd8_19 xs = .no) :=
  ⟨positive_iff check_87c1b1e47fd8_19 s allSeen xs, negative_iff check_87c1b1e47fd8_19 s allSeen xs⟩
example : tests check_87c1b1e47fd8_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第七条（节选）　律师协会、基层法律服务工作者协会等法律服务行业协会应当指导和支持律师事务所、律师、基层法律服务所、基层法律服务工作者参与法律援助工作。
义务履行逐份记录核对
-/
def check_32614bfcebe5_7 : Rule :=
  ⟨"律师协会、基层法律服务工作者协会等法律服务行业协会", .duty, "指导和支持律师事务所、律师、基层法律服务所、基层法律服务工作者参与法律援助工作"⟩
theorem rule_32614bfcebe5_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_32614bfcebe5_7 s allSeen xs = positive check_32614bfcebe5_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32614bfcebe5_7 x) ∧
    (review check_32614bfcebe5_7 s allSeen xs = negative check_32614bfcebe5_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32614bfcebe5_7 xs = .no) :=
  ⟨positive_iff check_32614bfcebe5_7 s allSeen xs, negative_iff check_32614bfcebe5_7 s allSeen xs⟩
example : tests check_32614bfcebe5_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第十四条（节选）　生产经营单位应当于每年第一季度完成较大以上安全风险报告；
义务履行逐份记录核对
-/
def check_b926d136596c_14 : Rule :=
  ⟨"生产经营单位", .duty, "于每年第一季度完成较大以上安全风险报告"⟩
theorem rule_b926d136596c_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_b926d136596c_14 s allSeen xs = positive check_b926d136596c_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b926d136596c_14 x) ∧
    (review check_b926d136596c_14 s allSeen xs = negative check_b926d136596c_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b926d136596c_14 xs = .no) :=
  ⟨positive_iff check_b926d136596c_14 s allSeen xs, negative_iff check_b926d136596c_14 s allSeen xs⟩
example : tests check_b926d136596c_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第十条（节选）　生态环境等部门应当深化人工智能、大数据、物联网等数字技术应用，依法合理有效利用生态环境信息，提升生态环境治理数字化、信息化、智能化水平。
义务履行逐份记录核对
-/
def check_494db03361b4_10 : Rule :=
  ⟨"生态环境等部门", .duty, "深化人工智能、大数据、物联网等数字技术应用，依法合理有效利用生态环境信息，提升生态环境治理数字化、信息化、智能化水平"⟩
theorem rule_494db03361b4_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_494db03361b4_10 s allSeen xs = positive check_494db03361b4_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_494db03361b4_10 x) ∧
    (review check_494db03361b4_10 s allSeen xs = negative check_494db03361b4_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_494db03361b4_10 xs = .no) :=
  ⟨positive_iff check_494db03361b4_10 s allSeen xs, negative_iff check_494db03361b4_10 s allSeen xs⟩
example : tests check_494db03361b4_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第三十七条（节选）　铁路、公路、港口、航道（水道）等经营管理单位应当与电力企业共同推进铁路线路安全保护区、公路建筑控制区、港口、航道（水道）保护区等和电力设施保护区重叠范围内的地下管沟或者管廊建设和应用，最大限度减少高空交叉跨越，保障交通、电力等基础设施安全。
义务履行逐份记录核对
-/
def check_f19cabe5c762_37 : Rule :=
  ⟨"铁路、公路、港口、航道（水道）等经营管理单位", .duty, "与电力企业共同推进铁路线路安全保护区、公路建筑控制区、港口、航道（水道）保护区等和电力设施保护区重叠范围内的地下管沟或者管廊建设和应用，最大限度减少高空交叉跨越，保障交通、电力等基础设施安全"⟩
theorem rule_f19cabe5c762_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_f19cabe5c762_37 s allSeen xs = positive check_f19cabe5c762_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f19cabe5c762_37 x) ∧
    (review check_f19cabe5c762_37 s allSeen xs = negative check_f19cabe5c762_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f19cabe5c762_37 xs = .no) :=
  ⟨positive_iff check_f19cabe5c762_37 s allSeen xs, negative_iff check_f19cabe5c762_37 s allSeen xs⟩
example : tests check_f19cabe5c762_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第十三条（节选）　人民政府应当将研究处理情况向常务委员会提出报告。
义务履行逐份记录核对
-/
def check_c4ffbea6240c_13 : Rule :=
  ⟨"人民政府", .duty, "将研究处理情况向常务委员会提出报告"⟩
theorem rule_c4ffbea6240c_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_c4ffbea6240c_13 s allSeen xs = positive check_c4ffbea6240c_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c4ffbea6240c_13 x) ∧
    (review check_c4ffbea6240c_13 s allSeen xs = negative check_c4ffbea6240c_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c4ffbea6240c_13 xs = .no) :=
  ⟨positive_iff check_c4ffbea6240c_13 s allSeen xs, negative_iff check_c4ffbea6240c_13 s allSeen xs⟩
example : tests check_c4ffbea6240c_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第三十条（节选）　人民法院可以依法书面通知其开户银行或者其他金融机构从其存款中扣划相当于应缴社会保险费和滞纳金的数额，或者拍卖、变卖其价值相当于应缴费额的商品、货物或者其他财产，以拍卖、变卖所得抵缴社会保险费和滞纳金。
可选行为逐份记录核对
-/
def check_5503d16dbad6_30 : Rule :=
  ⟨"人民法院", .permission, "依法书面通知其开户银行或者其他金融机构从其存款中扣划相当于应缴社会保险费和滞纳金的数额，或者拍卖、变卖其价值相当于应缴费额的商品、货物或者其他财产，以拍卖、变卖所得抵缴社会保险费和滞纳金"⟩
theorem rule_5503d16dbad6_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_5503d16dbad6_30 s allSeen xs = positive check_5503d16dbad6_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5503d16dbad6_30 x) ∧
    (review check_5503d16dbad6_30 s allSeen xs = negative check_5503d16dbad6_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5503d16dbad6_30 xs = .no) :=
  ⟨positive_iff check_5503d16dbad6_30 s allSeen xs, negative_iff check_5503d16dbad6_30 s allSeen xs⟩
example : tests check_5503d16dbad6_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第三十五条（节选）　党校（行政学院）、干部学院等干部教育培训机构应当依托红色资源设置教学课程，开展现场教学。
义务履行逐份记录核对
-/
def check_0b778cd6cc46_35 : Rule :=
  ⟨"党校（行政学院）、干部学院等干部教育培训机构", .duty, "依托红色资源设置教学课程，开展现场教学"⟩
theorem rule_0b778cd6cc46_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b778cd6cc46_35 s allSeen xs = positive check_0b778cd6cc46_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b778cd6cc46_35 x) ∧
    (review check_0b778cd6cc46_35 s allSeen xs = negative check_0b778cd6cc46_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b778cd6cc46_35 xs = .no) :=
  ⟨positive_iff check_0b778cd6cc46_35 s allSeen xs, negative_iff check_0b778cd6cc46_35 s allSeen xs⟩
example : tests check_0b778cd6cc46_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第三十一条（节选）　国家机关、企业事业单位和其他组织，应当以业务活动或者生产经营中形成的原始记录和凭证为依据，记录统计台账、编制统计调查表，并按照统计调查制度的规定报送统计资料。
义务履行逐份记录核对
-/
def check_b2af5621c42d_31 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", .duty, "以业务活动或者生产经营中形成的原始记录和凭证为依据，记录统计台账、编制统计调查表，并按照统计调查制度的规定报送统计资料"⟩
theorem rule_b2af5621c42d_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_b2af5621c42d_31 s allSeen xs = positive check_b2af5621c42d_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b2af5621c42d_31 x) ∧
    (review check_b2af5621c42d_31 s allSeen xs = negative check_b2af5621c42d_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b2af5621c42d_31 xs = .no) :=
  ⟨positive_iff check_b2af5621c42d_31 s allSeen xs, negative_iff check_b2af5621c42d_31 s allSeen xs⟩
example : tests check_b2af5621c42d_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第三十三条（节选）　基层群众性自治组织应当指定专人负责统计工作。
义务履行逐份记录核对
-/
def check_b2af5621c42d_33 : Rule :=
  ⟨"基层群众性自治组织", .duty, "指定专人负责统计工作"⟩
theorem rule_b2af5621c42d_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_b2af5621c42d_33 s allSeen xs = positive check_b2af5621c42d_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b2af5621c42d_33 x) ∧
    (review check_b2af5621c42d_33 s allSeen xs = negative check_b2af5621c42d_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b2af5621c42d_33 xs = .no) :=
  ⟨positive_iff check_b2af5621c42d_33 s allSeen xs, negative_iff check_b2af5621c42d_33 s allSeen xs⟩
example : tests check_b2af5621c42d_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第四十二条（节选）　乡镇人民政府、街道办事处以及村民委员会、居民委员会应当为老年人交流和心理服务提供场所，组织做好老年人心理关爱工作。
义务履行逐份记录核对
-/
def check_a0eebf2a4b94_42 : Rule :=
  ⟨"乡镇人民政府、街道办事处以及村民委员会、居民委员会", .duty, "为老年人交流和心理服务提供场所，组织做好老年人心理关爱工作"⟩
theorem rule_a0eebf2a4b94_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_a0eebf2a4b94_42 s allSeen xs = positive check_a0eebf2a4b94_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a0eebf2a4b94_42 x) ∧
    (review check_a0eebf2a4b94_42 s allSeen xs = negative check_a0eebf2a4b94_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a0eebf2a4b94_42 xs = .no) :=
  ⟨positive_iff check_a0eebf2a4b94_42 s allSeen xs, negative_iff check_a0eebf2a4b94_42 s allSeen xs⟩
example : tests check_a0eebf2a4b94_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第二十三条（节选）　行业协会可以通过收取会费、接受捐赠或者资助、提供服务等途径，筹措活动经费。
可选行为逐份记录核对
-/
def check_13a0435d95ff_23 : Rule :=
  ⟨"行业协会", .permission, "通过收取会费、接受捐赠或者资助、提供服务等途径，筹措活动经费"⟩
theorem rule_13a0435d95ff_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_13a0435d95ff_23 s allSeen xs = positive check_13a0435d95ff_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_13a0435d95ff_23 x) ∧
    (review check_13a0435d95ff_23 s allSeen xs = negative check_13a0435d95ff_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_13a0435d95ff_23 xs = .no) :=
  ⟨positive_iff check_13a0435d95ff_23 s allSeen xs, negative_iff check_13a0435d95ff_23 s allSeen xs⟩
example : tests check_13a0435d95ff_23 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第九条（节选）　工商业联合会等人民团体和企业联合会、企业家协会、行业协会、商会等企业代表组织，应当组织、指导、支持和帮助用人单位开展集体协商。
义务履行逐份记录核对
-/
def check_7456336c1af2_9 : Rule :=
  ⟨"工商业联合会等人民团体和企业联合会、企业家协会、行业协会、商会等企业代表组织", .duty, "组织、指导、支持和帮助用人单位开展集体协商"⟩
theorem rule_7456336c1af2_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_7456336c1af2_9 s allSeen xs = positive check_7456336c1af2_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7456336c1af2_9 x) ∧
    (review check_7456336c1af2_9 s allSeen xs = negative check_7456336c1af2_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7456336c1af2_9 xs = .no) :=
  ⟨positive_iff check_7456336c1af2_9 s allSeen xs, negative_iff check_7456336c1af2_9 s allSeen xs⟩
example : tests check_7456336c1af2_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第十八条（节选）　文化主管部门应当建立由具有较高学术水平和良好职业道德的专家组成的非物质文化遗产专家库。
义务履行逐份记录核对
-/
def check_3790a84de09f_18 : Rule :=
  ⟨"文化主管部门", .duty, "建立由具有较高学术水平和良好职业道德的专家组成的非物质文化遗产专家库"⟩
theorem rule_3790a84de09f_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_3790a84de09f_18 s allSeen xs = positive check_3790a84de09f_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3790a84de09f_18 x) ∧
    (review check_3790a84de09f_18 s allSeen xs = negative check_3790a84de09f_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3790a84de09f_18 xs = .no) :=
  ⟨positive_iff check_3790a84de09f_18 s allSeen xs, negative_iff check_3790a84de09f_18 s allSeen xs⟩
example : tests check_3790a84de09f_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第六条（节选）　示范区所在地县级以上地方人民政府应当引导社会培育创新精神，倡导创新文化，营造崇尚创新、勇于突破、激励成功、宽容失败的创新氛围。
义务履行逐份记录核对
-/
def check_b469cd6bb122_6 : Rule :=
  ⟨"示范区所在地县级以上地方人民政府", .duty, "引导社会培育创新精神，倡导创新文化，营造崇尚创新、勇于突破、激励成功、宽容失败的创新氛围"⟩
theorem rule_b469cd6bb122_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_b469cd6bb122_6 s allSeen xs = positive check_b469cd6bb122_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b469cd6bb122_6 x) ∧
    (review check_b469cd6bb122_6 s allSeen xs = negative check_b469cd6bb122_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b469cd6bb122_6 xs = .no) :=
  ⟨positive_iff check_b469cd6bb122_6 s allSeen xs, negative_iff check_b469cd6bb122_6 s allSeen xs⟩
example : tests check_b469cd6bb122_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十三条（节选）　示范区所在地县级以上地方人民政府以及国家高新区管理机构可以设立或者联合设立创业投资引导资金或者基金，通过参股、提供融资担保、跟进投资或者其他方式，支持境内外创业投资机构在示范区开展创业投资业务。
可选行为逐份记录核对
-/
def check_b469cd6bb122_43 : Rule :=
  ⟨"示范区所在地县级以上地方人民政府以及国家高新区管理机构", .permission, "设立或者联合设立创业投资引导资金或者基金，通过参股、提供融资担保、跟进投资或者其他方式，支持境内外创业投资机构在示范区开展创业投资业务"⟩
theorem rule_b469cd6bb122_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_b469cd6bb122_43 s allSeen xs = positive check_b469cd6bb122_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b469cd6bb122_43 x) ∧
    (review check_b469cd6bb122_43 s allSeen xs = negative check_b469cd6bb122_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b469cd6bb122_43 xs = .no) :=
  ⟨positive_iff check_b469cd6bb122_43 s allSeen xs, negative_iff check_b469cd6bb122_43 s allSeen xs⟩
example : tests check_b469cd6bb122_43 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
