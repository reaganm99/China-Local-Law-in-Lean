import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十五条（节选）　企业可以通过电子口岸平台一次性递交口岸监管部门需要的标准化电子信息，口岸监管部门应当将处理结果通过平台向企业反馈。
选项和义务分句分别核对
-/
def check_4568229a5cfb_25 : Rule :=
  ⟨⟨"企业", .option, "通过电子口岸平台一次性递交口岸监管部门需要的标准化电子信息"⟩, ⟨"口岸监管部门", .duty, "将处理结果通过平台向企业反馈"⟩⟩
theorem rule_4568229a5cfb_25 (a b : Evidence) :
    verified check_4568229a5cfb_25.first a (review check_4568229a5cfb_25 a b).1 ∧
    verified check_4568229a5cfb_25.second b (review check_4568229a5cfb_25 a b).2 :=
  verified_pair check_4568229a5cfb_25 a b
example : tests check_4568229a5cfb_25 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十二条（节选）　举行立法听证会十日前，听证机构应当在报名参加听证会的公民、法人和其他组织中确定陈述人；听证机构根据实际需要也可以直接邀请有关方面的代表，以及有关专家学者作为陈述人参加立法听证会。
义务和选项分句分别核对
-/
def check_a853768c455c_12 : Rule :=
  ⟨⟨"举行立法听证会十日前，听证机构", .duty, "在报名参加听证会的公民、法人和其他组织中确定陈述人"⟩, ⟨"听证机构根据实际需要也", .option, "直接邀请有关方面的代表，以及有关专家学者作为陈述人参加立法听证会"⟩⟩
theorem rule_a853768c455c_12 (a b : Evidence) :
    verified check_a853768c455c_12.first a (review check_a853768c455c_12 a b).1 ∧
    verified check_a853768c455c_12.second b (review check_a853768c455c_12 a b).2 :=
  verified_pair check_a853768c455c_12 a b
example : tests check_a853768c455c_12 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第三十九条（节选）　观众应当文明观赛，遵守赛场纪律，不得扰乱赛场秩序，破坏场地设施，侵犯运动员、裁判员的人格尊严。
义务和禁令分句分别核对
-/
def check_3c17d88d1e05_39 : Rule :=
  ⟨⟨"观众", .duty, "文明观赛，遵守赛场纪律"⟩, ⟨"", .ban, "扰乱赛场秩序，破坏场地设施，侵犯运动员、裁判员的人格尊严"⟩⟩
theorem rule_3c17d88d1e05_39 (a b : Evidence) :
    verified check_3c17d88d1e05_39.first a (review check_3c17d88d1e05_39 a b).1 ∧
    verified check_3c17d88d1e05_39.second b (review check_3c17d88d1e05_39 a b).2 :=
  verified_pair check_3c17d88d1e05_39 a b
example : tests check_3c17d88d1e05_39 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十八条（节选）　仲裁参加人在仲裁活动中存在串通、伪造、毁灭证据或者虚构劳动人事关系等行为的，劳动人事争议仲裁委员会可以根据情节给予批评教育，并可以移交相关部门依法予以处理。
选项和选项分句分别核对
-/
def check_ad20becafe1b_48 : Rule :=
  ⟨⟨"仲裁参加人在仲裁活动中存在串通、伪造、毁灭证据或者虚构劳动人事关系等行为的，劳动人事争议仲裁委员会", .option, "根据情节给予批评教育"⟩, ⟨"并", .option, "移交相关部门依法予以处理"⟩⟩
theorem rule_ad20becafe1b_48 (a b : Evidence) :
    verified check_ad20becafe1b_48.first a (review check_ad20becafe1b_48 a b).1 ∧
    verified check_ad20becafe1b_48.second b (review check_ad20becafe1b_48 a b).2 :=
  verified_pair check_ad20becafe1b_48 a b
example : tests check_ad20becafe1b_48 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第九条（节选）　用人单位招用劳动者，不得扣押劳动者的居民身份证、居住证和其他证件，不得要求劳动者提供担保或者向劳动者收取押金和其他财物。
禁令和禁令分句分别核对
-/
def check_7912c8cb29ce_9 : Rule :=
  ⟨⟨"用人单位招用劳动者，", .ban, "扣押劳动者的居民身份证、居住证和其他证件"⟩, ⟨"", .ban, "要求劳动者提供担保或者向劳动者收取押金和其他财物"⟩⟩
