import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十三条（节选）　开展集体协商，职工方与企业发生争议的，职工方可以向企业所在地地方总工会提出协调请求，企业所在地地方总工会应当及时介入，指导、帮助职工方与企业依法开展协商，协调双方达成一致意见。
选项和义务分句分别核对
-/
def check_bc12a371715c_33 : Rule :=
  ⟨⟨"开展集体协商，职工方与企业发生争议的，职工方", .option, "向企业所在地地方总工会提出协调请求"⟩, ⟨"企业所在地地方总工会", .duty, "及时介入，指导、帮助职工方与企业依法开展协商，协调双方达成一致意见"⟩⟩
theorem rule_bc12a371715c_33 (a b : Evidence) :
    verified check_bc12a371715c_33.first a (review check_bc12a371715c_33 a b).1 ∧
    verified check_bc12a371715c_33.second b (review check_bc12a371715c_33 a b).2 :=
  verified_pair check_bc12a371715c_33 a b
example : tests check_bc12a371715c_33 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第九条（节选）　农业机械跨区作业，各级人民政府及有关部门应当予以支持，任何单位和个人不得阻碍、刁难。
义务和禁令分句分别核对
-/
def check_4180d4cc159d_9 : Rule :=
  ⟨⟨"农业机械跨区作业，各级人民政府及有关部门", .duty, "予以支持"⟩, ⟨"任何单位和个人", .ban, "阻碍、刁难"⟩⟩
theorem rule_4180d4cc159d_9 (a b : Evidence) :
    verified check_4180d4cc159d_9.first a (review check_4180d4cc159d_9 a b).1 ∧
    verified check_4180d4cc159d_9.second b (review check_4180d4cc159d_9 a b).2 :=
  verified_pair check_4180d4cc159d_9 a b
example : tests check_4180d4cc159d_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第五十条（节选）　司法鉴定机构应当对鉴定档案实行集中统一管理，任何组织和个人不得据为己有或者拒绝归档。
义务和禁令分句分别核对
-/
def check_30a0141263f9_50 : Rule :=
  ⟨⟨"司法鉴定机构", .duty, "对鉴定档案实行集中统一管理"⟩, ⟨"任何组织和个人", .ban, "据为己有或者拒绝归档"⟩⟩
theorem rule_30a0141263f9_50 (a b : Evidence) :
    verified check_30a0141263f9_50.first a (review check_30a0141263f9_50 a b).1 ∧
    verified check_30a0141263f9_50.second b (review check_30a0141263f9_50 a b).2 :=
  verified_pair check_30a0141263f9_50 a b
example : tests check_30a0141263f9_50 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十七条（节选）　县级以上人民代表大会有关的专门委员会、常务委员会工作机构在审查中发现规范性文件可能存在本条例第十四条、第十五条、第十六条规定情形的，可以与制定机关沟通，或者采取书面形式对制定机关进行询问，制定机关应当在一个月内作出说明。
选项和义务分句分别核对
-/
def check_b392c501fc4c_27 : Rule :=
  ⟨⟨"县级以上人民代表大会有关的专门委员会、常务委员会工作机构在审查中发现规范性文件可能存在本条例第十四条、第十五条、第十六条规定情形的，", .option, "与制定机关沟通，或者采取书面形式对制定机关进行询问"⟩, ⟨"制定机关", .duty, "在一个月内作出说明"⟩⟩
theorem rule_b392c501fc4c_27 (a b : Evidence) :
    verified check_b392c501fc4c_27.first a (review check_b392c501fc4c_27 a b).1 ∧
    verified check_b392c501fc4c_27.second b (review check_b392c501fc4c_27 a b).2 :=
  verified_pair check_b392c501fc4c_27 a b
example : tests check_b392c501fc4c_27 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十条（节选）　选举委员会组成人员被提名为代表候选人的，本人应当向不设区的市、市辖区、县、自治县人民代表大会常务委员会辞去选举委员会的职务，接受辞职的人民代表大会常务委员会应当及时予以公告。
义务和义务分句分别核对
-/
def check_de57a38d7235_10 : Rule :=
  ⟨⟨"选举委员会组成人员被提名为代表候选人的，本人", .duty, "向不设区的市、市辖区、县、自治县人民代表大会常务委员会辞去选举委员会的职务"⟩, ⟨"接受辞职的人民代表大会常务委员会", .duty, "及时予以公告"⟩⟩
