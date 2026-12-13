import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第七条（节选）　代表提出建议、批评和意见应当一事一议，内容明确具体；对不同的问题或者事项，应当分别提出。
义务和义务分句分别核对
-/
def check_6d1388a5ca37_7 : Rule :=
  ⟨⟨"代表提出建议、批评和意见", .duty, "一事一议，内容明确具体"⟩, ⟨"对不同的问题或者事项，", .duty, "分别提出"⟩⟩
theorem rule_6d1388a5ca37_7 (a b : Evidence) :
    verified check_6d1388a5ca37_7.first a (review check_6d1388a5ca37_7 a b).1 ∧
    verified check_6d1388a5ca37_7.second b (review check_6d1388a5ca37_7 a b).2 :=
  verified_pair check_6d1388a5ca37_7 a b
example : tests check_6d1388a5ca37_7 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，可以组织代表研读讨论有关地方性法规草案，征求代表的意见，并可以通报会议拟讨论的主要事项的有关情况。
选项和选项分句分别核对
-/
def check_afc2181346ad_10 : Rule :=
  ⟨⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，", .option, "组织代表研读讨论有关地方性法规草案，征求代表的意见"⟩, ⟨"并", .option, "通报会议拟讨论的主要事项的有关情况"⟩⟩
theorem rule_afc2181346ad_10 (a b : Evidence) :
    verified check_afc2181346ad_10.first a (review check_afc2181346ad_10 a b).1 ∧
    verified check_afc2181346ad_10.second b (review check_afc2181346ad_10 a b).2 :=
  verified_pair check_afc2181346ad_10 a b
example : tests check_afc2181346ad_10 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第八条（节选）　市劳动保障行政部门对案情重大、复杂或者跨行政区域的案件，可以直接查处；必要时，可以将自己管辖的案件指定下级劳动保障行政部门进行查处。
选项和选项分句分别核对
-/
def check_fdd56c4e47df_8 : Rule :=
  ⟨⟨"市劳动保障行政部门对案情重大、复杂或者跨行政区域的案件，", .option, "直接查处"⟩, ⟨"必要时，", .option, "将自己管辖的案件指定下级劳动保障行政部门进行查处"⟩⟩
theorem rule_fdd56c4e47df_8 (a b : Evidence) :
    verified check_fdd56c4e47df_8.first a (review check_fdd56c4e47df_8 a b).1 ∧
    verified check_fdd56c4e47df_8.second b (review check_fdd56c4e47df_8 a b).2 :=
  verified_pair check_fdd56c4e47df_8 a b
example : tests check_fdd56c4e47df_8 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第三十四条（节选）　选区选举领导小组应当将政党、人民团体和选民推荐的代表候选人名单如实上报选举委员会，任何组织和个人不得调换或者增减。
义务和禁令分句分别核对
-/
def check_6c08b68ed8d9_34 : Rule :=
  ⟨⟨"选区选举领导小组", .duty, "将政党、人民团体和选民推荐的代表候选人名单如实上报选举委员会"⟩, ⟨"任何组织和个人", .ban, "调换或者增减"⟩⟩
theorem rule_6c08b68ed8d9_34 (a b : Evidence) :
    verified check_6c08b68ed8d9_34.first a (review check_6c08b68ed8d9_34 a b).1 ∧
    verified check_6c08b68ed8d9_34.second b (review check_6c08b68ed8d9_34 a b).2 :=
  verified_pair check_6c08b68ed8d9_34 a b
example : tests check_6c08b68ed8d9_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十条（节选）　任何单位和个人有权对历史风貌建筑的保护和管理工作提出意见和建议，有权对危害历史风貌建筑的行为向房地产行政管理部门举报。
权利和权利分句分别核对
-/
def check_69180cb24895_10 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对历史风貌建筑的保护和管理工作提出意见和建议"⟩, ⟨"", .right, "对危害历史风貌建筑的行为向房地产行政管理部门举报"⟩⟩
theorem rule_69180cb24895_10 (a b : Evidence) :
    verified check_69180cb24895_10.first a (review check_69180cb24895_10 a b).1 ∧
    verified check_69180cb24895_10.second b (review check_69180cb24895_10 a b).2 :=
  verified_pair check_69180cb24895_10 a b
