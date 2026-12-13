import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十六条（节选）　个体工商户和私营企业及其从业人员可以自愿参加各种行业协会、社会团体，任何组织和个人不得干涉。
选项和禁令分句分别核对
-/
def check_0ba4a75d5e8c_16 : Rule :=
  ⟨⟨"个体工商户和私营企业及其从业人员", .option, "自愿参加各种行业协会、社会团体"⟩, ⟨"任何组织和个人", .ban, "干涉"⟩⟩
theorem rule_0ba4a75d5e8c_16 (a b : Evidence) :
    verified check_0ba4a75d5e8c_16.first a (review check_0ba4a75d5e8c_16 a b).1 ∧
    verified check_0ba4a75d5e8c_16.second b (review check_0ba4a75d5e8c_16 a b).2 :=
  verified_pair check_0ba4a75d5e8c_16 a b
example : tests check_0ba4a75d5e8c_16 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十条（节选）　依照本条例第十七条拟定的地方性法规草案稿，起草部门、单位或者提案人可以通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议；涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，应当举行听证会。
选项和义务分句分别核对
-/
def check_97c3cc85b930_20 : Rule :=
  ⟨⟨"依照本条例第十七条拟定的地方性法规草案稿，起草部门、单位或者提案人", .option, "通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议"⟩, ⟨"涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，", .duty, "举行听证会"⟩⟩
theorem rule_97c3cc85b930_20 (a b : Evidence) :
    verified check_97c3cc85b930_20.first a (review check_97c3cc85b930_20 a b).1 ∧
    verified check_97c3cc85b930_20.second b (review check_97c3cc85b930_20 a b).2 :=
  verified_pair check_97c3cc85b930_20 a b
example : tests check_97c3cc85b930_20 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第八条（节选）　工资集体协商双方的协商代表人数应当对等，每方3人至11人，不得相互兼任，并另行确定书记员1名。
义务和禁令分句分别核对
-/
def check_0cffaca70271_8 : Rule :=
  ⟨⟨"工资集体协商双方的协商代表人数", .duty, "对等，每方3人至11人"⟩, ⟨"", .ban, "相互兼任，并另行确定书记员1名"⟩⟩
theorem rule_0cffaca70271_8 (a b : Evidence) :
    verified check_0cffaca70271_8.first a (review check_0cffaca70271_8 a b).1 ∧
    verified check_0cffaca70271_8.second b (review check_0cffaca70271_8 a b).2 :=
  verified_pair check_0cffaca70271_8 a b
example : tests check_0cffaca70271_8 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第二十一条（节选）　省人民政府应当研究制定口岸发展扶持政策，有关州（市）、县（市、区）人民政府应当认真落实国家和本省扶持政策并研究制定相关配套措施，细化涉及口岸发展的产业、财政、土地、金融和人才等政策。
义务和义务分句分别核对
-/
def check_0d599cdc0152_21 : Rule :=
  ⟨⟨"省人民政府", .duty, "研究制定口岸发展扶持政策"⟩, ⟨"有关州（市）、县（市、区）人民政府", .duty, "认真落实国家和本省扶持政策并研究制定相关配套措施，细化涉及口岸发展的产业、财政、土地、金融和人才等政策"⟩⟩
theorem rule_0d599cdc0152_21 (a b : Evidence) :
    verified check_0d599cdc0152_21.first a (review check_0d599cdc0152_21 a b).1 ∧
    verified check_0d599cdc0152_21.second b (review check_0d599cdc0152_21 a b).2 :=
  verified_pair check_0d599cdc0152_21 a b
example : tests check_0d599cdc0152_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第五十三条（节选）　制定机关应当在每年一月底前将上一年度制定、修改和废止文件的发文目录报送接受规范性文件备案的人民代表大会常务委员会，备案审查工作机构应当开展督促检查。
义务和义务分句分别核对
-/
def check_82e591382a37_53 : Rule :=
  ⟨⟨"制定机关", .duty, "在每年一月底前将上一年度制定、修改和废止文件的发文目录报送接受规范性文件备案的人民代表大会常务委员会"⟩, ⟨"备案审查工作机构", .duty, "开展督促检查"⟩⟩
theorem rule_82e591382a37_53 (a b : Evidence) :
    verified check_82e591382a37_53.first a (review check_82e591382a37_53 a b).1 ∧
    verified check_82e591382a37_53.second b (review check_82e591382a37_53 a b).2 :=
  verified_pair check_82e591382a37_53 a b
