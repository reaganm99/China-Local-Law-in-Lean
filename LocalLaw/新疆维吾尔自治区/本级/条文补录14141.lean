import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十七条（节选）　经开区应当建立完善符合政策规定和发展实际的薪酬政策体系和考核激励机制，创新选人用人机制，建立实施聘用制、雇员制等多种机制并行的人事管理制度，可以实行特职特聘、特岗特薪。
义务和选项分句分别核对
-/
def check_97bf0be8645e_17 : Rule :=
  ⟨⟨"经开区", .duty, "建立完善符合政策规定和发展实际的薪酬政策体系和考核激励机制，创新选人用人机制，建立实施聘用制、雇员制等多种机制并行的人事管理制度"⟩, ⟨"", .option, "实行特职特聘、特岗特薪"⟩⟩
theorem rule_97bf0be8645e_17 (a b : Evidence) :
    verified check_97bf0be8645e_17.first a (review check_97bf0be8645e_17 a b).1 ∧
    verified check_97bf0be8645e_17.second b (review check_97bf0be8645e_17 a b).2 :=
  verified_pair check_97bf0be8645e_17 a b
example : tests check_97bf0be8645e_17 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当加强专利运用工作，支持符合国家和自治区产业政策的专利技术的实施；对自主研发的专利技术产业化项目，应当给予专项资金扶持。
义务和义务分句分别核对
-/
def check_eed0a35e25bf_15 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .duty, "加强专利运用工作，支持符合国家和自治区产业政策的专利技术的实施"⟩, ⟨"对自主研发的专利技术产业化项目，", .duty, "给予专项资金扶持"⟩⟩
theorem rule_eed0a35e25bf_15 (a b : Evidence) :
    verified check_eed0a35e25bf_15.first a (review check_eed0a35e25bf_15 a b).1 ∧
    verified check_eed0a35e25bf_15.second b (review check_eed0a35e25bf_15 a b).2 :=
  verified_pair check_eed0a35e25bf_15 a b
example : tests check_eed0a35e25bf_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十一条（节选）　承办单位应当按照应公开尽公开的原则，利用本单位门户网站等媒体平台，主动公开涉及公共利益、公众权益、社会关切以及需要社会广泛知晓的代表建议的答复内容；同时还应当公开本单位办理代表建议的总体工作情况以及吸收采纳代表建议的情况。
义务和义务分句分别核对
-/
def check_2f7eb99c2b52_21 : Rule :=
  ⟨⟨"承办单位", .duty, "按照应公开尽公开的原则，利用本单位门户网站等媒体平台，主动公开涉及公共利益、公众权益、社会关切以及需要社会广泛知晓的代表建议的答复内容"⟩, ⟨"同时还", .duty, "公开本单位办理代表建议的总体工作情况以及吸收采纳代表建议的情况"⟩⟩
theorem rule_2f7eb99c2b52_21 (a b : Evidence) :
    verified check_2f7eb99c2b52_21.first a (review check_2f7eb99c2b52_21 a b).1 ∧
    verified check_2f7eb99c2b52_21.second b (review check_2f7eb99c2b52_21 a b).2 :=
  verified_pair check_2f7eb99c2b52_21 a b
example : tests check_2f7eb99c2b52_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十条（节选）　常委会组成人员应当对提前送达的会议材料，应当认真阅读并调查研究，准备书面审议意见。
义务和义务分句分别核对
-/
def check_d9ce1acfd9b9_10 : Rule :=
  ⟨⟨"常委会组成人员", .duty, "对提前送达的会议材料"⟩, ⟨"", .duty, "认真阅读并调查研究，准备书面审议意见"⟩⟩
theorem rule_d9ce1acfd9b9_10 (a b : Evidence) :
    verified check_d9ce1acfd9b9_10.first a (review check_d9ce1acfd9b9_10 a b).1 ∧
    verified check_d9ce1acfd9b9_10.second b (review check_d9ce1acfd9b9_10 a b).2 :=
  verified_pair check_d9ce1acfd9b9_10 a b
example : tests check_d9ce1acfd9b9_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三条（节选）　人民调解委员会调解民间纠纷应当坚持依法合理、自愿平等、公平公正、及时便民，尊重当事人的权利，不得因调解阻止当事人通过仲裁、行政、司法等途径维护自己的权利。
义务和禁令分句分别核对
-/
def check_9d83558788e6_3 : Rule :=
  ⟨⟨"人民调解委员会调解民间纠纷", .duty, "坚持依法合理、自愿平等、公平公正、及时便民，尊重当事人的权利"⟩, ⟨"", .ban, "因调解阻止当事人通过仲裁、行政、司法等途径维护自己的权利"⟩⟩