example : tests check_69180cb24895_10 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十一条（节选）　房地产经纪机构代理销售商品房时，除应当遵守本条例第二十条的规定外，还应当向购房人明示营业执照、房地产经纪机构备案证明和房地产开发企业出具的委托书。
义务和义务分句分别核对
-/
def check_9e9379235293_21 : Rule :=
  ⟨⟨"房地产经纪机构代理销售商品房时，除", .duty, "遵守本条例第二十条的规定外"⟩, ⟨"还", .duty, "向购房人明示营业执照、房地产经纪机构备案证明和房地产开发企业出具的委托书"⟩⟩
theorem rule_9e9379235293_21 (a b : Evidence) :
    verified check_9e9379235293_21.first a (review check_9e9379235293_21 a b).1 ∧
    verified check_9e9379235293_21.second b (review check_9e9379235293_21 a b).2 :=
  verified_pair check_9e9379235293_21 a b
example : tests check_9e9379235293_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十二条（节选）　再生水利用设施应当设有明显标识，禁止擅自将再生水管道与生活饮用水管道连接。
义务和禁令分句分别核对
-/
def check_4973dc53ebc4_42 : Rule :=
  ⟨⟨"再生水利用设施", .duty, "设有明显标识"⟩, ⟨"", .ban, "擅自将再生水管道与生活饮用水管道连接"⟩⟩
theorem rule_4973dc53ebc4_42 (a b : Evidence) :
    verified check_4973dc53ebc4_42.first a (review check_4973dc53ebc4_42 a b).1 ∧
    verified check_4973dc53ebc4_42.second b (review check_4973dc53ebc4_42 a b).2 :=
  verified_pair check_4973dc53ebc4_42 a b
example : tests check_4973dc53ebc4_42 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三十七条（节选）　职工一方与用人单位订立的集体合同中应当包含男女平等和女职工权益保护相关内容，也可以就相关内容制定专章、附件或者单独订立女职工权益保护专项集体合同。
义务和选项分句分别核对
-/
def check_a245b9d067f2_37 : Rule :=
  ⟨⟨"职工一方与用人单位订立的集体合同中", .duty, "包含男女平等和女职工权益保护相关内容"⟩, ⟨"也", .option, "就相关内容制定专章、附件或者单独订立女职工权益保护专项集体合同"⟩⟩
theorem rule_a245b9d067f2_37 (a b : Evidence) :
    verified check_a245b9d067f2_37.first a (review check_a245b9d067f2_37 a b).1 ∧
    verified check_a245b9d067f2_37.second b (review check_a245b9d067f2_37 a b).2 :=
  verified_pair check_a245b9d067f2_37 a b
example : tests check_a245b9d067f2_37 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十五条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_05ecc0f8c64e_55 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_05ecc0f8c64e_55 (a b : Evidence) :
    verified check_05ecc0f8c64e_55.first a (review check_05ecc0f8c64e_55 a b).1 ∧
    verified check_05ecc0f8c64e_55.second b (review check_05ecc0f8c64e_55 a b).2 :=
  verified_pair check_05ecc0f8c64e_55 a b
example : tests check_05ecc0f8c64e_55 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第十一条（节选）　建立工会应当向上一级工会提出申请，上一级工会应当及时进行审查并作出批复。
义务和义务分句分别核对
-/
def check_e3ecc4fc9aeb_11 : Rule :=
  ⟨⟨"建立工会", .duty, "向上一级工会提出申请"⟩, ⟨"上一级工会", .duty, "及时进行审查并作出批复"⟩⟩