theorem rule_7912c8cb29ce_9 (a b : Evidence) :
    verified check_7912c8cb29ce_9.first a (review check_7912c8cb29ce_9 a b).1 ∧
    verified check_7912c8cb29ce_9.second b (review check_7912c8cb29ce_9 a b).2 :=
  verified_pair check_7912c8cb29ce_9 a b
example : tests check_7912c8cb29ce_9 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第十条（节选）　机关、人民团体、国有企业事业单位应当遵守国家和省有关规定，细化完善公务接待、会议、培训等公务活动用餐规范，严格公务用餐管理，严禁食品浪费行为。
义务和禁令分句分别核对
-/
def check_8eb69f845e54_10 : Rule :=
  ⟨⟨"机关、人民团体、国有企业事业单位", .duty, "遵守国家和省有关规定，细化完善公务接待、会议、培训等公务活动用餐规范，严格公务用餐管理"⟩, ⟨"", .ban, "食品浪费行为"⟩⟩
theorem rule_8eb69f845e54_10 (a b : Evidence) :
    verified check_8eb69f845e54_10.first a (review check_8eb69f845e54_10 a b).1 ∧
    verified check_8eb69f845e54_10.second b (review check_8eb69f845e54_10 a b).2 :=
  verified_pair check_8eb69f845e54_10 a b
example : tests check_8eb69f845e54_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第六条（节选）　台湾同胞投资，可以举办合资经营企业、合作经营企业、全部资本由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业），也可以采用法律、行政法规规定的其他投资形式。
选项和选项分句分别核对
-/
def check_78a160f67446_6 : Rule :=
  ⟨⟨"台湾同胞投资，", .option, "举办合资经营企业、合作经营企业、全部资本由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业）"⟩, ⟨"也", .option, "采用法律、行政法规规定的其他投资形式"⟩⟩
theorem rule_78a160f67446_6 (a b : Evidence) :
    verified check_78a160f67446_6.first a (review check_78a160f67446_6 a b).1 ∧
    verified check_78a160f67446_6.second b (review check_78a160f67446_6 a b).2 :=
  verified_pair check_78a160f67446_6 a b
example : tests check_78a160f67446_6 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十条（节选）　被征收人可以选择货币补偿，也可以选择房屋产权调换。
选项和选项分句分别核对
-/
def check_344b89e5164a_20 : Rule :=
  ⟨⟨"被征收人", .option, "选择货币补偿"⟩, ⟨"也", .option, "选择房屋产权调换"⟩⟩
theorem rule_344b89e5164a_20 (a b : Evidence) :
    verified check_344b89e5164a_20.first a (review check_344b89e5164a_20 a b).1 ∧
    verified check_344b89e5164a_20.second b (review check_344b89e5164a_20 a b).2 :=
  verified_pair check_344b89e5164a_20 a b
example : tests check_344b89e5164a_20 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十条（节选）　任何单位和个人都不得无偿占用或者压价购买开发企业投资开发的商品房，也不得向开发企业收取法律、法规规定之外的费用。
禁令和禁令分句分别核对
-/
def check_3bf4cc48da8f_10 : Rule :=
  ⟨⟨"任何单位和个人都", .ban, "无偿占用或者压价购买开发企业投资开发的商品房"⟩, ⟨"也", .ban, "向开发企业收取法律、法规规定之外的费用"⟩⟩
theorem rule_3bf4cc48da8f_10 (a b : Evidence) :
    verified check_3bf4cc48da8f_10.first a (review check_3bf4cc48da8f_10 a b).1 ∧
    verified check_3bf4cc48da8f_10.second b (review check_3bf4cc48da8f_10 a b).2 :=
  verified_pair check_3bf4cc48da8f_10 a b