theorem rule_9d83558788e6_3 (a b : Evidence) :
    verified check_9d83558788e6_3.first a (review check_9d83558788e6_3 a b).1 ∧
    verified check_9d83558788e6_3.second b (review check_9d83558788e6_3 a b).2 :=
  verified_pair check_9d83558788e6_3 a b
example : tests check_9d83558788e6_3 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十一条（节选）　监理单位不得与建设单位或者施工单位串通，弄虚作假，降低工程质量；不得指定建筑材料、设备设施、建筑构配件的生产、供应单位。
禁令和禁令分句分别核对
-/
def check_296239ff5565_31 : Rule :=
  ⟨⟨"监理单位", .ban, "与建设单位或者施工单位串通，弄虚作假，降低工程质量"⟩, ⟨"", .ban, "指定建筑材料、设备设施、建筑构配件的生产、供应单位"⟩⟩
theorem rule_296239ff5565_31 (a b : Evidence) :
    verified check_296239ff5565_31.first a (review check_296239ff5565_31 a b).1 ∧
    verified check_296239ff5565_31.second b (review check_296239ff5565_31 a b).2 :=
  verified_pair check_296239ff5565_31 a b
example : tests check_296239ff5565_31 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四十条（节选）　交通运输主管部门应当建立工程质量信用评价体系，对公路建设工程从业单位和从业人员的信用进行评价；评价结果应当向社会公开。
义务和义务分句分别核对
-/
def check_296239ff5565_40 : Rule :=
  ⟨⟨"交通运输主管部门", .duty, "建立工程质量信用评价体系，对公路建设工程从业单位和从业人员的信用进行评价"⟩, ⟨"评价结果", .duty, "向社会公开"⟩⟩
theorem rule_296239ff5565_40 (a b : Evidence) :
    verified check_296239ff5565_40.first a (review check_296239ff5565_40 a b).1 ∧
    verified check_296239ff5565_40.second b (review check_296239ff5565_40 a b).2 :=
  verified_pair check_296239ff5565_40 a b
example : tests check_296239ff5565_40 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十二条（节选）　去极端化应当坚持正确的政治方向和舆论导向，弘扬主旋律，传播正能量；加强意识形态领域反渗透、反分裂斗争，禁止利用各种媒介宣扬极端化，扰乱社会秩序。
义务和禁令分句分别核对
-/
def check_5d58f533b518_12 : Rule :=
  ⟨⟨"去极端化", .duty, "坚持正确的政治方向和舆论导向，弘扬主旋律，传播正能量"⟩, ⟨"加强意识形态领域反渗透、反分裂斗争，", .ban, "利用各种媒介宣扬极端化，扰乱社会秩序"⟩⟩
theorem rule_5d58f533b518_12 (a b : Evidence) :
    verified check_5d58f533b518_12.first a (review check_5d58f533b518_12 a b).1 ∧
    verified check_5d58f533b518_12.second b (review check_5d58f533b518_12 a b).2 :=
  verified_pair check_5d58f533b518_12 a b
example : tests check_5d58f533b518_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十四条（节选）　申请设立具有独立法人资格的司法鉴定机构，除应当提交本条例第十三条规定的申请材料外，还应当提交司法鉴定机构章程，按照司法鉴定机构名称管理的有关规定向司法行政机关报核其机构名称。
义务和义务分句分别核对
-/
def check_4a59f2d6ac94_14 : Rule :=
  ⟨⟨"申请设立具有独立法人资格的司法鉴定机构，除", .duty, "提交本条例第十三条规定的申请材料外"⟩, ⟨"还", .duty, "提交司法鉴定机构章程，按照司法鉴定机构名称管理的有关规定向司法行政机关报核其机构名称"⟩⟩
theorem rule_4a59f2d6ac94_14 (a b : Evidence) :
    verified check_4a59f2d6ac94_14.first a (review check_4a59f2d6ac94_14 a b).1 ∧
    verified check_4a59f2d6ac94_14.second b (review check_4a59f2d6ac94_14 a b).2 :=
  verified_pair check_4a59f2d6ac94_14 a b