theorem rule_e3ecc4fc9aeb_11 (a b : Evidence) :
    verified check_e3ecc4fc9aeb_11.first a (review check_e3ecc4fc9aeb_11 a b).1 ∧
    verified check_e3ecc4fc9aeb_11.second b (review check_e3ecc4fc9aeb_11 a b).2 :=
  verified_pair check_e3ecc4fc9aeb_11 a b
example : tests check_e3ecc4fc9aeb_11 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第二十三条（节选）　征收、征用、占用林地应当支付的林地补偿费、林木补偿费，按照市人民政府的有关规定执行；应当支付的人员安置补助费，依照《天津市土地管理条例》的有关规定执行。
义务和义务分句分别核对
-/
def check_2e2c415bb730_23 : Rule :=
  ⟨⟨"征收、征用、占用林地", .duty, "支付的林地补偿费、林木补偿费，按照市人民政府的有关规定执行"⟩, ⟨"", .duty, "支付的人员安置补助费，依照《天津市土地管理条例》的有关规定执行"⟩⟩
theorem rule_2e2c415bb730_23 (a b : Evidence) :
    verified check_2e2c415bb730_23.first a (review check_2e2c415bb730_23 a b).1 ∧
    verified check_2e2c415bb730_23.second b (review check_2e2c415bb730_23 a b).2 :=
  verified_pair check_2e2c415bb730_23 a b
example : tests check_2e2c415bb730_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十八条（节选）　集会、游行、示威的负责人，必须负责维持秩序，并应当指定不少于参加集会、游行、示威人数十分之二的人员维持秩序，严格防止其他人员加入。
义务和义务分句分别核对
-/
def check_630fae7820ff_28 : Rule :=
  ⟨⟨"集会、游行、示威的负责人，", .duty, "负责维持秩序"⟩, ⟨"并", .duty, "指定不少于参加集会、游行、示威人数十分之二的人员维持秩序，严格防止其他人员加入"⟩⟩
theorem rule_630fae7820ff_28 (a b : Evidence) :
    verified check_630fae7820ff_28.first a (review check_630fae7820ff_28 a b).1 ∧
    verified check_630fae7820ff_28.second b (review check_630fae7820ff_28 a b).2 :=
  verified_pair check_630fae7820ff_28 a b
example : tests check_630fae7820ff_28 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第十五条（节选）　新建建筑物临街一侧，应当按照国家城市容貌标准和本市有关规定，选用透景或者半透景的围墙、栅栏或者绿篱及花坛、花池、草坪等作为分界，且应当保持整洁、美观。
义务和义务分句分别核对
-/
def check_d33e5e249ba3_15 : Rule :=
  ⟨⟨"新建建筑物临街一侧，", .duty, "按照国家城市容貌标准和本市有关规定，选用透景或者半透景的围墙、栅栏或者绿篱及花坛、花池、草坪等作为分界"⟩, ⟨"且", .duty, "保持整洁、美观"⟩⟩
theorem rule_d33e5e249ba3_15 (a b : Evidence) :
    verified check_d33e5e249ba3_15.first a (review check_d33e5e249ba3_15 a b).1 ∧
    verified check_d33e5e249ba3_15.second b (review check_d33e5e249ba3_15 a b).2 :=
  verified_pair check_d33e5e249ba3_15 a b
example : tests check_d33e5e249ba3_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第四十三条（节选）　行政监督部门有权依法调取、查阅、复制相关文件和调查、核实相关情况，有关单位和人员应当予以配合。
权利和义务分句分别核对
-/
def check_ace1addfd1ec_43 : Rule :=
  ⟨⟨"行政监督部门", .right, "依法调取、查阅、复制相关文件和调查、核实相关情况"⟩, ⟨"有关单位和人员", .duty, "予以配合"⟩⟩