example : tests check_82e591382a37_53 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第十三条（节选）　经依法批准的国土空间规划应当严格执行，任何部门和个人不得擅自修改。
义务和禁令分句分别核对
-/
def check_05f6355fd45e_13 : Rule :=
  ⟨⟨"经依法批准的国土空间规划", .duty, "严格执行"⟩, ⟨"任何部门和个人", .ban, "擅自修改"⟩⟩
theorem rule_05f6355fd45e_13 (a b : Evidence) :
    verified check_05f6355fd45e_13.first a (review check_05f6355fd45e_13 a b).1 ∧
    verified check_05f6355fd45e_13.second b (review check_05f6355fd45e_13 a b).2 :=
  verified_pair check_05f6355fd45e_13 a b
example : tests check_05f6355fd45e_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，实行政府主导、部门协同、突出重点、综合施策的工作机制；应当坚持风险管控，保障农产品质量安全、人居环境安全，推动土壤资源永续利用。
义务和义务分句分别核对
-/
def check_ab2f3d2a2ddd_3 : Rule :=
  ⟨⟨"土壤污染防治", .duty, "坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，实行政府主导、部门协同、突出重点、综合施策的工作机制"⟩, ⟨"", .duty, "坚持风险管控，保障农产品质量安全、人居环境安全，推动土壤资源永续利用"⟩⟩
theorem rule_ab2f3d2a2ddd_3 (a b : Evidence) :
    verified check_ab2f3d2a2ddd_3.first a (review check_ab2f3d2a2ddd_3 a b).1 ∧
    verified check_ab2f3d2a2ddd_3.second b (review check_ab2f3d2a2ddd_3 a b).2 :=
  verified_pair check_ab2f3d2a2ddd_3 a b
example : tests check_ab2f3d2a2ddd_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第二十二条（节选）　营业性歌舞娱乐场所、互联网上网服务营业场所、酒吧等不适宜未成年人活动的场所不得允许未成年人进入，经营者应当在显著位置设置未成年人禁入标志。
禁令和义务分句分别核对
-/
def check_56303d26da9f_22 : Rule :=
  ⟨⟨"营业性歌舞娱乐场所、互联网上网服务营业场所、酒吧等不适宜未成年人活动的场所", .ban, "允许未成年人进入"⟩, ⟨"经营者", .duty, "在显著位置设置未成年人禁入标志"⟩⟩
theorem rule_56303d26da9f_22 (a b : Evidence) :
    verified check_56303d26da9f_22.first a (review check_56303d26da9f_22 a b).1 ∧
    verified check_56303d26da9f_22.second b (review check_56303d26da9f_22 a b).2 :=
  verified_pair check_56303d26da9f_22 a b
example : tests check_56303d26da9f_22 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第三十七条（节选）　经鉴定需要加固而未加固的建（构）筑物，应当在县级以上建设行政主管部门确定的限期内采取必要的抗震加固措施；未加固前应当限制使用。
义务和义务分句分别核对
-/
def check_6f45621a6835_37 : Rule :=
  ⟨⟨"经鉴定需要加固而未加固的建（构）筑物，", .duty, "在县级以上建设行政主管部门确定的限期内采取必要的抗震加固措施"⟩, ⟨"未加固前", .duty, "限制使用"⟩⟩
theorem rule_6f45621a6835_37 (a b : Evidence) :
    verified check_6f45621a6835_37.first a (review check_6f45621a6835_37 a b).1 ∧
    verified check_6f45621a6835_37.second b (review check_6f45621a6835_37 a b).2 :=
  verified_pair check_6f45621a6835_37 a b
example : tests check_6f45621a6835_37 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十二条（节选）　招标单位不得与投标单位串通，妨碍公平竞争，不得要求投标单位垫支工程款。
禁令和禁令分句分别核对
-/
def check_573adf6dec53_12 : Rule :=
  ⟨⟨"招标单位", .ban, "与投标单位串通，妨碍公平竞争"⟩, ⟨"", .ban, "要求投标单位垫支工程款"⟩⟩
theorem rule_573adf6dec53_12 (a b : Evidence) :
    verified check_573adf6dec53_12.first a (review check_573adf6dec53_12 a b).1 ∧
    verified check_573adf6dec53_12.second b (review check_573adf6dec53_12 a b).2 :=
  verified_pair check_573adf6dec53_12 a b
example : tests check_573adf6dec53_12 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第十七条（节选）　施工单位应当按照本条例规定编制施工图预算、结算，不得擅自提高或者降低定额标准，并按照施工图要求和施工技术标准进行施工。
义务和禁令分句分别核对
-/
def check_1822cd00a144_17 : Rule :=
  ⟨⟨"施工单位", .duty, "按照本条例规定编制施工图预算、结算"⟩, ⟨"", .ban, "擅自提高或者降低定额标准，并按照施工图要求和施工技术标准进行施工"⟩⟩