example : tests check_3bf4cc48da8f_10 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第二十八条（节选）　禁止在中小学校内吸烟，禁止在高等学校建筑物内吸烟。
禁令和禁令分句分别核对
-/
def check_a63d5fe1ef8c_28 : Rule :=
  ⟨⟨"", .ban, "在中小学校内吸烟"⟩, ⟨"", .ban, "在高等学校建筑物内吸烟"⟩⟩
theorem rule_a63d5fe1ef8c_28 (a b : Evidence) :
    verified check_a63d5fe1ef8c_28.first a (review check_a63d5fe1ef8c_28 a b).1 ∧
    verified check_a63d5fe1ef8c_28.second b (review check_a63d5fe1ef8c_28 a b).2 :=
  verified_pair check_a63d5fe1ef8c_28 a b
example : tests check_a63d5fe1ef8c_28 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第十七条（节选）　有关部门对产品质量依法进行监督检查时，被检查单位和个人不得拒绝、干扰，并应当如实反映情况和提供有关资料。
禁令和义务分句分别核对
-/
def check_cc2341f87d88_17 : Rule :=
  ⟨⟨"有关部门对产品质量依法进行监督检查时，被检查单位和个人", .ban, "拒绝、干扰"⟩, ⟨"并", .duty, "如实反映情况和提供有关资料"⟩⟩
theorem rule_cc2341f87d88_17 (a b : Evidence) :
    verified check_cc2341f87d88_17.first a (review check_cc2341f87d88_17 a b).1 ∧
    verified check_cc2341f87d88_17.second b (review check_cc2341f87d88_17 a b).2 :=
  verified_pair check_cc2341f87d88_17 a b
example : tests check_cc2341f87d88_17 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第六十条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_23bea56af515_60 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_23bea56af515_60 (a b : Evidence) :
    verified check_23bea56af515_60.first a (review check_23bea56af515_60 a b).1 ∧
    verified check_23bea56af515_60.second b (review check_23bea56af515_60 a b).2 :=
  verified_pair check_23bea56af515_60 a b
example : tests check_23bea56af515_60 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十三条（节选）　新增建设用地，除依法可以以划拨方式取得外，必须实行有偿使用。
选项和义务分句分别核对
-/
def check_feb9c044a4c4_33 : Rule :=
  ⟨⟨"新增建设用地，除依法", .option, "以划拨方式取得外"⟩, ⟨"", .duty, "实行有偿使用"⟩⟩
theorem rule_feb9c044a4c4_33 (a b : Evidence) :
    verified check_feb9c044a4c4_33.first a (review check_feb9c044a4c4_33 a b).1 ∧
    verified check_feb9c044a4c4_33.second b (review check_feb9c044a4c4_33 a b).2 :=
  verified_pair check_feb9c044a4c4_33 a b
example : tests check_feb9c044a4c4_33 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第三十五条（节选）　各级残疾人联合会设立的残疾人公共就业服务机构应当在人力资源社会保障部门的业务指导下，按照职责开展残疾人就业咨询、劳动技能评估、求职登记和定向指导、职业介绍等服务，对用人单位安排残疾人就业状况进行年度审核；向未达到安排残疾人就业比例的用人单位推荐适合的残疾人就业，用人单位无法定事由不得拒绝。
义务和禁令分句分别核对
-/
def check_e6aa27b1e2a6_35 : Rule :=
  ⟨⟨"各级残疾人联合会设立的残疾人公共就业服务机构", .duty, "在人力资源社会保障部门的业务指导下，按照职责开展残疾人就业咨询、劳动技能评估、求职登记和定向指导、职业介绍等服务，对用人单位安排残疾人就业状况进行年度审核"⟩, ⟨"向未达到安排残疾人就业比例的用人单位推荐适合的残疾人就业，用人单位无法定事由", .ban, "拒绝"⟩⟩
theorem rule_e6aa27b1e2a6_35 (a b : Evidence) :
    verified check_e6aa27b1e2a6_35.first a (review check_e6aa27b1e2a6_35 a b).1 ∧
    verified check_e6aa27b1e2a6_35.second b (review check_e6aa27b1e2a6_35 a b).2 :=
  verified_pair check_e6aa27b1e2a6_35 a b