example : tests check_4a59f2d6ac94_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十三条（节选）　人大常委会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督和指导，可以通过听取和审议备案审查工作情况报告、开展执法检查等方式，推动有关方面提高规范性文件的制定水平和质量。
义务和选项分句分别核对
-/
def check_b10fe4d451d5_53 : Rule :=
  ⟨⟨"人大常委会", .duty, "加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督和指导"⟩, ⟨"", .option, "通过听取和审议备案审查工作情况报告、开展执法检查等方式，推动有关方面提高规范性文件的制定水平和质量"⟩⟩
theorem rule_b10fe4d451d5_53 (a b : Evidence) :
    verified check_b10fe4d451d5_53.first a (review check_b10fe4d451d5_53 a b).1 ∧
    verified check_b10fe4d451d5_53.second b (review check_b10fe4d451d5_53 a b).2 :=
  verified_pair check_b10fe4d451d5_53 a b
example : tests check_b10fe4d451d5_53 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十四条（节选）　在交河故城遗址建设控制地带进行的建设工程必须贯彻文物保护工作方针，确保交河故城遗址安全，不得影响其历史风貌和自然环境。
义务和禁令分句分别核对
-/
def check_06d78f834f30_14 : Rule :=
  ⟨⟨"在交河故城遗址建设控制地带进行的建设工程", .duty, "贯彻文物保护工作方针，确保交河故城遗址安全"⟩, ⟨"", .ban, "影响其历史风貌和自然环境"⟩⟩
theorem rule_06d78f834f30_14 (a b : Evidence) :
    verified check_06d78f834f30_14.first a (review check_06d78f834f30_14 a b).1 ∧
    verified check_06d78f834f30_14.second b (review check_06d78f834f30_14 a b).2 :=
  verified_pair check_06d78f834f30_14 a b
example : tests check_06d78f834f30_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十一条（节选）　市场开办者不得利用其开办者的身份限制市场内的商品经营者从事正当的经营活动；不得与其他经营者串通、联合或者采用其他不正当手段，限制正当竞争。
禁令和禁令分句分别核对
-/
def check_d1a373923578_21 : Rule :=
  ⟨⟨"市场开办者", .ban, "利用其开办者的身份限制市场内的商品经营者从事正当的经营活动"⟩, ⟨"", .ban, "与其他经营者串通、联合或者采用其他不正当手段，限制正当竞争"⟩⟩
theorem rule_d1a373923578_21 (a b : Evidence) :
    verified check_d1a373923578_21.first a (review check_d1a373923578_21 a b).1 ∧
    verified check_d1a373923578_21.second b (review check_d1a373923578_21 a b).2 :=
  verified_pair check_d1a373923578_21 a b
example : tests check_d1a373923578_21 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十四条（节选）　经营者应当遵守法律、法规和市场内各项管理制度，按照约定的地点或者区域经营，不得随意摆摊设点，占道经营。
义务和禁令分句分别核对
-/
def check_d1a373923578_24 : Rule :=
  ⟨⟨"经营者", .duty, "遵守法律、法规和市场内各项管理制度，按照约定的地点或者区域经营"⟩, ⟨"", .ban, "随意摆摊设点，占道经营"⟩⟩
theorem rule_d1a373923578_24 (a b : Evidence) :
    verified check_d1a373923578_24.first a (review check_d1a373923578_24 a b).1 ∧
    verified check_d1a373923578_24.second b (review check_d1a373923578_24 a b).2 :=
  verified_pair check_d1a373923578_24 a b
example : tests check_d1a373923578_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十条（节选）　登记机构应当按照本条例规定的登记条件，制作示范文本，并予以公布；不得增设登记条件。
义务和禁令分句分别核对
-/
def check_9305dbd0e8f0_10 : Rule :=
  ⟨⟨"登记机构", .duty, "按照本条例规定的登记条件，制作示范文本，并予以公布"⟩, ⟨"", .ban, "增设登记条件"⟩⟩
theorem rule_9305dbd0e8f0_10 (a b : Evidence) :
    verified check_9305dbd0e8f0_10.first a (review check_9305dbd0e8f0_10 a b).1 ∧
    verified check_9305dbd0e8f0_10.second b (review check_9305dbd0e8f0_10 a b).2 :=
  verified_pair check_9305dbd0e8f0_10 a b
