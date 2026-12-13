import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十六条（节选）　乡镇人民代表大会补选人民代表大会主席、副主席，乡镇人民政府乡长、副乡长，镇长、副镇长，候选人数可以多于应选人数，也可以同应选人数相等，选举办法由乡镇人民代表大会决定。
选项和选项分句分别核对
-/
def check_7056a9596333_16 : Rule :=
  ⟨⟨"乡镇人民代表大会补选人民代表大会主席、副主席，乡镇人民政府乡长、副乡长，镇长、副镇长，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等，选举办法由乡镇人民代表大会决定"⟩⟩
theorem rule_7056a9596333_16 (a b : Evidence) :
    verified check_7056a9596333_16.first a (review check_7056a9596333_16 a b).1 ∧
    verified check_7056a9596333_16.second b (review check_7056a9596333_16 a b).2 :=
  verified_pair check_7056a9596333_16 a b
example : tests check_7056a9596333_16 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四十二条（节选）　选举全国人民代表大会代表时，各政党、各人民团体可以联合或者单独推荐代表候选人，代表十人以上联名，也可以推荐代表候选人。
选项和选项分句分别核对
-/
def check_c00bf9c04d49_42 : Rule :=
  ⟨⟨"选举全国人民代表大会代表时，各政党、各人民团体", .option, "联合或者单独推荐代表候选人，代表十人以上联名"⟩, ⟨"也", .option, "推荐代表候选人"⟩⟩
theorem rule_c00bf9c04d49_42 (a b : Evidence) :
    verified check_c00bf9c04d49_42.first a (review check_c00bf9c04d49_42 a b).1 ∧
    verified check_c00bf9c04d49_42.second b (review check_c00bf9c04d49_42 a b).2 :=
  verified_pair check_c00bf9c04d49_42 a b
example : tests check_c00bf9c04d49_42 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第九条（节选）　企业不得以户籍、就业期限、就业形式等为理由，也不得以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠和限制职工依法参加和组织工会。
禁令和禁令分句分别核对
-/
def check_12f2dd1ceadb_9 : Rule :=
  ⟨⟨"企业", .ban, "以户籍、就业期限、就业形式等为理由"⟩, ⟨"也", .ban, "以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠和限制职工依法参加和组织工会"⟩⟩
theorem rule_12f2dd1ceadb_9 (a b : Evidence) :
    verified check_12f2dd1ceadb_9.first a (review check_12f2dd1ceadb_9 a b).1 ∧
    verified check_12f2dd1ceadb_9.second b (review check_12f2dd1ceadb_9 a b).2 :=
  verified_pair check_12f2dd1ceadb_9 a b
example : tests check_12f2dd1ceadb_9 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第三条（节选）　行政机关应当依法行政，司法机关应当公正司法，保护企业的合法权益，为企业创造良好的发展环境。
义务和义务分句分别核对
-/
def check_0b1dfaaef8bd_3 : Rule :=
  ⟨⟨"行政机关", .duty, "依法行政"⟩, ⟨"司法机关", .duty, "公正司法，保护企业的合法权益，为企业创造良好的发展环境"⟩⟩
theorem rule_0b1dfaaef8bd_3 (a b : Evidence) :
    verified check_0b1dfaaef8bd_3.first a (review check_0b1dfaaef8bd_3 a b).1 ∧
    verified check_0b1dfaaef8bd_3.second b (review check_0b1dfaaef8bd_3 a b).2 :=
  verified_pair check_0b1dfaaef8bd_3 a b
example : tests check_0b1dfaaef8bd_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第九条（节选）　企业对收费项目的性质、标准、依据等有异议的，有权要求收费部门或者单位予以说明，也可以向县级以上人民政府财政、发展改革主管部门查询。
权利和选项分句分别核对
-/
def check_9c6fca3bdf23_9 : Rule :=
  ⟨⟨"企业对收费项目的性质、标准、依据等有异议的，", .right, "要求收费部门或者单位予以说明"⟩, ⟨"也", .option, "向县级以上人民政府财政、发展改革主管部门查询"⟩⟩
theorem rule_9c6fca3bdf23_9 (a b : Evidence) :
    verified check_9c6fca3bdf23_9.first a (review check_9c6fca3bdf23_9 a b).1 ∧
    verified check_9c6fca3bdf23_9.second b (review check_9c6fca3bdf23_9 a b).2 :=
  verified_pair check_9c6fca3bdf23_9 a b