example : tests check_e6aa27b1e2a6_35 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第二十条（节选）　煤矿企业、煤炭经营企业应当依法经营，保证煤炭质量，不得在煤炭中掺杂、掺假，以次充好。
义务和禁令分句分别核对
-/
def check_f44f060c38a5_20 : Rule :=
  ⟨⟨"煤矿企业、煤炭经营企业", .duty, "依法经营，保证煤炭质量"⟩, ⟨"", .ban, "在煤炭中掺杂、掺假，以次充好"⟩⟩
theorem rule_f44f060c38a5_20 (a b : Evidence) :
    verified check_f44f060c38a5_20.first a (review check_f44f060c38a5_20 a b).1 ∧
    verified check_f44f060c38a5_20.second b (review check_f44f060c38a5_20 a b).2 :=
  verified_pair check_f44f060c38a5_20 a b
example : tests check_f44f060c38a5_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第二十二条（节选）　机场、车站、港口、商场、宾馆、饭店、旅游景区等公共场所，应当平等地向各民族公民提供服务，不得以地域、民族成份、民族习俗为由，拒绝接待少数民族公民。
义务和禁令分句分别核对
-/
def check_a9a5c0a9a0a5_22 : Rule :=
  ⟨⟨"机场、车站、港口、商场、宾馆、饭店、旅游景区等公共场所，", .duty, "平等地向各民族公民提供服务"⟩, ⟨"", .ban, "以地域、民族成份、民族习俗为由，拒绝接待少数民族公民"⟩⟩
theorem rule_a9a5c0a9a0a5_22 (a b : Evidence) :
    verified check_a9a5c0a9a0a5_22.first a (review check_a9a5c0a9a0a5_22 a b).1 ∧
    verified check_a9a5c0a9a0a5_22.second b (review check_a9a5c0a9a0a5_22 a b).2 :=
  verified_pair check_a9a5c0a9a0a5_22 a b
example : tests check_a9a5c0a9a0a5_22 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二十六条（节选）　在地下水限制开采区内，除法律、行政法规规定的情形外，禁止新增取用地下水，并应当采取控采限量、节水压减的措施，限定地下水水位和年度取水总量。
禁令和义务分句分别核对
-/
def check_c2914e3a6f34_26 : Rule :=
  ⟨⟨"在地下水限制开采区内，除法律、行政法规规定的情形外，", .ban, "新增取用地下水"⟩, ⟨"并", .duty, "采取控采限量、节水压减的措施，限定地下水水位和年度取水总量"⟩⟩
theorem rule_c2914e3a6f34_26 (a b : Evidence) :
    verified check_c2914e3a6f34_26.first a (review check_c2914e3a6f34_26 a b).1 ∧
    verified check_c2914e3a6f34_26.second b (review check_c2914e3a6f34_26 a b).2 :=
  verified_pair check_c2914e3a6f34_26 a b
example : tests check_c2914e3a6f34_26 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十一条（节选）　在规划通航的河流上建设拦河闸坝的，建设单位应当按照航道发展规划技术等级，同步建设通航建筑物或者预留通航建筑物位置，并应当征求所在地设区的市交通运输主管部门的意见。
义务和义务分句分别核对
-/
def check_be691cf34257_11 : Rule :=
  ⟨⟨"在规划通航的河流上建设拦河闸坝的，建设单位", .duty, "按照航道发展规划技术等级，同步建设通航建筑物或者预留通航建筑物位置"⟩, ⟨"并", .duty, "征求所在地设区的市交通运输主管部门的意见"⟩⟩
theorem rule_be691cf34257_11 (a b : Evidence) :
    verified check_be691cf34257_11.first a (review check_be691cf34257_11 a b).1 ∧
    verified check_be691cf34257_11.second b (review check_be691cf34257_11 a b).2 :=
  verified_pair check_be691cf34257_11 a b