example : tests check_9305dbd0e8f0_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十七条（节选）　禁止擅自关闭、闲置或者拆除生活垃圾处理设施、场所；确有必要关闭、闲置或者拆除的，应当依法核准，并采取措施防治环境污染。
禁令和义务分句分别核对
-/
def check_75d4392dc205_17 : Rule :=
  ⟨⟨"", .ban, "擅自关闭、闲置或者拆除生活垃圾处理设施、场所"⟩, ⟨"确有必要关闭、闲置或者拆除的，", .duty, "依法核准，并采取措施防治环境污染"⟩⟩
theorem rule_75d4392dc205_17 (a b : Evidence) :
    verified check_75d4392dc205_17.first a (review check_75d4392dc205_17 a b).1 ∧
    verified check_75d4392dc205_17.second b (review check_75d4392dc205_17 a b).2 :=
  verified_pair check_75d4392dc205_17 a b
example : tests check_75d4392dc205_17 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十九条（节选）　运输、处置建筑垃圾，应当经工程所在地的县（市、区）人民政府确定的监督管理部门同意，按照规定的运输时间、路线和要求清运到指定的场所处理；在场地内堆存的，应当有效覆盖。
义务和义务分句分别核对
-/
def check_651d17aa03ad_39 : Rule :=
  ⟨⟨"运输、处置建筑垃圾，", .duty, "经工程所在地的县（市、区）人民政府确定的监督管理部门同意，按照规定的运输时间、路线和要求清运到指定的场所处理"⟩, ⟨"在场地内堆存的，", .duty, "有效覆盖"⟩⟩
theorem rule_651d17aa03ad_39 (a b : Evidence) :
    verified check_651d17aa03ad_39.first a (review check_651d17aa03ad_39 a b).1 ∧
    verified check_651d17aa03ad_39.second b (review check_651d17aa03ad_39 a b).2 :=
  verified_pair check_651d17aa03ad_39 a b
example : tests check_651d17aa03ad_39 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十条（节选）　城市建成区内的施工工地，禁止现场搅拌混凝土；施工现场设置砂浆搅拌机的，应当配备降尘防尘装置。
禁令和义务分句分别核对
-/
def check_651d17aa03ad_40 : Rule :=
  ⟨⟨"城市建成区内的施工工地，", .ban, "现场搅拌混凝土"⟩, ⟨"施工现场设置砂浆搅拌机的，", .duty, "配备降尘防尘装置"⟩⟩
theorem rule_651d17aa03ad_40 (a b : Evidence) :
    verified check_651d17aa03ad_40.first a (review check_651d17aa03ad_40 a b).1 ∧
    verified check_651d17aa03ad_40.second b (review check_651d17aa03ad_40 a b).2 :=
  verified_pair check_651d17aa03ad_40 a b
example : tests check_651d17aa03ad_40 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十条（节选）　重点区域内的州、市（地）、县（市、区）人民政府（行政公署）、兵团所属师、团应当制定采暖季重点行业企业错峰生产计划，纳入错峰生产的企业应当按照要求，制定并实施错峰或者降低生产负荷计划。
义务和义务分句分别核对
-/
def check_651d17aa03ad_60 : Rule :=
  ⟨⟨"重点区域内的州、市（地）、县（市、区）人民政府（行政公署）、兵团所属师、团", .duty, "制定采暖季重点行业企业错峰生产计划"⟩, ⟨"纳入错峰生产的企业", .duty, "按照要求，制定并实施错峰或者降低生产负荷计划"⟩⟩
theorem rule_651d17aa03ad_60 (a b : Evidence) :
    verified check_651d17aa03ad_60.first a (review check_651d17aa03ad_60 a b).1 ∧
    verified check_651d17aa03ad_60.second b (review check_651d17aa03ad_60 a b).2 :=
  verified_pair check_651d17aa03ad_60 a b
example : tests check_651d17aa03ad_60 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十七条（节选）　任何组织或者个人不得利用宗教活动或者借宗教名义干涉正常生产经营活动，文化娱乐活动，以及婚礼、葬礼等民族风俗和生活习惯，不得对未经依法登记的婚姻举行宗教仪式。
禁令和禁令分句分别核对
-/
def check_bffa01816302_47 : Rule :=
  ⟨⟨"任何组织或者个人", .ban, "利用宗教活动或者借宗教名义干涉正常生产经营活动，文化娱乐活动，以及婚礼、葬礼等民族风俗和生活习惯"⟩, ⟨"", .ban, "对未经依法登记的婚姻举行宗教仪式"⟩⟩