example : tests check_9c6fca3bdf23_9 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第六条（节选）　举报人可以通过面述、信函、电话或其他形式举报，也可以委托他人举报。
选项和选项分句分别核对
-/
def check_a748fcf009d4_6 : Rule :=
  ⟨⟨"举报人", .option, "通过面述、信函、电话或其他形式举报"⟩, ⟨"也", .option, "委托他人举报"⟩⟩
theorem rule_a748fcf009d4_6 (a b : Evidence) :
    verified check_a748fcf009d4_6.first a (review check_a748fcf009d4_6 a b).1 ∧
    verified check_a748fcf009d4_6.second b (review check_a748fcf009d4_6 a b).2 :=
  verified_pair check_a748fcf009d4_6 a b
example : tests check_a748fcf009d4_6 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第四十条（节选）　在公路两侧建筑控制区填土或者在公路两侧房屋门前铺筑地面的，其标高应当低于公路路肩外缘标高三十厘米，并且应当按照公路工程技术标准修建排水设施。
义务和义务分句分别核对
-/
def check_ce5dd1c93fb7_40 : Rule :=
  ⟨⟨"在公路两侧建筑控制区填土或者在公路两侧房屋门前铺筑地面的，其标高", .duty, "低于公路路肩外缘标高三十厘米"⟩, ⟨"并且", .duty, "按照公路工程技术标准修建排水设施"⟩⟩
theorem rule_ce5dd1c93fb7_40 (a b : Evidence) :
    verified check_ce5dd1c93fb7_40.first a (review check_ce5dd1c93fb7_40 a b).1 ∧
    verified check_ce5dd1c93fb7_40.second b (review check_ce5dd1c93fb7_40 a b).2 :=
  verified_pair check_ce5dd1c93fb7_40 a b
example : tests check_ce5dd1c93fb7_40 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十一条（节选）　教育主管部门应当鼓励、引导学校办理校方责任保险及附加无过失责任保险，校方责任保险的保险费由学校举办者承担，禁止向学生摊派。
义务和禁令分句分别核对
-/
def check_16bc05201aec_51 : Rule :=
  ⟨⟨"教育主管部门", .duty, "鼓励、引导学校办理校方责任保险及附加无过失责任保险，校方责任保险的保险费由学校举办者承担"⟩, ⟨"", .ban, "向学生摊派"⟩⟩
theorem rule_16bc05201aec_51 (a b : Evidence) :
    verified check_16bc05201aec_51.first a (review check_16bc05201aec_51 a b).1 ∧
    verified check_16bc05201aec_51.second b (review check_16bc05201aec_51 a b).2 :=
  verified_pair check_16bc05201aec_51 a b
example : tests check_16bc05201aec_51 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十四条（节选）　建设单位未取得认可文件的，住房和城乡建设主管部门不得办理工程竣工验收备案，不动产登记机构不得办理登记。
禁令和禁令分句分别核对
-/
def check_313f0374b5f5_14 : Rule :=
  ⟨⟨"建设单位未取得认可文件的，住房和城乡建设主管部门", .ban, "办理工程竣工验收备案"⟩, ⟨"不动产登记机构", .ban, "办理登记"⟩⟩
theorem rule_313f0374b5f5_14 (a b : Evidence) :
    verified check_313f0374b5f5_14.first a (review check_313f0374b5f5_14 a b).1 ∧
    verified check_313f0374b5f5_14.second b (review check_313f0374b5f5_14 a b).2 :=
  verified_pair check_313f0374b5f5_14 a b
example : tests check_313f0374b5f5_14 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第二十九条（节选）　承包方、发包方以及其他单位和个人，对侵犯土地承包经营权的行为，有权向乡（镇）人民政府、县级以上人民政府及其农村土地承包经营管理等部门投诉、举报；接到投诉、举报的人民政府和有关部门，应当依法及时处理。
权利和义务分句分别核对
-/
def check_e091b4510f99_29 : Rule :=
  ⟨⟨"承包方、发包方以及其他单位和个人，对侵犯土地承包经营权的行为，", .right, "向乡（镇）人民政府、县级以上人民政府及其农村土地承包经营管理等部门投诉、举报"⟩, ⟨"接到投诉、举报的人民政府和有关部门，", .duty, "依法及时处理"⟩⟩
theorem rule_e091b4510f99_29 (a b : Evidence) :
    verified check_e091b4510f99_29.first a (review check_e091b4510f99_29 a b).1 ∧
    verified check_e091b4510f99_29.second b (review check_e091b4510f99_29 a b).2 :=
  verified_pair check_e091b4510f99_29 a b