example : tests check_be691cf34257_11 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第三条（节选）　机关、团体、企业事业单位和其他社会组织应当依照本条例规定开展法治宣传教育，公民应当依法接受法治宣传教育，增强全社会尊法学法守法用法意识。
义务和义务分句分别核对
-/
def check_4a81bc7ce7e2_3 : Rule :=
  ⟨⟨"机关、团体、企业事业单位和其他社会组织", .duty, "依照本条例规定开展法治宣传教育"⟩, ⟨"公民", .duty, "依法接受法治宣传教育，增强全社会尊法学法守法用法意识"⟩⟩
theorem rule_4a81bc7ce7e2_3 (a b : Evidence) :
    verified check_4a81bc7ce7e2_3.first a (review check_4a81bc7ce7e2_3 a b).1 ∧
    verified check_4a81bc7ce7e2_3.second b (review check_4a81bc7ce7e2_3 a b).2 :=
  verified_pair check_4a81bc7ce7e2_3 a b
example : tests check_4a81bc7ce7e2_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十三条（节选）　同一用海项目使用相同类型海域的，应当依据总体设计整体提出申请，不得化整为零，分散报批。
义务和禁令分句分别核对
-/
def check_26f07fd0c6c7_23 : Rule :=
  ⟨⟨"同一用海项目使用相同类型海域的，", .duty, "依据总体设计整体提出申请"⟩, ⟨"", .ban, "化整为零，分散报批"⟩⟩
theorem rule_26f07fd0c6c7_23 (a b : Evidence) :
    verified check_26f07fd0c6c7_23.first a (review check_26f07fd0c6c7_23 a b).1 ∧
    verified check_26f07fd0c6c7_23.second b (review check_26f07fd0c6c7_23 a b).2 :=
  verified_pair check_26f07fd0c6c7_23 a b
example : tests check_26f07fd0c6c7_23 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十条（节选）　消费者有权获得质量保障、价格合理、计量正确的商品或者服务，有权要求经营者提供购货或者服务凭证和必要的技术指导、售后服务。
权利和权利分句分别核对
-/
def check_4ff885f9e29d_10 : Rule :=
  ⟨⟨"消费者", .right, "获得质量保障、价格合理、计量正确的商品或者服务"⟩, ⟨"", .right, "要求经营者提供购货或者服务凭证和必要的技术指导、售后服务"⟩⟩
theorem rule_4ff885f9e29d_10 (a b : Evidence) :
    verified check_4ff885f9e29d_10.first a (review check_4ff885f9e29d_10 a b).1 ∧
    verified check_4ff885f9e29d_10.second b (review check_4ff885f9e29d_10 a b).2 :=
  verified_pair check_4ff885f9e29d_10 a b
example : tests check_4ff885f9e29d_10 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十一条（节选）　专业经营单位可以将相关专业经营设施设备的维护、保养等事宜委托给物业服务人承担，物业服务人可以按照委托合同向专业经营单位收取报酬。
选项和选项分句分别核对
-/
def check_4a45af942e52_71 : Rule :=
  ⟨⟨"专业经营单位", .option, "将相关专业经营设施设备的维护、保养等事宜委托给物业服务人承担"⟩, ⟨"物业服务人", .option, "按照委托合同向专业经营单位收取报酬"⟩⟩
theorem rule_4a45af942e52_71 (a b : Evidence) :
    verified check_4a45af942e52_71.first a (review check_4a45af942e52_71 a b).1 ∧
    verified check_4a45af942e52_71.second b (review check_4a45af942e52_71 a b).2 :=
  verified_pair check_4a45af942e52_71 a b
example : tests check_4a45af942e52_71 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十九条（节选）　社区矫正机构、受委托的司法所应当将社区矫正对象的分级管理和考核奖惩情况通知社区矫正对象本人及其监护人；除未成年社区矫正对象外，分级管理和考核奖惩情况应当定期在社区矫正工作场所内公示并接受监督。
义务和义务分句分别核对
-/
def check_510e976a94a3_29 : Rule :=
  ⟨⟨"社区矫正机构、受委托的司法所", .duty, "将社区矫正对象的分级管理和考核奖惩情况通知社区矫正对象本人及其监护人"⟩, ⟨"除未成年社区矫正对象外，分级管理和考核奖惩情况", .duty, "定期在社区矫正工作场所内公示并接受监督"⟩⟩