theorem rule_de57a38d7235_10 (a b : Evidence) :
    verified check_de57a38d7235_10.first a (review check_de57a38d7235_10 a b).1 ∧
    verified check_de57a38d7235_10.second b (review check_de57a38d7235_10 a b).2 :=
  verified_pair check_de57a38d7235_10 a b
example : tests check_de57a38d7235_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第十二条（节选）　补偿安置协议应当公证，并对被征收人房屋做勘查记录，房屋征收部门应当依法向公证机关办理证据保全。
义务和义务分句分别核对
-/
def check_f3b68abb5c63_12 : Rule :=
  ⟨⟨"补偿安置协议", .duty, "公证，并对被征收人房屋做勘查记录"⟩, ⟨"房屋征收部门", .duty, "依法向公证机关办理证据保全"⟩⟩
theorem rule_f3b68abb5c63_12 (a b : Evidence) :
    verified check_f3b68abb5c63_12.first a (review check_f3b68abb5c63_12 a b).1 ∧
    verified check_f3b68abb5c63_12.second b (review check_f3b68abb5c63_12 a b).2 :=
  verified_pair check_f3b68abb5c63_12 a b
example : tests check_f3b68abb5c63_12 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第十一条（节选）　人民调解委员会根据需要，并经协商一致，可以在国家机关、企业事业单位、社会团体或者其他组织设立人民调解工作室；也可以在特定区域和特定行业、专业领域或者为群众认可、有专业特长的人民调解员设立人民调解工作室，开展调解工作。
选项和选项分句分别核对
-/
def check_7bba3c8420ee_11 : Rule :=
  ⟨⟨"人民调解委员会根据需要，并经协商一致，", .option, "在国家机关、企业事业单位、社会团体或者其他组织设立人民调解工作室"⟩, ⟨"也", .option, "在特定区域和特定行业、专业领域或者为群众认可、有专业特长的人民调解员设立人民调解工作室，开展调解工作"⟩⟩
theorem rule_7bba3c8420ee_11 (a b : Evidence) :
    verified check_7bba3c8420ee_11.first a (review check_7bba3c8420ee_11 a b).1 ∧
    verified check_7bba3c8420ee_11.second b (review check_7bba3c8420ee_11 a b).2 :=
  verified_pair check_7bba3c8420ee_11 a b
example : tests check_7bba3c8420ee_11 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第三十八条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_50cc24033005_38 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_50cc24033005_38 (a b : Evidence) :
    verified check_50cc24033005_38.first a (review check_50cc24033005_38 a b).1 ∧
    verified check_50cc24033005_38.second b (review check_50cc24033005_38 a b).2 :=
  verified_pair check_50cc24033005_38 a b
example : tests check_50cc24033005_38 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第十条（节选）　居民委员会专职成员的待遇可以由不设区的市（县）、市辖区人民政府参照本地区职工的平均水平确定并拨付；居民委员会主任、副主任待遇可以略高于其他成员。
选项和选项分句分别核对
-/
def check_abc328e3d9af_10 : Rule :=
  ⟨⟨"居民委员会专职成员的待遇", .option, "由不设区的市（县）、市辖区人民政府参照本地区职工的平均水平确定并拨付"⟩, ⟨"居民委员会主任、副主任待遇", .option, "略高于其他成员"⟩⟩
theorem rule_abc328e3d9af_10 (a b : Evidence) :
    verified check_abc328e3d9af_10.first a (review check_abc328e3d9af_10 a b).1 ∧
    verified check_abc328e3d9af_10.second b (review check_abc328e3d9af_10 a b).2 :=
  verified_pair check_abc328e3d9af_10 a b