theorem rule_ace1addfd1ec_43 (a b : Evidence) :
    verified check_ace1addfd1ec_43.first a (review check_ace1addfd1ec_43 a b).1 ∧
    verified check_ace1addfd1ec_43.second b (review check_ace1addfd1ec_43 a b).2 :=
  verified_pair check_ace1addfd1ec_43 a b
example : tests check_ace1addfd1ec_43 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第二十四条（节选）　推广植物保护新技术、新产品，应当事先经过试验、示范，证明其具有适用性和安全性；未经试验、示范的不得推广。
义务和禁令分句分别核对
-/
def check_ecb1b01eda90_24 : Rule :=
  ⟨⟨"推广植物保护新技术、新产品，", .duty, "事先经过试验、示范，证明其具有适用性和安全性"⟩, ⟨"未经试验、示范的", .ban, "推广"⟩⟩
theorem rule_ecb1b01eda90_24 (a b : Evidence) :
    verified check_ecb1b01eda90_24.first a (review check_ecb1b01eda90_24 a b).1 ∧
    verified check_ecb1b01eda90_24.second b (review check_ecb1b01eda90_24 a b).2 :=
  verified_pair check_ecb1b01eda90_24 a b
example : tests check_ecb1b01eda90_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第十七条（节选）　政府采购项目应当依法为中小企业预留份额，并可以结合实际适当提高预留份额。
义务和选项分句分别核对
-/
def check_faf73ea8e947_17 : Rule :=
  ⟨⟨"政府采购项目", .duty, "依法为中小企业预留份额"⟩, ⟨"并", .option, "结合实际适当提高预留份额"⟩⟩
theorem rule_faf73ea8e947_17 (a b : Evidence) :
    verified check_faf73ea8e947_17.first a (review check_faf73ea8e947_17 a b).1 ∧
    verified check_faf73ea8e947_17.second b (review check_faf73ea8e947_17 a b).2 :=
  verified_pair check_faf73ea8e947_17 a b
example : tests check_faf73ea8e947_17 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十五条（节选）　人民法院对拖欠中小民营经济组织账款案件应当依法及时立案、审理、执行，可以根据自愿和合法的原则进行调解，保障中小民营经济组织合法权益。
义务和选项分句分别核对
-/
def check_faf73ea8e947_65 : Rule :=
  ⟨⟨"人民法院对拖欠中小民营经济组织账款案件", .duty, "依法及时立案、审理、执行"⟩, ⟨"", .option, "根据自愿和合法的原则进行调解，保障中小民营经济组织合法权益"⟩⟩
theorem rule_faf73ea8e947_65 (a b : Evidence) :
    verified check_faf73ea8e947_65.first a (review check_faf73ea8e947_65 a b).1 ∧
    verified check_faf73ea8e947_65.second b (review check_faf73ea8e947_65 a b).2 :=
  verified_pair check_faf73ea8e947_65 a b
example : tests check_faf73ea8e947_65 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十四条（节选）　经营者销售商品应当明码标价；提供服务应当事先向消费者明示服务项目、服务方式和收费标准。
义务和义务分句分别核对
-/
def check_25aa9dd86caf_14 : Rule :=
  ⟨⟨"经营者销售商品", .duty, "明码标价"⟩, ⟨"提供服务", .duty, "事先向消费者明示服务项目、服务方式和收费标准"⟩⟩
theorem rule_25aa9dd86caf_14 (a b : Evidence) :
    verified check_25aa9dd86caf_14.first a (review check_25aa9dd86caf_14 a b).1 ∧
    verified check_25aa9dd86caf_14.second b (review check_25aa9dd86caf_14 a b).2 :=
  verified_pair check_25aa9dd86caf_14 a b
example : tests check_25aa9dd86caf_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十七条（节选）　消费者有权要求经营者将商品或者服务的真实情况记载于发票、购货凭证或者服务单据上，经营者不得拒绝。
权利和禁令分句分别核对
-/
def check_25aa9dd86caf_17 : Rule :=
  ⟨⟨"消费者", .right, "要求经营者将商品或者服务的真实情况记载于发票、购货凭证或者服务单据上"⟩, ⟨"经营者", .ban, "拒绝"⟩⟩