theorem rule_510e976a94a3_29 (a b : Evidence) :
    verified check_510e976a94a3_29.first a (review check_510e976a94a3_29 a b).1 ∧
    verified check_510e976a94a3_29.second b (review check_510e976a94a3_29 a b).2 :=
  verified_pair check_510e976a94a3_29 a b
example : tests check_510e976a94a3_29 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第十八条（节选）　因涉税财物价格不明、价格有争议或者其他原因需要进行价格认定的，税务机关可以向价格主管部门的价格认定机构提出价格认定请求，价格认定机构应当依法进行价格认定。
选项和义务分句分别核对
-/
def check_9dc624140249_18 : Rule :=
  ⟨⟨"因涉税财物价格不明、价格有争议或者其他原因需要进行价格认定的，税务机关", .option, "向价格主管部门的价格认定机构提出价格认定请求"⟩, ⟨"价格认定机构", .duty, "依法进行价格认定"⟩⟩
theorem rule_9dc624140249_18 (a b : Evidence) :
    verified check_9dc624140249_18.first a (review check_9dc624140249_18 a b).1 ∧
    verified check_9dc624140249_18.second b (review check_9dc624140249_18 a b).2 :=
  verified_pair check_9dc624140249_18 a b
example : tests check_9dc624140249_18 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第二十一条（节选）　建设工程选址，应当避开红色文化保护单位；因特殊情况不能避开的，应当尽可能实施原址保护。
义务和义务分句分别核对
-/
def check_da4d6a09815e_21 : Rule :=
  ⟨⟨"建设工程选址，", .duty, "避开红色文化保护单位"⟩, ⟨"因特殊情况不能避开的，", .duty, "尽可能实施原址保护"⟩⟩
theorem rule_da4d6a09815e_21 (a b : Evidence) :
    verified check_da4d6a09815e_21.first a (review check_da4d6a09815e_21 a b).1 ∧
    verified check_da4d6a09815e_21.second b (review check_da4d6a09815e_21 a b).2 :=
  verified_pair check_da4d6a09815e_21 a b
example : tests check_da4d6a09815e_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第七条（节选）　公民、法人或者其他组织授权境外出版单位出版我国图书、音像制品，双方应当订立出版合同，并可以到省著作权行政管理部门办理合同登记备案手续。
义务和选项分句分别核对
-/
def check_db26ec271489_7 : Rule :=
  ⟨⟨"公民、法人或者其他组织授权境外出版单位出版我国图书、音像制品，双方", .duty, "订立出版合同"⟩, ⟨"并", .option, "到省著作权行政管理部门办理合同登记备案手续"⟩⟩
theorem rule_db26ec271489_7 (a b : Evidence) :
    verified check_db26ec271489_7.first a (review check_db26ec271489_7 a b).1 ∧
    verified check_db26ec271489_7.second b (review check_db26ec271489_7 a b).2 :=
  verified_pair check_db26ec271489_7 a b
example : tests check_db26ec271489_7 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第二十一条（节选）　行政执法监督应当采取日常监督、专项监督、综合检查等方式进行，也可以采取抽查或者暗访等方式对行政执法行为实施监督。
义务和选项分句分别核对
-/
def check_127d0f78f220_21 : Rule :=
  ⟨⟨"行政执法监督", .duty, "采取日常监督、专项监督、综合检查等方式进行"⟩, ⟨"也", .option, "采取抽查或者暗访等方式对行政执法行为实施监督"⟩⟩
theorem rule_127d0f78f220_21 (a b : Evidence) :
    verified check_127d0f78f220_21.first a (review check_127d0f78f220_21 a b).1 ∧
    verified check_127d0f78f220_21.second b (review check_127d0f78f220_21 a b).2 :=
  verified_pair check_127d0f78f220_21 a b
example : tests check_127d0f78f220_21 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第二十九条（节选）　地震安全性评价报告应当送省人民政府地震工作主管部门组织审定；未经审定的，不得提交建设单位使用，不能作为审批抗震设防要求的依据。
义务和禁令分句分别核对
-/
def check_b9015641e74c_29 : Rule :=
  ⟨⟨"地震安全性评价报告", .duty, "送省人民政府地震工作主管部门组织审定"⟩, ⟨"未经审定的，", .ban, "提交建设单位使用，不能作为审批抗震设防要求的依据"⟩⟩