theorem rule_1822cd00a144_17 (a b : Evidence) :
    verified check_1822cd00a144_17.first a (review check_1822cd00a144_17 a b).1 ∧
    verified check_1822cd00a144_17.second b (review check_1822cd00a144_17 a b).2 :=
  verified_pair check_1822cd00a144_17 a b
example : tests check_1822cd00a144_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十七条（节选）　经批准入湖的船舶应当服从水上交通安全管理，配备救生等安全设备，严禁超载。
义务和禁令分句分别核对
-/
def check_825220ef7a38_27 : Rule :=
  ⟨⟨"经批准入湖的船舶", .duty, "服从水上交通安全管理，配备救生等安全设备"⟩, ⟨"", .ban, "超载"⟩⟩
theorem rule_825220ef7a38_27 (a b : Evidence) :
    verified check_825220ef7a38_27.first a (review check_825220ef7a38_27 a b).1 ∧
    verified check_825220ef7a38_27.second b (review check_825220ef7a38_27 a b).2 :=
  verified_pair check_825220ef7a38_27 a b
example : tests check_825220ef7a38_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十三条（节选）　林地权属争议解决前，任何一方不得流转林地，不得破坏林地及其附着物。
禁令和禁令分句分别核对
-/
def check_728fa0ad8392_23 : Rule :=
  ⟨⟨"林地权属争议解决前，任何一方", .ban, "流转林地"⟩, ⟨"", .ban, "破坏林地及其附着物"⟩⟩
theorem rule_728fa0ad8392_23 (a b : Evidence) :
    verified check_728fa0ad8392_23.first a (review check_728fa0ad8392_23 a b).1 ∧
    verified check_728fa0ad8392_23.second b (review check_728fa0ad8392_23 a b).2 :=
  verified_pair check_728fa0ad8392_23 a b
example : tests check_728fa0ad8392_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第二十二条（节选）　水文机构应当按照国家行业标准和水文技术规范加强对专用水文测站和从事水文活动的其他单位的指导和监督，专用水文测站和从事水文活动的其他单位应当予以配合。
义务和义务分句分别核对
-/
def check_233b9ca539c8_22 : Rule :=
  ⟨⟨"水文机构", .duty, "按照国家行业标准和水文技术规范加强对专用水文测站和从事水文活动的其他单位的指导和监督"⟩, ⟨"专用水文测站和从事水文活动的其他单位", .duty, "予以配合"⟩⟩
theorem rule_233b9ca539c8_22 (a b : Evidence) :
    verified check_233b9ca539c8_22.first a (review check_233b9ca539c8_22 a b).1 ∧
    verified check_233b9ca539c8_22.second b (review check_233b9ca539c8_22 a b).2 :=
  verified_pair check_233b9ca539c8_22 a b
example : tests check_233b9ca539c8_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第二十一条（节选）　法律援助机构核查申请人的经济困难状况，可以通过信息共享查询、实地核查或者申请人诚信承诺等方式，有关部门、单位、村（居）民委员会和个人应当予以配合。
选项和义务分句分别核对
-/
def check_88ed7bdd31cf_21 : Rule :=
  ⟨⟨"法律援助机构核查申请人的经济困难状况，", .option, "通过信息共享查询、实地核查或者申请人诚信承诺等方式"⟩, ⟨"有关部门、单位、村（居）民委员会和个人", .duty, "予以配合"⟩⟩
theorem rule_88ed7bdd31cf_21 (a b : Evidence) :
    verified check_88ed7bdd31cf_21.first a (review check_88ed7bdd31cf_21 a b).1 ∧
    verified check_88ed7bdd31cf_21.second b (review check_88ed7bdd31cf_21 a b).2 :=
  verified_pair check_88ed7bdd31cf_21 a b
example : tests check_88ed7bdd31cf_21 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第四条（节选）　推行清洁生产应当坚持政府引导、企业实施、政策扶持、市场运作、公众参与、持续开展、依法监督的原则，应当与发展循环经济、调整经济结构、促进企业技术进步和强化环境监督管理相结合。
义务和义务分句分别核对
-/
def check_a63e96a1814e_4 : Rule :=
  ⟨⟨"推行清洁生产", .duty, "坚持政府引导、企业实施、政策扶持、市场运作、公众参与、持续开展、依法监督的原则"⟩, ⟨"", .duty, "与发展循环经济、调整经济结构、促进企业技术进步和强化环境监督管理相结合"⟩⟩