example : tests check_e091b4510f99_29 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十一条（节选）　农村村民建住宅，选址应当符合国土空间规划，不得占用永久基本农田和生态保护红线，尽量使用原有的宅基地、村内空闲地和荒山、荒坡，少占耕地。
义务和禁令分句分别核对
-/
def check_a99591739121_41 : Rule :=
  ⟨⟨"农村村民建住宅，选址", .duty, "符合国土空间规划"⟩, ⟨"", .ban, "占用永久基本农田和生态保护红线，尽量使用原有的宅基地、村内空闲地和荒山、荒坡，少占耕地"⟩⟩
theorem rule_a99591739121_41 (a b : Evidence) :
    verified check_a99591739121_41.first a (review check_a99591739121_41 a b).1 ∧
    verified check_a99591739121_41.second b (review check_a99591739121_41 a b).2 :=
  verified_pair check_a99591739121_41 a b
example : tests check_a99591739121_41 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三十一条（节选）　劳动（聘用）合同或者服务协议中，应当依法约定女职工特殊保护条款，并不得含有限制婚育或者其他侵害女职工合法权益的内容。
义务和禁令分句分别核对
-/
def check_59500a935225_31 : Rule :=
  ⟨⟨"劳动（聘用）合同或者服务协议中，", .duty, "依法约定女职工特殊保护条款"⟩, ⟨"并", .ban, "含有限制婚育或者其他侵害女职工合法权益的内容"⟩⟩
theorem rule_59500a935225_31 (a b : Evidence) :
    verified check_59500a935225_31.first a (review check_59500a935225_31 a b).1 ∧
    verified check_59500a935225_31.second b (review check_59500a935225_31 a b).2 :=
  verified_pair check_59500a935225_31 a b
example : tests check_59500a935225_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三条（节选）　任何组织和个人不得以职工户籍、就业期限、就业形式等为理由，也不得以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠、限制职工依法参加和组织工会。
禁令和禁令分句分别核对
-/
def check_3d0fd4af6e80_3 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "以职工户籍、就业期限、就业形式等为理由"⟩, ⟨"也", .ban, "以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠、限制职工依法参加和组织工会"⟩⟩
theorem rule_3d0fd4af6e80_3 (a b : Evidence) :
    verified check_3d0fd4af6e80_3.first a (review check_3d0fd4af6e80_3 a b).1 ∧
    verified check_3d0fd4af6e80_3.second b (review check_3d0fd4af6e80_3 a b).2 :=
  verified_pair check_3d0fd4af6e80_3 a b
example : tests check_3d0fd4af6e80_3 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十二条（节选）　招标人不得在招标文件中要求或者标明特定的生产供应者，或者以特定的生产供应者及其提供的产品或者服务为依据编制实质性要求和条件，也不得在招标文件中提出与项目等级不相适应的、过高的资质要求，以及规定含有倾向或者排斥潜在投标人的其他内容。
禁令和禁令分句分别核对
-/
def check_db8c38cd5f79_22 : Rule :=
  ⟨⟨"招标人", .ban, "在招标文件中要求或者标明特定的生产供应者，或者以特定的生产供应者及其提供的产品或者服务为依据编制实质性要求和条件"⟩, ⟨"也", .ban, "在招标文件中提出与项目等级不相适应的、过高的资质要求，以及规定含有倾向或者排斥潜在投标人的其他内容"⟩⟩
theorem rule_db8c38cd5f79_22 (a b : Evidence) :
    verified check_db8c38cd5f79_22.first a (review check_db8c38cd5f79_22 a b).1 ∧
    verified check_db8c38cd5f79_22.second b (review check_db8c38cd5f79_22 a b).2 :=
  verified_pair check_db8c38cd5f79_22 a b
example : tests check_db8c38cd5f79_22 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三十四条（节选）　建筑施工单位应当按照合同约定的期限和质量要求交付建筑工程，建设单位应当按照合同约定期限支付工程价款。
义务和义务分句分别核对
-/
def check_8d837087e819_34 : Rule :=
  ⟨⟨"建筑施工单位", .duty, "按照合同约定的期限和质量要求交付建筑工程"⟩, ⟨"建设单位", .duty, "按照合同约定期限支付工程价款"⟩⟩