example : tests check_abc328e3d9af_10 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十五条（节选）　禁止包办、买卖婚姻和其他干涉婚姻自由的行为，禁止借婚姻索取财物。
禁令和禁令分句分别核对
-/
def check_085a7ebd5578_45 : Rule :=
  ⟨⟨"", .ban, "包办、买卖婚姻和其他干涉婚姻自由的行为"⟩, ⟨"", .ban, "借婚姻索取财物"⟩⟩
theorem rule_085a7ebd5578_45 (a b : Evidence) :
    verified check_085a7ebd5578_45.first a (review check_085a7ebd5578_45 a b).1 ∧
    verified check_085a7ebd5578_45.second b (review check_085a7ebd5578_45 a b).2 :=
  verified_pair check_085a7ebd5578_45 a b
example : tests check_085a7ebd5578_45 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十六条（节选）　工会有权对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查，企业、事业单位、社会组织应当予以协助。
权利和义务分句分别核对
-/
def check_9aa041a76dfb_26 : Rule :=
  ⟨⟨"工会", .right, "对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查"⟩, ⟨"企业、事业单位、社会组织", .duty, "予以协助"⟩⟩
theorem rule_9aa041a76dfb_26 (a b : Evidence) :
    verified check_9aa041a76dfb_26.first a (review check_9aa041a76dfb_26 a b).1 ∧
    verified check_9aa041a76dfb_26.second b (review check_9aa041a76dfb_26 a b).2 :=
  verified_pair check_9aa041a76dfb_26 a b
example : tests check_9aa041a76dfb_26 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十三条（节选）　县级以上工会的劳动法律监督员受委派可以进入所属范围的用人单位履行监督职责，用人单位应当予以协助。
选项和义务分句分别核对
-/
def check_b96782351f07_13 : Rule :=
  ⟨⟨"县级以上工会的劳动法律监督员受委派", .option, "进入所属范围的用人单位履行监督职责"⟩, ⟨"用人单位", .duty, "予以协助"⟩⟩
theorem rule_b96782351f07_13 (a b : Evidence) :
    verified check_b96782351f07_13.first a (review check_b96782351f07_13 a b).1 ∧
    verified check_b96782351f07_13.second b (review check_b96782351f07_13 a b).2 :=
  verified_pair check_b96782351f07_13 a b
example : tests check_b96782351f07_13 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十七条（节选）　建设工程应当坚持先勘察，后设计，再施工的原则，禁止边勘察、边设计、边施工。
义务和禁令分句分别核对
-/
def check_fd2496bc8ea2_17 : Rule :=
  ⟨⟨"建设工程", .duty, "坚持先勘察，后设计，再施工的原则"⟩, ⟨"", .ban, "边勘察、边设计、边施工"⟩⟩
theorem rule_fd2496bc8ea2_17 (a b : Evidence) :
    verified check_fd2496bc8ea2_17.first a (review check_fd2496bc8ea2_17 a b).1 ∧
    verified check_fd2496bc8ea2_17.second b (review check_fd2496bc8ea2_17 a b).2 :=
  verified_pair check_fd2496bc8ea2_17 a b
example : tests check_fd2496bc8ea2_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第五条（节选）　散居少数民族人口较多地方的人民代表大会中，应当有一定比例的少数民族代表;辖有民族乡的县级人民代表大会常务委员会组成人员中，应当有少数民族成员。
义务和义务分句分别核对
-/
def check_6476eff2df5f_5 : Rule :=
  ⟨⟨"散居少数民族人口较多地方的人民代表大会中，", .duty, "有一定比例的少数民族代表;辖有民族乡的县级人民代表大会常务委员会组成人员中"⟩, ⟨"", .duty, "有少数民族成员"⟩⟩
theorem rule_6476eff2df5f_5 (a b : Evidence) :
    verified check_6476eff2df5f_5.first a (review check_6476eff2df5f_5 a b).1 ∧
    verified check_6476eff2df5f_5.second b (review check_6476eff2df5f_5 a b).2 :=
  verified_pair check_6476eff2df5f_5 a b
example : tests check_6476eff2df5f_5 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第二十五条（节选）　村民委员会的选举可以一次性投票选举主任、副主任和委员；也可以先选主任，再选副主任，最后选委员。
选项和选项分句分别核对
-/
def check_d7af62f10d57_25 : Rule :=
  ⟨⟨"村民委员会的选举", .option, "一次性投票选举主任、副主任和委员"⟩, ⟨"也", .option, "先选主任，再选副主任，最后选委员"⟩⟩
