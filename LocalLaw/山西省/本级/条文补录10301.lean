import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十二条（节选）　主席、乡长、镇长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
选项和选项分句分别核对
-/
def check_adb3eff7335a_22 : Rule :=
  ⟨⟨"主席、乡长、镇长的候选人数", .option, "多一人，进行差额选举"⟩, ⟨"如果提名的候选人只有一人，也", .option, "等额选举"⟩⟩
theorem rule_adb3eff7335a_22 (a b : Evidence) :
    verified check_adb3eff7335a_22.first a (review check_adb3eff7335a_22 a b).1 ∧
    verified check_adb3eff7335a_22.second b (review check_adb3eff7335a_22 a b).2 :=
  verified_pair check_adb3eff7335a_22 a b
example : tests check_adb3eff7335a_22 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十六条（节选）　用人单位不得以民族、宗教信仰为由拒绝聘用人才或者提高聘用标准;除国家规定不适合妇女工作的岗位外，不得以性别为由拒绝聘用妇女或者提高对妇女的聘用标准。
禁令和禁令分句分别核对
-/
def check_e0cc60f4ad96_26 : Rule :=
  ⟨⟨"用人单位", .ban, "以民族、宗教信仰为由拒绝聘用人才或者提高聘用标准;除国家规定不适合妇女工作的岗位外"⟩, ⟨"", .ban, "以性别为由拒绝聘用妇女或者提高对妇女的聘用标准"⟩⟩
theorem rule_e0cc60f4ad96_26 (a b : Evidence) :
    verified check_e0cc60f4ad96_26.first a (review check_e0cc60f4ad96_26 a b).1 ∧
    verified check_e0cc60f4ad96_26.second b (review check_e0cc60f4ad96_26 a b).2 :=
  verified_pair check_e0cc60f4ad96_26 a b
example : tests check_e0cc60f4ad96_26 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第八条（节选）　省人民代表大会会议期间，大会秘书处应当为代表提出建议、批评和意见提供服务，各代表团应当配备工作人员为代表提出建议、批评和意见做好服务工作。
义务和义务分句分别核对
-/
def check_3cdd77cc9c63_8 : Rule :=
  ⟨⟨"省人民代表大会会议期间，大会秘书处", .duty, "为代表提出建议、批评和意见提供服务"⟩, ⟨"各代表团", .duty, "配备工作人员为代表提出建议、批评和意见做好服务工作"⟩⟩
theorem rule_3cdd77cc9c63_8 (a b : Evidence) :
    verified check_3cdd77cc9c63_8.first a (review check_3cdd77cc9c63_8 a b).1 ∧
    verified check_3cdd77cc9c63_8.second b (review check_3cdd77cc9c63_8 a b).2 :=
  verified_pair check_3cdd77cc9c63_8 a b
example : tests check_3cdd77cc9c63_8 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第十六条（节选）　设区的市、县（市、区）人民代表大会及其常务委员会讨论、决定重大事项，可以参照本规定执行，也可以结合本地实际作出规定。
选项和选项分句分别核对
-/
def check_d67a9f2765f5_16 : Rule :=
  ⟨⟨"设区的市、县（市、区）人民代表大会及其常务委员会讨论、决定重大事项，", .option, "参照本规定执行"⟩, ⟨"也", .option, "结合本地实际作出规定"⟩⟩
theorem rule_d67a9f2765f5_16 (a b : Evidence) :
    verified check_d67a9f2765f5_16.first a (review check_d67a9f2765f5_16 a b).1 ∧
    verified check_d67a9f2765f5_16.second b (review check_d67a9f2765f5_16 a b).2 :=
  verified_pair check_d67a9f2765f5_16 a b
