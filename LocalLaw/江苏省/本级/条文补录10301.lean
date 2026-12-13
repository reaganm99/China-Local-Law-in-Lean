import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十七条（节选）　地方各级人民政府和有关部门应当依法为台湾同胞投资企业或者个体工商户的合格产品进入市场提供服务，不得限制其合格产品进入本地市场，符合条件的产品纳入政府采购目录。
义务和禁令分句分别核对
-/
def check_0ceedc21338d_17 : Rule :=
  ⟨⟨"地方各级人民政府和有关部门", .duty, "依法为台湾同胞投资企业或者个体工商户的合格产品进入市场提供服务"⟩, ⟨"", .ban, "限制其合格产品进入本地市场，符合条件的产品纳入政府采购目录"⟩⟩
theorem rule_0ceedc21338d_17 (a b : Evidence) :
    verified check_0ceedc21338d_17.first a (review check_0ceedc21338d_17 a b).1 ∧
    verified check_0ceedc21338d_17.second b (review check_0ceedc21338d_17 a b).2 :=
  verified_pair check_0ceedc21338d_17 a b
example : tests check_0ceedc21338d_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十五条（节选）　在村道建筑控制区外修建的建筑物、地面构筑物以及其他设施，不得遮挡公路标志，不得妨碍安全视距。
禁令和禁令分句分别核对
-/
def check_d1053381eeca_25 : Rule :=
  ⟨⟨"在村道建筑控制区外修建的建筑物、地面构筑物以及其他设施，", .ban, "遮挡公路标志"⟩, ⟨"", .ban, "妨碍安全视距"⟩⟩
theorem rule_d1053381eeca_25 (a b : Evidence) :
    verified check_d1053381eeca_25.first a (review check_d1053381eeca_25 a b).1 ∧
    verified check_d1053381eeca_25.second b (review check_d1053381eeca_25 a b).2 :=
  verified_pair check_d1053381eeca_25 a b
example : tests check_d1053381eeca_25 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第八条（节选）　捐赠人有权决定其捐赠财产的种类、数量、用途和方式；有权了解其捐赠财产的使用情况和捐赠工程项目的建设、使用情况，并提出意见。
权利和权利分句分别核对
-/
def check_920ea95cbe14_8 : Rule :=
  ⟨⟨"捐赠人", .right, "决定其捐赠财产的种类、数量、用途和方式"⟩, ⟨"", .right, "了解其捐赠财产的使用情况和捐赠工程项目的建设、使用情况，并提出意见"⟩⟩
theorem rule_920ea95cbe14_8 (a b : Evidence) :
    verified check_920ea95cbe14_8.first a (review check_920ea95cbe14_8 a b).1 ∧
    verified check_920ea95cbe14_8.second b (review check_920ea95cbe14_8 a b).2 :=
  verified_pair check_920ea95cbe14_8 a b
example : tests check_920ea95cbe14_8 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第五十五条（节选）　乡镇人民代表大会主席团可以参照本条例有关规定对乡镇人民政府制定的行政规范性文件开展审查工作；发现乡镇人民政府制定的行政规范性文件不合法或者明显不适当的，可以建议乡镇人民政府予以修改、废止或者提请本级人民代表大会依法予以撤销。
选项和选项分句分别核对
-/
def check_9e5d8d8cfb92_55 : Rule :=
  ⟨⟨"乡镇人民代表大会主席团", .option, "参照本条例有关规定对乡镇人民政府制定的行政规范性文件开展审查工作"⟩, ⟨"发现乡镇人民政府制定的行政规范性文件不合法或者明显不适当的，", .option, "建议乡镇人民政府予以修改、废止或者提请本级人民代表大会依法予以撤销"⟩⟩
theorem rule_9e5d8d8cfb92_55 (a b : Evidence) :
    verified check_9e5d8d8cfb92_55.first a (review check_9e5d8d8cfb92_55 a b).1 ∧
    verified check_9e5d8d8cfb92_55.second b (review check_9e5d8d8cfb92_55 a b).2 :=
  verified_pair check_9e5d8d8cfb92_55 a b