theorem rule_8d837087e819_34 (a b : Evidence) :
    verified check_8d837087e819_34.first a (review check_8d837087e819_34 a b).1 ∧
    verified check_8d837087e819_34.second b (review check_8d837087e819_34 a b).2 :=
  verified_pair check_8d837087e819_34 a b
example : tests check_8d837087e819_34 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第十五条（节选）　政务部门和公共服务机构应当依法共享、开放和开发利用公共数据，任何单位和个人不得擅自增设条件或者设置障碍，影响公共数据的共享、开放和开发利用。
义务和禁令分句分别核对
-/
def check_bd71bb2d39e5_15 : Rule :=
  ⟨⟨"政务部门和公共服务机构", .duty, "依法共享、开放和开发利用公共数据"⟩, ⟨"任何单位和个人", .ban, "擅自增设条件或者设置障碍，影响公共数据的共享、开放和开发利用"⟩⟩
theorem rule_bd71bb2d39e5_15 (a b : Evidence) :
    verified check_bd71bb2d39e5_15.first a (review check_bd71bb2d39e5_15 a b).1 ∧
    verified check_bd71bb2d39e5_15.second b (review check_bd71bb2d39e5_15 a b).2 :=
  verified_pair check_bd71bb2d39e5_15 a b
example : tests check_bd71bb2d39e5_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第九条（节选）　旅游者有权知悉旅游经营者的资质，有权知悉其购买的旅游产品和服务的真实、完整情况。
权利和权利分句分别核对
-/
def check_eaf6eb99cbef_9 : Rule :=
  ⟨⟨"旅游者", .right, "知悉旅游经营者的资质"⟩, ⟨"", .right, "知悉其购买的旅游产品和服务的真实、完整情况"⟩⟩
theorem rule_eaf6eb99cbef_9 (a b : Evidence) :
    verified check_eaf6eb99cbef_9.first a (review check_eaf6eb99cbef_9 a b).1 ∧
    verified check_eaf6eb99cbef_9.second b (review check_eaf6eb99cbef_9 a b).2 :=
  verified_pair check_eaf6eb99cbef_9 a b
example : tests check_eaf6eb99cbef_9 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十九条（节选）　残疾人联合会可以将发现的问题向相关部门提出书面意见，相关部门应当及时处理并答复处理结果。
选项和义务分句分别核对
-/
def check_5a223fca4f85_39 : Rule :=
  ⟨⟨"残疾人联合会", .option, "将发现的问题向相关部门提出书面意见"⟩, ⟨"相关部门", .duty, "及时处理并答复处理结果"⟩⟩
theorem rule_5a223fca4f85_39 (a b : Evidence) :
    verified check_5a223fca4f85_39.first a (review check_5a223fca4f85_39 a b).1 ∧
    verified check_5a223fca4f85_39.second b (review check_5a223fca4f85_39 a b).2 :=
  verified_pair check_5a223fca4f85_39 a b
example : tests check_5a223fca4f85_39 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第三十条（节选）　一次性投票选举村民委员会成员的，委员候选人的得票数，应当将其获得主任、副主任和委员的票数相加，计算为所得票数；副主任候选人的得票数，应当将其获得主任、副主任的票数相加，计算为所得票数。
义务和义务分句分别核对
-/
def check_996a48c15d98_30 : Rule :=
  ⟨⟨"一次性投票选举村民委员会成员的，委员候选人的得票数，", .duty, "将其获得主任、副主任和委员的票数相加，计算为所得票数"⟩, ⟨"副主任候选人的得票数，", .duty, "将其获得主任、副主任的票数相加，计算为所得票数"⟩⟩
theorem rule_996a48c15d98_30 (a b : Evidence) :
    verified check_996a48c15d98_30.first a (review check_996a48c15d98_30 a b).1 ∧
    verified check_996a48c15d98_30.second b (review check_996a48c15d98_30 a b).2 :=
  verified_pair check_996a48c15d98_30 a b
example : tests check_996a48c15d98_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第二十九条（节选）　森林公园内的河床、溪流、瀑布、沼泽、湖泊等，除按照森林公园总体规划的要求进行整修、利用外，应当保持原貌，不得截流、改向、填堵或者进行其他改变。
义务和禁令分句分别核对
-/
def check_afc61c98027f_29 : Rule :=
  ⟨⟨"森林公园内的河床、溪流、瀑布、沼泽、湖泊等，除按照森林公园总体规划的要求进行整修、利用外，", .duty, "保持原貌"⟩, ⟨"", .ban, "截流、改向、填堵或者进行其他改变"⟩⟩