example : tests check_d67a9f2765f5_16 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五十五条（节选）　县级以上人民政府应当对本级人民政府有关部门和下级人民政府优化营商环境工作情况进行监督检查，有关部门应当对所属机构及其工作人员优化营商环境工作情况进行监督检查，及时发现存在的问题并予以处理。
义务和义务分句分别核对
-/
def check_1d01b2bea735_55 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "对本级人民政府有关部门和下级人民政府优化营商环境工作情况进行监督检查"⟩, ⟨"有关部门", .duty, "对所属机构及其工作人员优化营商环境工作情况进行监督检查，及时发现存在的问题并予以处理"⟩⟩
theorem rule_1d01b2bea735_55 (a b : Evidence) :
    verified check_1d01b2bea735_55.first a (review check_1d01b2bea735_55 a b).1 ∧
    verified check_1d01b2bea735_55.second b (review check_1d01b2bea735_55 a b).2 :=
  verified_pair check_1d01b2bea735_55 a b
example : tests check_1d01b2bea735_55 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十八条（节选）　传统建筑的维护修缮应当由具有相应资质的单位或者传统工匠施工，可以采取灵活、多片的保护方式，鼓励采用传统工艺、传统技术、传统材料，保持原有的平面布局、空间特征和建筑特色。
义务和选项分句分别核对
-/
def check_21c924dc56f4_18 : Rule :=
  ⟨⟨"传统建筑的维护修缮", .duty, "由具有相应资质的单位或者传统工匠施工"⟩, ⟨"", .option, "采取灵活、多片的保护方式，鼓励采用传统工艺、传统技术、传统材料，保持原有的平面布局、空间特征和建筑特色"⟩⟩
theorem rule_21c924dc56f4_18 (a b : Evidence) :
    verified check_21c924dc56f4_18.first a (review check_21c924dc56f4_18 a b).1 ∧
    verified check_21c924dc56f4_18.second b (review check_21c924dc56f4_18 a b).2 :=
  verified_pair check_21c924dc56f4_18 a b
example : tests check_21c924dc56f4_18 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第三十三条（节选）　劳务派遣单位应当与被派遣劳动者订立劳动合同，并履行劳动合同法律、法规规定用人单位应当履行的和劳动合同约定的义务。
义务和义务分句分别核对
-/
def check_7eb5d47f2ead_33 : Rule :=
  ⟨⟨"劳务派遣单位", .duty, "与被派遣劳动者订立劳动合同"⟩, ⟨"并履行劳动合同法律、法规规定用人单位", .duty, "履行的和劳动合同约定的义务"⟩⟩
theorem rule_7eb5d47f2ead_33 (a b : Evidence) :
    verified check_7eb5d47f2ead_33.first a (review check_7eb5d47f2ead_33 a b).1 ∧
    verified check_7eb5d47f2ead_33.second b (review check_7eb5d47f2ead_33 a b).2 :=
  verified_pair check_7eb5d47f2ead_33 a b
example : tests check_7eb5d47f2ead_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第三条（节选）　经营者在生产经营活动中，应当坚持自愿、平等、公平、诚信原则，遵守法律法规和商业道德，加强内部控制与合规管理，不得实施或者帮助他人实施《中华人民共和国反不正当竞争法》规定的不正当竞争行为。
义务和禁令分句分别核对
-/
def check_a8b22c7b0bf9_3 : Rule :=
  ⟨⟨"经营者在生产经营活动中，", .duty, "坚持自愿、平等、公平、诚信原则，遵守法律法规和商业道德，加强内部控制与合规管理"⟩, ⟨"", .ban, "实施或者帮助他人实施《中华人民共和国反不正当竞争法》规定的不正当竞争行为"⟩⟩
theorem rule_a8b22c7b0bf9_3 (a b : Evidence) :
    verified check_a8b22c7b0bf9_3.first a (review check_a8b22c7b0bf9_3 a b).1 ∧
    verified check_a8b22c7b0bf9_3.second b (review check_a8b22c7b0bf9_3 a b).2 :=
  verified_pair check_a8b22c7b0bf9_3 a b
example : tests check_a8b22c7b0bf9_3 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十一条（节选）　外商投资企业无故拖欠、克扣职工工资的，工会有权要求其纠正，必要时可以提请劳动行政部门处理。
权利和选项分句分别核对
-/
def check_0fb94d727ff2_21 : Rule :=
  ⟨⟨"外商投资企业无故拖欠、克扣职工工资的，工会", .right, "要求其纠正"⟩, ⟨"必要时", .option, "提请劳动行政部门处理"⟩⟩