theorem rule_b9015641e74c_29 (a b : Evidence) :
    verified check_b9015641e74c_29.first a (review check_b9015641e74c_29 a b).1 ∧
    verified check_b9015641e74c_29.second b (review check_b9015641e74c_29 a b).2 :=
  verified_pair check_b9015641e74c_29 a b
example : tests check_b9015641e74c_29 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第二十一条（节选）　学校应当按照要求聘任法治副校长，配备受过专业培养或者经过专门培训、能够胜任法治教育任务的教师，可以聘任校外法治辅导员。
义务和选项分句分别核对
-/
def check_0384efc776c0_21 : Rule :=
  ⟨⟨"学校", .duty, "按照要求聘任法治副校长，配备受过专业培养或者经过专门培训、能够胜任法治教育任务的教师"⟩, ⟨"", .option, "聘任校外法治辅导员"⟩⟩
theorem rule_0384efc776c0_21 (a b : Evidence) :
    verified check_0384efc776c0_21.first a (review check_0384efc776c0_21 a b).1 ∧
    verified check_0384efc776c0_21.second b (review check_0384efc776c0_21 a b).2 :=
  verified_pair check_0384efc776c0_21 a b
example : tests check_0384efc776c0_21 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二十条（节选）　食品生产者应当严格按照标准组织生产；其生产的食品，除符合食品安全标准外，还应当符合所标注的产品明示标准。
义务和义务分句分别核对
-/
def check_715ec9a2c2e1_20 : Rule :=
  ⟨⟨"食品生产者", .duty, "严格按照标准组织生产"⟩, ⟨"其生产的食品，除符合食品安全标准外，还", .duty, "符合所标注的产品明示标准"⟩⟩
theorem rule_715ec9a2c2e1_20 (a b : Evidence) :
    verified check_715ec9a2c2e1_20.first a (review check_715ec9a2c2e1_20 a b).1 ∧
    verified check_715ec9a2c2e1_20.second b (review check_715ec9a2c2e1_20 a b).2 :=
  verified_pair check_715ec9a2c2e1_20 a b
example : tests check_715ec9a2c2e1_20 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十三条（节选）　各级人民政府应当在汛期以前组织对防汛责任制落实、度汛工程建设、防汛队伍组织训练、防汛物资储备以及河道清障等进行检查，被检查单位和个人应当予以配合。
义务和义务分句分别核对
-/
def check_cf0311615987_23 : Rule :=
  ⟨⟨"各级人民政府", .duty, "在汛期以前组织对防汛责任制落实、度汛工程建设、防汛队伍组织训练、防汛物资储备以及河道清障等进行检查"⟩, ⟨"被检查单位和个人", .duty, "予以配合"⟩⟩
theorem rule_cf0311615987_23 (a b : Evidence) :
    verified check_cf0311615987_23.first a (review check_cf0311615987_23 a b).1 ∧
    verified check_cf0311615987_23.second b (review check_cf0311615987_23 a b).2 :=
  verified_pair check_cf0311615987_23 a b
example : tests check_cf0311615987_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十七条（节选）　泰山风景名胜区总体规划是风景名胜区保护、开发、建设和管理等各项活动的依据，必须严格执行，任何单位和个人不得擅自改变。
义务和禁令分句分别核对
-/
def check_d05e811d8f05_17 : Rule :=
  ⟨⟨"泰山风景名胜区总体规划是风景名胜区保护、开发、建设和管理等各项活动的依据，", .duty, "严格执行"⟩, ⟨"任何单位和个人", .ban, "擅自改变"⟩⟩
theorem rule_d05e811d8f05_17 (a b : Evidence) :
    verified check_d05e811d8f05_17.first a (review check_d05e811d8f05_17 a b).1 ∧
    verified check_d05e811d8f05_17.second b (review check_d05e811d8f05_17 a b).2 :=
  verified_pair check_d05e811d8f05_17 a b
example : tests check_d05e811d8f05_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