example : tests check_9e5d8d8cfb92_55 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第十五条（节选）　经批准的国土空间规划应当严格执行，任何组织和个人不得擅自修改。
义务和禁令分句分别核对
-/
def check_9ab3ca9b6267_15 : Rule :=
  ⟨⟨"经批准的国土空间规划", .duty, "严格执行"⟩, ⟨"任何组织和个人", .ban, "擅自修改"⟩⟩
theorem rule_9ab3ca9b6267_15 (a b : Evidence) :
    verified check_9ab3ca9b6267_15.first a (review check_9ab3ca9b6267_15 a b).1 ∧
    verified check_9ab3ca9b6267_15.second b (review check_9ab3ca9b6267_15 a b).2 :=
  verified_pair check_9ab3ca9b6267_15 a b
example : tests check_9ab3ca9b6267_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第十条（节选）　法律、行政法规禁止转让的房地产，不得转让。
禁令和禁令分句分别核对
-/
def check_6f9de4c4238f_10 : Rule :=
  ⟨⟨"法律、行政法规", .ban, "转让的房地产"⟩, ⟨"", .ban, "转让"⟩⟩
theorem rule_6f9de4c4238f_10 (a b : Evidence) :
    verified check_6f9de4c4238f_10.first a (review check_6f9de4c4238f_10 a b).1 ∧
    verified check_6f9de4c4238f_10.second b (review check_6f9de4c4238f_10 a b).2 :=
  verified_pair check_6f9de4c4238f_10 a b
example : tests check_6f9de4c4238f_10 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第十八条（节选）　本条例实施前已有的上述建筑物不得以改造、修缮的名义扩大规模，并应当按照太湖风景名胜区规划的要求，逐步迁出。
禁令和义务分句分别核对
-/
def check_7cb34833cf75_18 : Rule :=
  ⟨⟨"本条例实施前已有的上述建筑物", .ban, "以改造、修缮的名义扩大规模"⟩, ⟨"并", .duty, "按照太湖风景名胜区规划的要求，逐步迁出"⟩⟩
theorem rule_7cb34833cf75_18 (a b : Evidence) :
    verified check_7cb34833cf75_18.first a (review check_7cb34833cf75_18 a b).1 ∧
    verified check_7cb34833cf75_18.second b (review check_7cb34833cf75_18 a b).2 :=
  verified_pair check_7cb34833cf75_18 a b
example : tests check_7cb34833cf75_18 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第十一条（节选）　地方各级国家农业技术推广机构的人员编制应当根据所服务区域的农业特色、种养规模、服务范围和工作任务等合理确定并配齐，任何单位不得挤占，保证其公益性职责的履行。
义务和禁令分句分别核对
-/
def check_ca67efd60384_11 : Rule :=
  ⟨⟨"地方各级国家农业技术推广机构的人员编制", .duty, "根据所服务区域的农业特色、种养规模、服务范围和工作任务等合理确定并配齐"⟩, ⟨"任何单位", .ban, "挤占，保证其公益性职责的履行"⟩⟩
theorem rule_ca67efd60384_11 (a b : Evidence) :
    verified check_ca67efd60384_11.first a (review check_ca67efd60384_11 a b).1 ∧
    verified check_ca67efd60384_11.second b (review check_ca67efd60384_11 a b).2 :=
  verified_pair check_ca67efd60384_11 a b
example : tests check_ca67efd60384_11 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十四条（节选）　工会有权对侵犯职工合法权益的问题向有关单位和个人调查、取证，可以查阅、复制与侵权事实有关的资料和其他证据。
权利和选项分句分别核对
-/
def check_7c677d2a6b44_24 : Rule :=
  ⟨⟨"工会", .right, "对侵犯职工合法权益的问题向有关单位和个人调查、取证"⟩, ⟨"", .option, "查阅、复制与侵权事实有关的资料和其他证据"⟩⟩
theorem rule_7c677d2a6b44_24 (a b : Evidence) :
    verified check_7c677d2a6b44_24.first a (review check_7c677d2a6b44_24 a b).1 ∧
    verified check_7c677d2a6b44_24.second b (review check_7c677d2a6b44_24 a b).2 :=
  verified_pair check_7c677d2a6b44_24 a b