theorem rule_afc61c98027f_29 (a b : Evidence) :
    verified check_afc61c98027f_29.first a (review check_afc61c98027f_29 a b).1 ∧
    verified check_afc61c98027f_29.second b (review check_afc61c98027f_29 a b).2 :=
  verified_pair check_afc61c98027f_29 a b
example : tests check_afc61c98027f_29 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第十二条（节选）　国有、集体森林资源的转让应当依法采用拍卖、竞价、招标的方式并在依法设立的产权交易机构中公开进行，禁止私下协议转让。
义务和禁令分句分别核对
-/
def check_9b197cccc512_12 : Rule :=
  ⟨⟨"国有、集体森林资源的转让", .duty, "依法采用拍卖、竞价、招标的方式并在依法设立的产权交易机构中公开进行"⟩, ⟨"", .ban, "私下协议转让"⟩⟩
theorem rule_9b197cccc512_12 (a b : Evidence) :
    verified check_9b197cccc512_12.first a (review check_9b197cccc512_12 a b).1 ∧
    verified check_9b197cccc512_12.second b (review check_9b197cccc512_12 a b).2 :=
  verified_pair check_9b197cccc512_12 a b
example : tests check_9b197cccc512_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第四十八条（节选）　对正常经营的民营经济组织的账户，应当依法慎用资金冻结措施；确需冻结的，应当依法采用限额冻结。
义务和义务分句分别核对
-/
def check_5d38638ae8f6_48 : Rule :=
  ⟨⟨"对正常经营的民营经济组织的账户，", .duty, "依法慎用资金冻结措施"⟩, ⟨"确需冻结的，", .duty, "依法采用限额冻结"⟩⟩
theorem rule_5d38638ae8f6_48 (a b : Evidence) :
    verified check_5d38638ae8f6_48.first a (review check_5d38638ae8f6_48 a b).1 ∧
    verified check_5d38638ae8f6_48.second b (review check_5d38638ae8f6_48 a b).2 :=
  verified_pair check_5d38638ae8f6_48 a b
example : tests check_5d38638ae8f6_48 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第五十四条（节选）　业主大会选聘新的物业服务企业的，原物业服务企业应当与业主委员会做好交接工作，新物业服务企业应当按照合同约定的时间进入物业管理区域服务。
义务和义务分句分别核对
-/
def check_6f620ce6e5e2_54 : Rule :=
  ⟨⟨"业主大会选聘新的物业服务企业的，原物业服务企业", .duty, "与业主委员会做好交接工作"⟩, ⟨"新物业服务企业", .duty, "按照合同约定的时间进入物业管理区域服务"⟩⟩
theorem rule_6f620ce6e5e2_54 (a b : Evidence) :
    verified check_6f620ce6e5e2_54.first a (review check_6f620ce6e5e2_54 a b).1 ∧
    verified check_6f620ce6e5e2_54.second b (review check_6f620ce6e5e2_54 a b).2 :=
  verified_pair check_6f620ce6e5e2_54 a b
example : tests check_6f620ce6e5e2_54 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三十四条（节选）　电梯维护保养单位应当按照合同约定进行维护保养作业，不得将业务转包、分包，或者变相转包、分包。
义务和禁令分句分别核对
-/
def check_b111b306bc3f_34 : Rule :=
  ⟨⟨"电梯维护保养单位", .duty, "按照合同约定进行维护保养作业"⟩, ⟨"", .ban, "将业务转包、分包，或者变相转包、分包"⟩⟩
theorem rule_b111b306bc3f_34 (a b : Evidence) :
    verified check_b111b306bc3f_34.first a (review check_b111b306bc3f_34 a b).1 ∧
    verified check_b111b306bc3f_34.second b (review check_b111b306bc3f_34 a b).2 :=
  verified_pair check_b111b306bc3f_34 a b
example : tests check_b111b306bc3f_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十八条（节选）　有关的省人民代表大会专门委员会、常务委员会工作机构或者有关单位、部门对法规草案及修改稿，应当重点就合法性提出意见，同时可以对合理性、针对性、可执行性等方面提出意见，交由省人民代表大会常务委员会法制工作机构一并向设区的市的人民代表大会常务委员会反馈。
义务和选项分句分别核对
-/
def check_797d3d25c0f4_58 : Rule :=
  ⟨⟨"有关的省人民代表大会专门委员会、常务委员会工作机构或者有关单位、部门对法规草案及修改稿，", .duty, "重点就合法性提出意见"⟩, ⟨"同时", .option, "对合理性、针对性、可执行性等方面提出意见，交由省人民代表大会常务委员会法制工作机构一并向设区的市的人民代表大会常务委员会反馈"⟩⟩