theorem rule_0fb94d727ff2_21 (a b : Evidence) :
    verified check_0fb94d727ff2_21.first a (review check_0fb94d727ff2_21 a b).1 ∧
    verified check_0fb94d727ff2_21.second b (review check_0fb94d727ff2_21 a b).2 :=
  verified_pair check_0fb94d727ff2_21 a b
example : tests check_0fb94d727ff2_21 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第八条（节选）　因履行职责需要，共享数据的使用部门应当提出明确的共享需求和数据使用用途，共享数据的提供部门应当通过政务数据共享交换平台及时响应并无偿提供共享服务。
义务和义务分句分别核对
-/
def check_353f3def5c6e_8 : Rule :=
  ⟨⟨"因履行职责需要，共享数据的使用部门", .duty, "提出明确的共享需求和数据使用用途"⟩, ⟨"共享数据的提供部门", .duty, "通过政务数据共享交换平台及时响应并无偿提供共享服务"⟩⟩
theorem rule_353f3def5c6e_8 (a b : Evidence) :
    verified check_353f3def5c6e_8.first a (review check_353f3def5c6e_8 a b).1 ∧
    verified check_353f3def5c6e_8.second b (review check_353f3def5c6e_8 a b).2 :=
  verified_pair check_353f3def5c6e_8 a b
example : tests check_353f3def5c6e_8 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十三条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问，有关国家机关应当派负责人或者负责人员到会听取意见、回答询问。
选项和义务分句分别核对
-/
def check_7c3410b654ad_13 : Rule :=
  ⟨⟨"代表在审议议案和报告时，", .option, "向本级有关国家机关提出询问"⟩, ⟨"有关国家机关", .duty, "派负责人或者负责人员到会听取意见、回答询问"⟩⟩
theorem rule_7c3410b654ad_13 (a b : Evidence) :
    verified check_7c3410b654ad_13.first a (review check_7c3410b654ad_13 a b).1 ∧
    verified check_7c3410b654ad_13.second b (review check_7c3410b654ad_13 a b).2 :=
  verified_pair check_7c3410b654ad_13 a b
example : tests check_7c3410b654ad_13 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十七条（节选）　禁止在天然林保护区所在乡、镇及其毗邻乡、镇行政区域内建立木材交易市场，禁止设立木材收购单位。
禁令和禁令分句分别核对
-/
def check_06e6f8ea9e51_27 : Rule :=
  ⟨⟨"", .ban, "在天然林保护区所在乡、镇及其毗邻乡、镇行政区域内建立木材交易市场"⟩, ⟨"", .ban, "设立木材收购单位"⟩⟩
theorem rule_06e6f8ea9e51_27 (a b : Evidence) :
    verified check_06e6f8ea9e51_27.first a (review check_06e6f8ea9e51_27 a b).1 ∧
    verified check_06e6f8ea9e51_27.second b (review check_06e6f8ea9e51_27 a b).2 :=
  verified_pair check_06e6f8ea9e51_27 a b
example : tests check_06e6f8ea9e51_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第九条（节选）　招标代理机构不得接受同一招标项目的投标代理和投标咨询业务;未经招标人同意，不得转让招标代理业务。
禁令和禁令分句分别核对
-/
def check_18b91f7b3923_9 : Rule :=
  ⟨⟨"招标代理机构", .ban, "接受同一招标项目的投标代理和投标咨询业务;未经招标人同意"⟩, ⟨"", .ban, "转让招标代理业务"⟩⟩
theorem rule_18b91f7b3923_9 (a b : Evidence) :
    verified check_18b91f7b3923_9.first a (review check_18b91f7b3923_9 a b).1 ∧
    verified check_18b91f7b3923_9.second b (review check_18b91f7b3923_9 a b).2 :=
  verified_pair check_18b91f7b3923_9 a b