theorem rule_bffa01816302_47 (a b : Evidence) :
    verified check_bffa01816302_47.first a (review check_bffa01816302_47 a b).1 ∧
    verified check_bffa01816302_47.second b (review check_bffa01816302_47 a b).2 :=
  verified_pair check_bffa01816302_47 a b
example : tests check_bffa01816302_47 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十二条（节选）　农民专业合作社成员账户除应当记载该成员的出资额、量化为该成员的公积金份额、该成员与本社的交易量（额）外，还应当记载该成员与本社的所有业务交易、盈余返还份额、国家财政直接补助、社会捐赠形成的财产。
义务和义务分句分别核对
-/
def check_1bb28c7ffae0_12 : Rule :=
  ⟨⟨"农民专业合作社成员账户除", .duty, "记载该成员的出资额、量化为该成员的公积金份额、该成员与本社的交易量（额）外"⟩, ⟨"还", .duty, "记载该成员与本社的所有业务交易、盈余返还份额、国家财政直接补助、社会捐赠形成的财产"⟩⟩
theorem rule_1bb28c7ffae0_12 (a b : Evidence) :
    verified check_1bb28c7ffae0_12.first a (review check_1bb28c7ffae0_12 a b).1 ∧
    verified check_1bb28c7ffae0_12.second b (review check_1bb28c7ffae0_12 a b).2 :=
  verified_pair check_1bb28c7ffae0_12 a b
example : tests check_1bb28c7ffae0_12 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十条（节选）　自治区人民政府自然资源主管部门进行督察时，州、市（地）人民政府（行政公署）、县（市）人民政府及其有关部门应当配合；有关单位和个人应当协助，如实反映情况，并提供有关材料。
义务和义务分句分别核对
-/
def check_07312b78c923_50 : Rule :=
  ⟨⟨"自治区人民政府自然资源主管部门进行督察时，州、市（地）人民政府（行政公署）、县（市）人民政府及其有关部门", .duty, "配合"⟩, ⟨"有关单位和个人", .duty, "协助，如实反映情况，并提供有关材料"⟩⟩
theorem rule_07312b78c923_50 (a b : Evidence) :
    verified check_07312b78c923_50.first a (review check_07312b78c923_50 a b).1 ∧
    verified check_07312b78c923_50.second b (review check_07312b78c923_50 a b).2 :=
  verified_pair check_07312b78c923_50 a b
example : tests check_07312b78c923_50 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十二条（节选）　城乡规划组织编制机关应当设置固定场所，及时向社会公布依法批准的城乡规划；城市、县人民政府城乡规划行政主管部门或者镇、乡人民政府，应当在规划区域和建设工程施工场地设置公示栏，公布修建性详细规划、建设工程设计方案和总平面图。
义务和义务分句分别核对
-/
def check_751548831eca_22 : Rule :=
  ⟨⟨"城乡规划组织编制机关", .duty, "设置固定场所，及时向社会公布依法批准的城乡规划"⟩, ⟨"城市、县人民政府城乡规划行政主管部门或者镇、乡人民政府，", .duty, "在规划区域和建设工程施工场地设置公示栏，公布修建性详细规划、建设工程设计方案和总平面图"⟩⟩
theorem rule_751548831eca_22 (a b : Evidence) :
    verified check_751548831eca_22.first a (review check_751548831eca_22 a b).1 ∧
    verified check_751548831eca_22.second b (review check_751548831eca_22 a b).2 :=
  verified_pair check_751548831eca_22 a b
example : tests check_751548831eca_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十二条（节选）　以划拨方式提供国有土地使用权的建设项目，经有关部门审批、核准或者备案后，建设单位应当向建设项目所在地的城市、县人民政府城乡规划行政主管部门提出建设用地规划许可申请；以出让方式提供国有土地使用权的建设项目，在国有土地使用权出让前，城市、县人民政府城乡规划行政主管部门应当依据控制性详细规划，提出规划条件。
义务和义务分句分别核对
-/
def check_751548831eca_32 : Rule :=
  ⟨⟨"以划拨方式提供国有土地使用权的建设项目，经有关部门审批、核准或者备案后，建设单位", .duty, "向建设项目所在地的城市、县人民政府城乡规划行政主管部门提出建设用地规划许可申请"⟩, ⟨"以出让方式提供国有土地使用权的建设项目，在国有土地使用权出让前，城市、县人民政府城乡规划行政主管部门", .duty, "依据控制性详细规划，提出规划条件"⟩⟩