theorem rule_25aa9dd86caf_17 (a b : Evidence) :
    verified check_25aa9dd86caf_17.first a (review check_25aa9dd86caf_17 a b).1 ∧
    verified check_25aa9dd86caf_17.second b (review check_25aa9dd86caf_17 a b).2 :=
  verified_pair check_25aa9dd86caf_17 a b
example : tests check_25aa9dd86caf_17 =
    [.exercised, .prohibitedSeen, .exercised, .notSeen, .unexercised, .prohibitedSeen, .unexercised, .notSeen, .outside, .prohibitedSeen,
     .unexercised, .outside, .pending, .prohibitedSeen, .unexercised, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十四条（节选）　建设单位在开工前，应当查明建设工程施工范围内地下燃气管线的相关情况，燃气经营企业、城市管理部门以及其他有关部门和单位应当及时提供相关资料。
义务和义务分句分别核对
-/
def check_df29656f29ec_44 : Rule :=
  ⟨⟨"建设单位在开工前，", .duty, "查明建设工程施工范围内地下燃气管线的相关情况"⟩, ⟨"燃气经营企业、城市管理部门以及其他有关部门和单位", .duty, "及时提供相关资料"⟩⟩
theorem rule_df29656f29ec_44 (a b : Evidence) :
    verified check_df29656f29ec_44.first a (review check_df29656f29ec_44 a b).1 ∧
    verified check_df29656f29ec_44.second b (review check_df29656f29ec_44 a b).2 :=
  verified_pair check_df29656f29ec_44 a b
example : tests check_df29656f29ec_44 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第十六条（节选）　统计人员进行统计调查，必须向统计调查对象出示国家或者市统计行政管理部门颁发的调查证件；未出示的，统计调查对象有权拒绝接受调查。
义务和权利分句分别核对
-/
def check_4f213ae6c14b_16 : Rule :=
  ⟨⟨"统计人员进行统计调查，", .duty, "向统计调查对象出示国家或者市统计行政管理部门颁发的调查证件"⟩, ⟨"未出示的，统计调查对象", .right, "拒绝接受调查"⟩⟩
theorem rule_4f213ae6c14b_16 (a b : Evidence) :
    verified check_4f213ae6c14b_16.first a (review check_4f213ae6c14b_16 a b).1 ∧
    verified check_4f213ae6c14b_16.second b (review check_4f213ae6c14b_16 a b).2 :=
  verified_pair check_4f213ae6c14b_16 a b
example : tests check_4f213ae6c14b_16 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十九条（节选）　在坚持国家法制统一原则下，滨海新区改革和创新涉及法律、法规、规章未规定的事项，市人民政府、滨海新区人民政府可以在职权范围内作出相关规定，滨海新区人民代表大会及其常务委员会可以在职权范围内作出相关决定、决议，并依法履行备案程序。
选项和选项分句分别核对
-/
def check_3cc4e70e5bb8_29 : Rule :=
  ⟨⟨"在坚持国家法制统一原则下，滨海新区改革和创新涉及法律、法规、规章未规定的事项，市人民政府、滨海新区人民政府", .option, "在职权范围内作出相关规定"⟩, ⟨"滨海新区人民代表大会及其常务委员会", .option, "在职权范围内作出相关决定、决议，并依法履行备案程序"⟩⟩
theorem rule_3cc4e70e5bb8_29 (a b : Evidence) :
    verified check_3cc4e70e5bb8_29.first a (review check_3cc4e70e5bb8_29 a b).1 ∧
    verified check_3cc4e70e5bb8_29.second b (review check_3cc4e70e5bb8_29 a b).2 :=
  verified_pair check_3cc4e70e5bb8_29 a b
example : tests check_3cc4e70e5bb8_29 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