example : tests check_18b91f7b3923_9 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第三十条（节选）　具有公开募捐资格的慈善组织通过互联网公开募捐的，应当在国务院民政部门统一或者指定的信息平台上发布公开募捐信息，并可以同时在以本慈善组织名义开通的网站、微博、微信等网络平台发布公开募捐信息。
义务和选项分句分别核对
-/
def check_62dfd32adbe0_30 : Rule :=
  ⟨⟨"具有公开募捐资格的慈善组织通过互联网公开募捐的，", .duty, "在国务院民政部门统一或者指定的信息平台上发布公开募捐信息"⟩, ⟨"并", .option, "同时在以本慈善组织名义开通的网站、微博、微信等网络平台发布公开募捐信息"⟩⟩
theorem rule_62dfd32adbe0_30 (a b : Evidence) :
    verified check_62dfd32adbe0_30.first a (review check_62dfd32adbe0_30 a b).1 ∧
    verified check_62dfd32adbe0_30.second b (review check_62dfd32adbe0_30 a b).2 :=
  verified_pair check_62dfd32adbe0_30 a b
example : tests check_62dfd32adbe0_30 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第二十五条（节选）　黄河干流取水，以及跨省重要支流指定河段限额以上取水，应当依法向黄河流域管理机构申请领取取水许可证；其他直接从河流、湖泊或者地下取水的，应当依法向县级以上人民政府行政审批主管部门或者水行政主管部门申请领取取水许可证，或者向有关流域管理机构申请领取取水许可证。
义务和义务分句分别核对
-/
def check_1afa8a0a96d5_25 : Rule :=
  ⟨⟨"黄河干流取水，以及跨省重要支流指定河段限额以上取水，", .duty, "依法向黄河流域管理机构申请领取取水许可证"⟩, ⟨"其他直接从河流、湖泊或者地下取水的，", .duty, "依法向县级以上人民政府行政审批主管部门或者水行政主管部门申请领取取水许可证，或者向有关流域管理机构申请领取取水许可证"⟩⟩
theorem rule_1afa8a0a96d5_25 (a b : Evidence) :
    verified check_1afa8a0a96d5_25.first a (review check_1afa8a0a96d5_25 a b).1 ∧
    verified check_1afa8a0a96d5_25.second b (review check_1afa8a0a96d5_25 a b).2 :=
  verified_pair check_1afa8a0a96d5_25 a b
example : tests check_1afa8a0a96d5_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十三条（节选）　经营者提供商品或者服务，不得掺杂、掺假、以假充真、以次充好，不得以虚假的折扣、清仓价、最低价等价格欺诈方式，侵害消费者合法权益。
禁令和禁令分句分别核对
-/
def check_1e40c6ff9d63_13 : Rule :=
  ⟨⟨"经营者提供商品或者服务，", .ban, "掺杂、掺假、以假充真、以次充好"⟩, ⟨"", .ban, "以虚假的折扣、清仓价、最低价等价格欺诈方式，侵害消费者合法权益"⟩⟩
theorem rule_1e40c6ff9d63_13 (a b : Evidence) :
    verified check_1e40c6ff9d63_13.first a (review check_1e40c6ff9d63_13 a b).1 ∧
    verified check_1e40c6ff9d63_13.second b (review check_1e40c6ff9d63_13 a b).2 :=
  verified_pair check_1e40c6ff9d63_13 a b
example : tests check_1e40c6ff9d63_13 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第九条（节选）　提供邮政普遍服务的邮政设施用房，建设单位应当按照不高于房屋建筑成本价出售给邮政企业，邮政企业不得挪作他用。
义务和禁令分句分别核对
-/
def check_0a109722ec7b_9 : Rule :=
  ⟨⟨"提供邮政普遍服务的邮政设施用房，建设单位", .duty, "按照不高于房屋建筑成本价出售给邮政企业"⟩, ⟨"邮政企业", .ban, "挪作他用"⟩⟩
theorem rule_0a109722ec7b_9 (a b : Evidence) :
    verified check_0a109722ec7b_9.first a (review check_0a109722ec7b_9 a b).1 ∧
    verified check_0a109722ec7b_9.second b (review check_0a109722ec7b_9 a b).2 :=
  verified_pair check_0a109722ec7b_9 a b
example : tests check_0a109722ec7b_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