theorem rule_751548831eca_32 (a b : Evidence) :
    verified check_751548831eca_32.first a (review check_751548831eca_32 a b).1 ∧
    verified check_751548831eca_32.second b (review check_751548831eca_32 a b).2 :=
  verified_pair check_751548831eca_32 a b
example : tests check_751548831eca_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十九条（节选）　用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，不得以性别为由拒绝录用妇女或者提高对妇女的录用标准；不得在劳动合同、服务协议和规章制度中规定限制女职工结婚、生育等权利的内容。
禁令和禁令分句分别核对
-/
def check_b55d1ba6d076_29 : Rule :=
  ⟨⟨"用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，", .ban, "以性别为由拒绝录用妇女或者提高对妇女的录用标准"⟩, ⟨"", .ban, "在劳动合同、服务协议和规章制度中规定限制女职工结婚、生育等权利的内容"⟩⟩
theorem rule_b55d1ba6d076_29 (a b : Evidence) :
    verified check_b55d1ba6d076_29.first a (review check_b55d1ba6d076_29 a b).1 ∧
    verified check_b55d1ba6d076_29.second b (review check_b55d1ba6d076_29 a b).2 :=
  verified_pair check_b55d1ba6d076_29 a b
example : tests check_b55d1ba6d076_29 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十三条（节选）　寒暑假期间，除学校和其他教育机构可以占用少量时间组织教师进行政治、业务学习外，其他任何组织、单位不得占用教师的假期。
选项和禁令分句分别核对
-/
def check_9ed8dc006024_23 : Rule :=
  ⟨⟨"寒暑假期间，除学校和其他教育机构", .option, "占用少量时间组织教师进行政治、业务学习外"⟩, ⟨"其他任何组织、单位", .ban, "占用教师的假期"⟩⟩
theorem rule_9ed8dc006024_23 (a b : Evidence) :
    verified check_9ed8dc006024_23.first a (review check_9ed8dc006024_23 a b).1 ∧
    verified check_9ed8dc006024_23.second b (review check_9ed8dc006024_23 a b).2 :=
  verified_pair check_9ed8dc006024_23 a b
example : tests check_9ed8dc006024_23 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第四条（节选）　县级以上人民政府应当加强对水土保持工作的统一领导，将水土保持工作纳入国民经济和社会发展规划；在水土流失重点预防区和重点治理区，各级人民政府应当建立水土保持目标责任制和考核奖惩制度。
义务和义务分句分别核对
-/
def check_8e3612cdba1d_4 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "加强对水土保持工作的统一领导，将水土保持工作纳入国民经济和社会发展规划"⟩, ⟨"在水土流失重点预防区和重点治理区，各级人民政府", .duty, "建立水土保持目标责任制和考核奖惩制度"⟩⟩
theorem rule_8e3612cdba1d_4 (a b : Evidence) :
    verified check_8e3612cdba1d_4.first a (review check_8e3612cdba1d_4 a b).1 ∧
    verified check_8e3612cdba1d_4.second b (review check_8e3612cdba1d_4 a b).2 :=
  verified_pair check_8e3612cdba1d_4 a b
example : tests check_8e3612cdba1d_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第五条（节选）　任何组织或者个人不得引诱、强迫未成年人参加宗教活动；不得利用宗教进行妨碍义务教育的活动。
禁令和禁令分句分别核对
-/
def check_5206f77c34a1_5 : Rule :=
  ⟨⟨"任何组织或者个人", .ban, "引诱、强迫未成年人参加宗教活动"⟩, ⟨"", .ban, "利用宗教进行妨碍义务教育的活动"⟩⟩
theorem rule_5206f77c34a1_5 (a b : Evidence) :
    verified check_5206f77c34a1_5.first a (review check_5206f77c34a1_5 a b).1 ∧
    verified check_5206f77c34a1_5.second b (review check_5206f77c34a1_5 a b).2 :=
  verified_pair check_5206f77c34a1_5 a b