theorem rule_d7af62f10d57_25 (a b : Evidence) :
    verified check_d7af62f10d57_25.first a (review check_d7af62f10d57_25 a b).1 ∧
    verified check_d7af62f10d57_25.second b (review check_d7af62f10d57_25 a b).2 :=
  verified_pair check_d7af62f10d57_25 a b
example : tests check_d7af62f10d57_25 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十三条（节选）　当事人仅持有不动产统一登记前的权属凭证复印件，有存档的，应当认定为有效凭证；无存档的，应当查证认定。
义务和义务分句分别核对
-/
def check_49b213a3db02_13 : Rule :=
  ⟨⟨"当事人仅持有不动产统一登记前的权属凭证复印件，有存档的，", .duty, "认定为有效凭证"⟩, ⟨"无存档的，", .duty, "查证认定"⟩⟩
theorem rule_49b213a3db02_13 (a b : Evidence) :
    verified check_49b213a3db02_13.first a (review check_49b213a3db02_13 a b).1 ∧
    verified check_49b213a3db02_13.second b (review check_49b213a3db02_13 a b).2 :=
  verified_pair check_49b213a3db02_13 a b
example : tests check_49b213a3db02_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十条（节选）　水利工程管理单位应当在水利工程管理范围和保护范围的边界埋设永久界桩，任何单位和个人不得移动和破坏所设界桩。
义务和禁令分句分别核对
-/
def check_986893156eb5_20 : Rule :=
  ⟨⟨"水利工程管理单位", .duty, "在水利工程管理范围和保护范围的边界埋设永久界桩"⟩, ⟨"任何单位和个人", .ban, "移动和破坏所设界桩"⟩⟩
theorem rule_986893156eb5_20 (a b : Evidence) :
    verified check_986893156eb5_20.first a (review check_986893156eb5_20 a b).1 ∧
    verified check_986893156eb5_20.second b (review check_986893156eb5_20 a b).2 :=
  verified_pair check_986893156eb5_20 a b
example : tests check_986893156eb5_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十条（节选）　跨省调运食盐的，应当持有国务院盐业主管机构签发的食盐准运证；省内调运食盐的，应当持有省盐业行政主管部门签发的食盐准运证。
义务和义务分句分别核对
-/
def check_c7a0b5ac66f3_30 : Rule :=
  ⟨⟨"跨省调运食盐的，", .duty, "持有国务院盐业主管机构签发的食盐准运证"⟩, ⟨"省内调运食盐的，", .duty, "持有省盐业行政主管部门签发的食盐准运证"⟩⟩
theorem rule_c7a0b5ac66f3_30 (a b : Evidence) :
    verified check_c7a0b5ac66f3_30.first a (review check_c7a0b5ac66f3_30 a b).1 ∧
    verified check_c7a0b5ac66f3_30.second b (review check_c7a0b5ac66f3_30 a b).2 :=
  verified_pair check_c7a0b5ac66f3_30 a b
example : tests check_c7a0b5ac66f3_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第四条（节选）　科普应当坚持科学精神，反对和抵制伪科学，禁止假借科普名义损害国家利益、社会公共利益以及公民、法人和其他组织的合法权益。
义务和禁令分句分别核对
-/
def check_f0bfc5e30677_4 : Rule :=
  ⟨⟨"科普", .duty, "坚持科学精神，反对和抵制伪科学"⟩, ⟨"", .ban, "假借科普名义损害国家利益、社会公共利益以及公民、法人和其他组织的合法权益"⟩⟩
theorem rule_f0bfc5e30677_4 (a b : Evidence) :
    verified check_f0bfc5e30677_4.first a (review check_f0bfc5e30677_4 a b).1 ∧
    verified check_f0bfc5e30677_4.second b (review check_f0bfc5e30677_4 a b).2 :=
  verified_pair check_f0bfc5e30677_4 a b
example : tests check_f0bfc5e30677_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