example : tests check_7c677d2a6b44_24 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十三条（节选）　归侨、侨眷要求就业的，地方各级人民政府有关部门应当在就业培训、择业指导和职业中介等方面提供优先服务，用人单位应当在同等条件下优先录用。
义务和义务分句分别核对
-/
def check_1b8f62231854_13 : Rule :=
  ⟨⟨"归侨、侨眷要求就业的，地方各级人民政府有关部门", .duty, "在就业培训、择业指导和职业中介等方面提供优先服务"⟩, ⟨"用人单位", .duty, "在同等条件下优先录用"⟩⟩
theorem rule_1b8f62231854_13 (a b : Evidence) :
    verified check_1b8f62231854_13.first a (review check_1b8f62231854_13 a b).1 ∧
    verified check_1b8f62231854_13.second b (review check_1b8f62231854_13 a b).2 :=
  verified_pair check_1b8f62231854_13 a b
example : tests check_1b8f62231854_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十条（节选）　农村教师自建住房的，有关部门应当在土地使用、建筑材料等方面按有关规定予以照顾，有条件的地区和学校可以补贴部分建房经费。
义务和选项分句分别核对
-/
def check_59e9445b233c_30 : Rule :=
  ⟨⟨"农村教师自建住房的，有关部门", .duty, "在土地使用、建筑材料等方面按有关规定予以照顾"⟩, ⟨"有条件的地区和学校", .option, "补贴部分建房经费"⟩⟩
theorem rule_59e9445b233c_30 (a b : Evidence) :
    verified check_59e9445b233c_30.first a (review check_59e9445b233c_30 a b).1 ∧
    verified check_59e9445b233c_30.second b (review check_59e9445b233c_30 a b).2 :=
  verified_pair check_59e9445b233c_30 a b
example : tests check_59e9445b233c_30 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四十一条（节选）　从事家庭教育服务的机构应当依法登记，其从业人员应当具备教育学、心理学、社会学等专业知识。
义务和义务分句分别核对
-/
def check_fe8beeab724c_41 : Rule :=
  ⟨⟨"从事家庭教育服务的机构", .duty, "依法登记"⟩, ⟨"其从业人员", .duty, "具备教育学、心理学、社会学等专业知识"⟩⟩
theorem rule_fe8beeab724c_41 (a b : Evidence) :
    verified check_fe8beeab724c_41.first a (review check_fe8beeab724c_41 a b).1 ∧
    verified check_fe8beeab724c_41.second b (review check_fe8beeab724c_41 a b).2 :=
  verified_pair check_fe8beeab724c_41 a b
example : tests check_fe8beeab724c_41 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第四十三条（节选）　教育、人力资源社会保障、文化和旅游、体育等部门和残疾人联合会应当重视选拔培养残疾人文化体育艺术人才，积极组织残疾人参加国内外文化艺术交流和重大残疾人体育赛事，对有突出贡献的单位和个人可以按国家和省有关规定给予表彰奖励。
义务和选项分句分别核对
-/
def check_fa87354493a0_43 : Rule :=
  ⟨⟨"教育、人力资源社会保障、文化和旅游、体育等部门和残疾人联合会", .duty, "重视选拔培养残疾人文化体育艺术人才，积极组织残疾人参加国内外文化艺术交流和重大残疾人体育赛事"⟩, ⟨"对有突出贡献的单位和个人", .option, "按国家和省有关规定给予表彰奖励"⟩⟩
theorem rule_fa87354493a0_43 (a b : Evidence) :
    verified check_fa87354493a0_43.first a (review check_fa87354493a0_43 a b).1 ∧
    verified check_fa87354493a0_43.second b (review check_fa87354493a0_43 a b).2 :=
  verified_pair check_fa87354493a0_43 a b
example : tests check_fa87354493a0_43 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十条（节选）　民营经济组织及其经营者认为其合法权益受到侵害的，有权向人民政府或者有关部门反映情况、申诉，也可以依法申请复议、提起诉讼。
权利和选项分句分别核对
-/
def check_4db926376db4_60 : Rule :=
  ⟨⟨"民营经济组织及其经营者认为其合法权益受到侵害的，", .right, "向人民政府或者有关部门反映情况、申诉"⟩, ⟨"也", .option, "依法申请复议、提起诉讼"⟩⟩