example : tests check_5206f77c34a1_5 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十五条（节选）　宾馆、饭店、车站、集贸市场等公共活动场所和铁路、民航等交通运输领域应当采取多种形式，做好促进民族团结进步工作，向各族公民提供同等服务，不得以地域、族别、宗教信仰和生活习俗为由，歧视、变相歧视或者拒绝提供服务。
义务和禁令分句分别核对
-/
def check_8a20a2d4bd7c_45 : Rule :=
  ⟨⟨"宾馆、饭店、车站、集贸市场等公共活动场所和铁路、民航等交通运输领域", .duty, "采取多种形式，做好促进民族团结进步工作，向各族公民提供同等服务"⟩, ⟨"", .ban, "以地域、族别、宗教信仰和生活习俗为由，歧视、变相歧视或者拒绝提供服务"⟩⟩
theorem rule_8a20a2d4bd7c_45 (a b : Evidence) :
    verified check_8a20a2d4bd7c_45.first a (review check_8a20a2d4bd7c_45 a b).1 ∧
    verified check_8a20a2d4bd7c_45.second b (review check_8a20a2d4bd7c_45 a b).2 :=
  verified_pair check_8a20a2d4bd7c_45 a b
example : tests check_8a20a2d4bd7c_45 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十七条（节选）　气候资源开发利用应当遵守有关法律、法规，执行相关标准、规范和规程，不得损害国家安全、公共利益和他人的合法权益。
义务和禁令分句分别核对
-/
def check_23e9330b4222_27 : Rule :=
  ⟨⟨"气候资源开发利用", .duty, "遵守有关法律、法规，执行相关标准、规范和规程"⟩, ⟨"", .ban, "损害国家安全、公共利益和他人的合法权益"⟩⟩
theorem rule_23e9330b4222_27 (a b : Evidence) :
    verified check_23e9330b4222_27.first a (review check_23e9330b4222_27 a b).1 ∧
    verified check_23e9330b4222_27.second b (review check_23e9330b4222_27 a b).2 :=
  verified_pair check_23e9330b4222_27 a b
example : tests check_23e9330b4222_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十八条（节选）　业主连续空置六个月以上的房屋，其物业收费可以由业主与物业服务人协商约定；协商未果的，应当按照物业服务合同的约定支付物业费。
选项和义务分句分别核对
-/
def check_4ff48313a194_58 : Rule :=
  ⟨⟨"业主连续空置六个月以上的房屋，其物业收费", .option, "由业主与物业服务人协商约定"⟩, ⟨"协商未果的，", .duty, "按照物业服务合同的约定支付物业费"⟩⟩
theorem rule_4ff48313a194_58 (a b : Evidence) :
    verified check_4ff48313a194_58.first a (review check_4ff48313a194_58 a b).1 ∧
    verified check_4ff48313a194_58.second b (review check_4ff48313a194_58 a b).2 :=
  verified_pair check_4ff48313a194_58 a b
example : tests check_4ff48313a194_58 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十七条（节选）　建设单位尚未出售的车库、车位，应当出租给业主、使用人停放车辆，不得只售不租。
义务和禁令分句分别核对
-/
def check_4ff48313a194_67 : Rule :=
  ⟨⟨"建设单位尚未出售的车库、车位，", .duty, "出租给业主、使用人停放车辆"⟩, ⟨"", .ban, "只售不租"⟩⟩
theorem rule_4ff48313a194_67 (a b : Evidence) :
    verified check_4ff48313a194_67.first a (review check_4ff48313a194_67 a b).1 ∧
    verified check_4ff48313a194_67.second b (review check_4ff48313a194_67 a b).2 :=
  verified_pair check_4ff48313a194_67 a b
example : tests check_4ff48313a194_67 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十八条（节选）　自治区人民政府环境保护主管部门根据环境保护管理需要，可以对国家环境质量标准、污染物排放标准中未作规定的项目，制定自治区环境质量标准、污染物排放标准；对国家环境质量标准、污染物排放标准已作规定的项目，可以制定严于国家标准的自治区环境质量标准、污染物排放标准。
选项和选项分句分别核对
-/
def check_b58c4cce1097_18 : Rule :=
  ⟨⟨"自治区人民政府环境保护主管部门根据环境保护管理需要，", .option, "对国家环境质量标准、污染物排放标准中未作规定的项目，制定自治区环境质量标准、污染物排放标准"⟩, ⟨"对国家环境质量标准、污染物排放标准已作规定的项目，", .option, "制定严于国家标准的自治区环境质量标准、污染物排放标准"⟩⟩