theorem rule_a63e96a1814e_4 (a b : Evidence) :
    verified check_a63e96a1814e_4.first a (review check_a63e96a1814e_4 a b).1 ∧
    verified check_a63e96a1814e_4.second b (review check_a63e96a1814e_4 a b).2 :=
  verified_pair check_a63e96a1814e_4 a b
example : tests check_a63e96a1814e_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十条（节选）　滇池最外层面山区域严格控制开发建设活动，不得破坏生态自然景观，严禁连片房地产开发。
禁令和禁令分句分别核对
-/
def check_d6c95ee6fdca_30 : Rule :=
  ⟨⟨"滇池最外层面山区域严格控制开发建设活动，", .ban, "破坏生态自然景观"⟩, ⟨"", .ban, "连片房地产开发"⟩⟩
theorem rule_d6c95ee6fdca_30 (a b : Evidence) :
    verified check_d6c95ee6fdca_30.first a (review check_d6c95ee6fdca_30 a b).1 ∧
    verified check_d6c95ee6fdca_30.second b (review check_d6c95ee6fdca_30 a b).2 :=
  verified_pair check_d6c95ee6fdca_30 a b
example : tests check_d6c95ee6fdca_30 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第三十九条（节选）　补水工程设施产权单位应当按照管理范围依法设置固定界标、绘制界图，任何单位和个人不得侵占或者破坏。
义务和禁令分句分别核对
-/
def check_2acda9c27ecf_39 : Rule :=
  ⟨⟨"补水工程设施产权单位", .duty, "按照管理范围依法设置固定界标、绘制界图"⟩, ⟨"任何单位和个人", .ban, "侵占或者破坏"⟩⟩
theorem rule_2acda9c27ecf_39 (a b : Evidence) :
    verified check_2acda9c27ecf_39.first a (review check_2acda9c27ecf_39 a b).1 ∧
    verified check_2acda9c27ecf_39.second b (review check_2acda9c27ecf_39 a b).2 :=
  verified_pair check_2acda9c27ecf_39 a b
example : tests check_2acda9c27ecf_39 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第三条（节选）　在制定矿产资源规划时，对可以由民族自治地方开发利用的矿产资源，应当优先安排民族自治地方合理开发利用。
选项和义务分句分别核对
-/
def check_6f9021159113_3 : Rule :=
  ⟨⟨"在制定矿产资源规划时，对", .option, "由民族自治地方开发利用的矿产资源"⟩, ⟨"", .duty, "优先安排民族自治地方合理开发利用"⟩⟩
theorem rule_6f9021159113_3 (a b : Evidence) :
    verified check_6f9021159113_3.first a (review check_6f9021159113_3 a b).1 ∧
    verified check_6f9021159113_3.second b (review check_6f9021159113_3 a b).2 :=
  verified_pair check_6f9021159113_3 a b
example : tests check_6f9021159113_3 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三十五条（节选）　各级财政用于科学技术经费的增长幅度，应当高于同级财政经常性收入的增长幅度；全省科学技术研究开发经费占国内生产总值的比例应当随着社会经济发展逐步提高。
义务和义务分句分别核对
-/
def check_44be6c3b5df0_35 : Rule :=
  ⟨⟨"各级财政用于科学技术经费的增长幅度，", .duty, "高于同级财政经常性收入的增长幅度"⟩, ⟨"全省科学技术研究开发经费占国内生产总值的比例", .duty, "随着社会经济发展逐步提高"⟩⟩
theorem rule_44be6c3b5df0_35 (a b : Evidence) :
    verified check_44be6c3b5df0_35.first a (review check_44be6c3b5df0_35 a b).1 ∧
    verified check_44be6c3b5df0_35.second b (review check_44be6c3b5df0_35 a b).2 :=
  verified_pair check_44be6c3b5df0_35 a b
example : tests check_44be6c3b5df0_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十九条（节选）　经营性公共场所的服务人员，应当每半年进行一次艾滋病检测；经营者不得安排未经艾滋病检测和未取得健康合格证明的人员直接为顾客服务。
义务和禁令分句分别核对
-/
def check_e18947a3f914_29 : Rule :=
  ⟨⟨"经营性公共场所的服务人员，", .duty, "每半年进行一次艾滋病检测"⟩, ⟨"经营者", .ban, "安排未经艾滋病检测和未取得健康合格证明的人员直接为顾客服务"⟩⟩