theorem rule_4db926376db4_60 (a b : Evidence) :
    verified check_4db926376db4_60.first a (review check_4db926376db4_60 a b).1 ∧
    verified check_4db926376db4_60.second b (review check_4db926376db4_60 a b).2 :=
  verified_pair check_4db926376db4_60 a b
example : tests check_4db926376db4_60 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十五条（节选）　经营者在农副产品收购和农业生产资料销售过程中，应当正确使用计量器具，不得多收少计、缺秤少量，损害农民利益。
义务和禁令分句分别核对
-/
def check_cd12087beec2_15 : Rule :=
  ⟨⟨"经营者在农副产品收购和农业生产资料销售过程中，", .duty, "正确使用计量器具"⟩, ⟨"", .ban, "多收少计、缺秤少量，损害农民利益"⟩⟩
theorem rule_cd12087beec2_15 (a b : Evidence) :
    verified check_cd12087beec2_15.first a (review check_cd12087beec2_15 a b).1 ∧
    verified check_cd12087beec2_15.second b (review check_cd12087beec2_15 a b).2 :=
  verified_pair check_cd12087beec2_15 a b
example : tests check_cd12087beec2_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十七条（节选）　用人单位拒不改正的，县级以上地方总工会可以向同级人力资源社会保障等有关部门提出《工会劳动法律监督建议书》，同级人力资源社会保障等部门应当依法及时处理。
选项和义务分句分别核对
-/
def check_7456336c1af2_47 : Rule :=
  ⟨⟨"用人单位拒不改正的，县级以上地方总工会", .option, "向同级人力资源社会保障等有关部门提出《工会劳动法律监督建议书》"⟩, ⟨"同级人力资源社会保障等部门", .duty, "依法及时处理"⟩⟩
theorem rule_7456336c1af2_47 (a b : Evidence) :
    verified check_7456336c1af2_47.first a (review check_7456336c1af2_47 a b).1 ∧
    verified check_7456336c1af2_47.second b (review check_7456336c1af2_47 a b).2 :=
  verified_pair check_7456336c1af2_47 a b
example : tests check_7456336c1af2_47 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十五条（节选）　县级以上地方人民政府应当采取有效措施，组织文化主管部门和其他有关部门宣传、展示非物质文化遗产代表性项目，可以结合节庆、当地民间习俗等开展相关的展示、表演、比赛等活动。
义务和选项分句分别核对
-/
def check_3790a84de09f_35 : Rule :=
  ⟨⟨"县级以上地方人民政府", .duty, "采取有效措施，组织文化主管部门和其他有关部门宣传、展示非物质文化遗产代表性项目"⟩, ⟨"", .option, "结合节庆、当地民间习俗等开展相关的展示、表演、比赛等活动"⟩⟩
theorem rule_3790a84de09f_35 (a b : Evidence) :
    verified check_3790a84de09f_35.first a (review check_3790a84de09f_35 a b).1 ∧
    verified check_3790a84de09f_35.second b (review check_3790a84de09f_35 a b).2 :=
  verified_pair check_3790a84de09f_35 a b
example : tests check_3790a84de09f_35 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四十二条（节选）　入网食品生产经营者应当按照规定在网络食品交易第三方平台、自建网站的首页或者经营活动主页面显著位置，公示其营业执照、许可证或者备案等信息；相关信息发生变更的，入网食品生产经营者应当及时更新。
义务和义务分句分别核对
-/
def check_62d68ff1a1b0_42 : Rule :=
  ⟨⟨"入网食品生产经营者", .duty, "按照规定在网络食品交易第三方平台、自建网站的首页或者经营活动主页面显著位置，公示其营业执照、许可证或者备案等信息"⟩, ⟨"相关信息发生变更的，入网食品生产经营者", .duty, "及时更新"⟩⟩
theorem rule_62d68ff1a1b0_42 (a b : Evidence) :
    verified check_62d68ff1a1b0_42.first a (review check_62d68ff1a1b0_42 a b).1 ∧
    verified check_62d68ff1a1b0_42.second b (review check_62d68ff1a1b0_42 a b).2 :=
  verified_pair check_62d68ff1a1b0_42 a b
example : tests check_62d68ff1a1b0_42 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