theorem rule_b58c4cce1097_18 (a b : Evidence) :
    verified check_b58c4cce1097_18.first a (review check_b58c4cce1097_18 a b).1 ∧
    verified check_b58c4cce1097_18.second b (review check_b58c4cce1097_18 a b).2 :=
  verified_pair check_b58c4cce1097_18 a b
example : tests check_b58c4cce1097_18 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十八条（节选）　乡、镇人民政府和街道办事处，应当在上一级环境保护主管部门和其他负有环境保护监管职能部门的指导下，依托城镇网格化管理，对辖区内社区商业、生产生活活动中产生的大气、水、噪声、固体废物等污染防治工作进行综合协调和监督；发现其他生产经营活动中存在的环境污染问题，应当及时向环境保护主管部门报告。
义务和义务分句分别核对
-/
def check_b58c4cce1097_38 : Rule :=
  ⟨⟨"乡、镇人民政府和街道办事处，", .duty, "在上一级环境保护主管部门和其他负有环境保护监管职能部门的指导下，依托城镇网格化管理，对辖区内社区商业、生产生活活动中产生的大气、水、噪声、固体废物等污染防治工作进行综合协调和监督"⟩, ⟨"发现其他生产经营活动中存在的环境污染问题，", .duty, "及时向环境保护主管部门报告"⟩⟩
theorem rule_b58c4cce1097_38 (a b : Evidence) :
    verified check_b58c4cce1097_38.first a (review check_b58c4cce1097_38 a b).1 ∧
    verified check_b58c4cce1097_38.second b (review check_b58c4cce1097_38 a b).2 :=
  verified_pair check_b58c4cce1097_38 a b
example : tests check_b58c4cce1097_38 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十一条（节选）　探矿权人、采矿权人应当按照国家和自治区有关规定，填报矿产资源统计报表，提供有关资料，不得虚报、瞒报、拒报。
义务和禁令分句分别核对
-/
def check_262cd64c1084_41 : Rule :=
  ⟨⟨"探矿权人、采矿权人", .duty, "按照国家和自治区有关规定，填报矿产资源统计报表，提供有关资料"⟩, ⟨"", .ban, "虚报、瞒报、拒报"⟩⟩
theorem rule_262cd64c1084_41 (a b : Evidence) :
    verified check_262cd64c1084_41.first a (review check_262cd64c1084_41 a b).1 ∧
    verified check_262cd64c1084_41.second b (review check_262cd64c1084_41 a b).2 :=
  verified_pair check_262cd64c1084_41 a b
example : tests check_262cd64c1084_41 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十一条（节选）　寄件人办理寄件业务应当向邮政企业、快递企业提供有效身份证件，邮政企业、快递企业应当进行核对、登记，并实行信息化管理。
义务和义务分句分别核对
-/
def check_2a37d639f7de_41 : Rule :=
  ⟨⟨"寄件人办理寄件业务", .duty, "向邮政企业、快递企业提供有效身份证件"⟩, ⟨"邮政企业、快递企业", .duty, "进行核对、登记，并实行信息化管理"⟩⟩
theorem rule_2a37d639f7de_41 (a b : Evidence) :
    verified check_2a37d639f7de_41.first a (review check_2a37d639f7de_41 a b).1 ∧
    verified check_2a37d639f7de_41.second b (review check_2a37d639f7de_41 a b).2 :=
  verified_pair check_2a37d639f7de_41 a b
example : tests check_2a37d639f7de_41 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十七条（节选）　高速公路改建、扩建工程和高速公路互通出入口、服务区增设的建设管理，应当按照新建高速公路的建设要求和管理规定实施；高速公路改建时，不能绕行的，应当修建临时道路，保证车辆和行人通行安全。
义务和义务分句分别核对
-/
def check_da3c012ad40b_17 : Rule :=
  ⟨⟨"高速公路改建、扩建工程和高速公路互通出入口、服务区增设的建设管理，", .duty, "按照新建高速公路的建设要求和管理规定实施"⟩, ⟨"高速公路改建时，不能绕行的，", .duty, "修建临时道路，保证车辆和行人通行安全"⟩⟩
theorem rule_da3c012ad40b_17 (a b : Evidence) :
    verified check_da3c012ad40b_17.first a (review check_da3c012ad40b_17 a b).1 ∧
    verified check_da3c012ad40b_17.second b (review check_da3c012ad40b_17 a b).2 :=
  verified_pair check_da3c012ad40b_17 a b
example : tests check_da3c012ad40b_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