theorem rule_e18947a3f914_29 (a b : Evidence) :
    verified check_e18947a3f914_29.first a (review check_e18947a3f914_29 a b).1 ∧
    verified check_e18947a3f914_29.second b (review check_e18947a3f914_29 a b).2 :=
  verified_pair check_e18947a3f914_29 a b
example : tests check_e18947a3f914_29 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十五条（节选）　培育花卉新品种的单位和个人，可以依照《中华人民共和国植物新品种保护条例》向国务院农业、林业行政主管部门申请品种权，也可以依照《云南省园艺植物新品种注册保护条例》的有关规定，申请花卉新品种注册登记。
选项和选项分句分别核对
-/
def check_a9c82b6ba4c4_25 : Rule :=
  ⟨⟨"培育花卉新品种的单位和个人，", .option, "依照《中华人民共和国植物新品种保护条例》向国务院农业、林业行政主管部门申请品种权"⟩, ⟨"也", .option, "依照《云南省园艺植物新品种注册保护条例》的有关规定，申请花卉新品种注册登记"⟩⟩
theorem rule_a9c82b6ba4c4_25 (a b : Evidence) :
    verified check_a9c82b6ba4c4_25.first a (review check_a9c82b6ba4c4_25 a b).1 ∧
    verified check_a9c82b6ba4c4_25.second b (review check_a9c82b6ba4c4_25 a b).2 :=
  verified_pair check_a9c82b6ba4c4_25 a b
example : tests check_a9c82b6ba4c4_25 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第十四条（节选）　入湖河道管控范围内，影响防洪的建（构）筑物、设施，应当依法拆除或者采取措施消除行洪影响；其他建（构）筑物、设施由入湖河道所在地州（市）人民政府根据入湖河道水质、生态环境保护需要组织排查整治，确有必要退出的，应当采取措施逐步退出。
义务和义务分句分别核对
-/
def check_4579c6346962_14 : Rule :=
  ⟨⟨"入湖河道管控范围内，影响防洪的建（构）筑物、设施，", .duty, "依法拆除或者采取措施消除行洪影响"⟩, ⟨"其他建（构）筑物、设施由入湖河道所在地州（市）人民政府根据入湖河道水质、生态环境保护需要组织排查整治，确有必要退出的，", .duty, "采取措施逐步退出"⟩⟩
theorem rule_4579c6346962_14 (a b : Evidence) :
    verified check_4579c6346962_14.first a (review check_4579c6346962_14 a b).1 ∧
    verified check_4579c6346962_14.second b (review check_4579c6346962_14 a b).2 :=
  verified_pair check_4579c6346962_14 a b
example : tests check_4579c6346962_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二十五条（节选）　绿色发展区严格管控建设用地总规模，推动土地集约高效利用，严禁审批高污染、高耗水、高耗能项目，现有高污染、高耗水、高耗能企业应当有计划地全部迁出阳宗海流域。
禁令和义务分句分别核对
-/
def check_a6c1c93fcfac_25 : Rule :=
  ⟨⟨"绿色发展区严格管控建设用地总规模，推动土地集约高效利用，", .ban, "审批高污染、高耗水、高耗能项目"⟩, ⟨"现有高污染、高耗水、高耗能企业", .duty, "有计划地全部迁出阳宗海流域"⟩⟩
theorem rule_a6c1c93fcfac_25 (a b : Evidence) :
    verified check_a6c1c93fcfac_25.first a (review check_a6c1c93fcfac_25 a b).1 ∧
    verified check_a6c1c93fcfac_25.second b (review check_a6c1c93fcfac_25 a b).2 :=
  verified_pair check_a6c1c93fcfac_25 a b
example : tests check_a6c1c93fcfac_25 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第四条（节选）　涉及非物质文化遗产项目有关的管理、开发、利用、经营等活动，应当尊重非物质文化遗产的形式和内涵，禁止以歪曲、贬损等方式使用非物质文化遗产。
义务和禁令分句分别核对
-/
def check_f5ea3bef7e3b_4 : Rule :=
  ⟨⟨"涉及非物质文化遗产项目有关的管理、开发、利用、经营等活动，", .duty, "尊重非物质文化遗产的形式和内涵"⟩, ⟨"", .ban, "以歪曲、贬损等方式使用非物质文化遗产"⟩⟩
theorem rule_f5ea3bef7e3b_4 (a b : Evidence) :
    verified check_f5ea3bef7e3b_4.first a (review check_f5ea3bef7e3b_4 a b).1 ∧
    verified check_f5ea3bef7e3b_4.second b (review check_f5ea3bef7e3b_4 a b).2 :=
  verified_pair check_f5ea3bef7e3b_4 a b
example : tests check_f5ea3bef7e3b_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