theorem rule_797d3d25c0f4_58 (a b : Evidence) :
    verified check_797d3d25c0f4_58.first a (review check_797d3d25c0f4_58 a b).1 ∧
    verified check_797d3d25c0f4_58.second b (review check_797d3d25c0f4_58 a b).2 :=
  verified_pair check_797d3d25c0f4_58 a b
example : tests check_797d3d25c0f4_58 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第十六条（节选）　考核鉴定机构应当随着国家职业技能标准的变化，更新设备、检测仪器和设施，考评人员应当更新知识，满足考核鉴定工作的需要。
义务和义务分句分别核对
-/
def check_1ca409835cf5_16 : Rule :=
  ⟨⟨"考核鉴定机构", .duty, "随着国家职业技能标准的变化，更新设备、检测仪器和设施"⟩, ⟨"考评人员", .duty, "更新知识，满足考核鉴定工作的需要"⟩⟩
theorem rule_1ca409835cf5_16 (a b : Evidence) :
    verified check_1ca409835cf5_16.first a (review check_1ca409835cf5_16 a b).1 ∧
    verified check_1ca409835cf5_16.second b (review check_1ca409835cf5_16 a b).2 :=
  verified_pair check_1ca409835cf5_16 a b
example : tests check_1ca409835cf5_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十八条（节选）　（二）有权参加职工代表大会及其工作机构对企业、事业单位以及其他组织执行职工代表大会决议和落实提案情况的监督检查；有权参加对行政领导人员的评议和质询。
权利和权利分句分别核对
-/
def check_e4717c4274ad_18 : Rule :=
  ⟨⟨"（二）", .right, "参加职工代表大会及其工作机构对企业、事业单位以及其他组织执行职工代表大会决议和落实提案情况的监督检查"⟩, ⟨"", .right, "参加对行政领导人员的评议和质询"⟩⟩
theorem rule_e4717c4274ad_18 (a b : Evidence) :
    verified check_e4717c4274ad_18.first a (review check_e4717c4274ad_18 a b).1 ∧
    verified check_e4717c4274ad_18.second b (review check_e4717c4274ad_18 a b).2 :=
  verified_pair check_e4717c4274ad_18 a b
example : tests check_e4717c4274ad_18 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第九条（节选）　行政执法监督机构依法履行监督职责时，行政执法机关应当予以配合，任何单位、个人不得干扰、拒绝和阻挠。
义务和禁令分句分别核对
-/
def check_a6f93a69e05a_9 : Rule :=
  ⟨⟨"行政执法监督机构依法履行监督职责时，行政执法机关", .duty, "予以配合"⟩, ⟨"任何单位、个人", .ban, "干扰、拒绝和阻挠"⟩⟩
theorem rule_a6f93a69e05a_9 (a b : Evidence) :
    verified check_a6f93a69e05a_9.first a (review check_a6f93a69e05a_9 a b).1 ∧
    verified check_a6f93a69e05a_9.second b (review check_a6f93a69e05a_9 a b).2 :=
  verified_pair check_a6f93a69e05a_9 a b
example : tests check_a6f93a69e05a_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十条（节选）　省人民政府林业主管部门、龙虎山管委会和龟峰管委会应当将经批准的龙虎山和龟峰风景名胜区规划的主要内容，通过政府网站等形式向社会公布，任何单位和个人有权查阅。
义务和权利分句分别核对
-/
def check_f49e4e0b1b01_10 : Rule :=
  ⟨⟨"省人民政府林业主管部门、龙虎山管委会和龟峰管委会", .duty, "将经批准的龙虎山和龟峰风景名胜区规划的主要内容，通过政府网站等形式向社会公布"⟩, ⟨"任何单位和个人", .right, "查阅"⟩⟩
theorem rule_f49e4e0b1b01_10 (a b : Evidence) :
    verified check_f49e4e0b1b01_10.first a (review check_f49e4e0b1b01_10 a b).1 ∧
    verified check_f49e4e0b1b01_10.second b (review check_f49e4e0b1b01_10 a b).2 :=
  verified_pair check_f49e4e0b1b01_10 a b
example : tests check_f49e4e0b1b01_10 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

end LocalLaw.Supplement
