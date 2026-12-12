import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第十四条（节选）　施工监控单位应当根据工程特点、水文地质条件和设计文件要求制定施工监控方案，
遵照依据核对
-/
def check_80fadcb6927e_14 : Rule := ⟨"施工监控单位", .source, "根据", "工程特点、水文地质条件和设计文件要求", "制定施工监控方案"⟩
theorem rule_80fadcb6927e_14 (e : Evidence) :
    review check_80fadcb6927e_14 e = .met ↔ fulfilled check_80fadcb6927e_14 e :=
  met_iff check_80fadcb6927e_14 e
example : tests check_80fadcb6927e_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第十九条（节选）　市发展和改革、经济和信息化、数据资源管理等部门应当按照具身智能机器人产业发展需要，规划建设新一代网络、智能算力、数据中心、应用中试、检测检验等具身智能机器人基础设施。
遵照依据核对
-/
def check_abe2750c26eb_19 : Rule := ⟨"市发展和改革、经济和信息化、数据资源管理等部门", .source, "按照", "具身智能机器人产业发展需要", "规划建设新一代网络、智能算力、数据中心、应用中试、检测检验等具身智能机器人基础设施"⟩
theorem rule_abe2750c26eb_19 (e : Evidence) :
    review check_abe2750c26eb_19 e = .met ↔ fulfilled check_abe2750c26eb_19 e :=
  met_iff check_abe2750c26eb_19 e
example : tests check_abe2750c26eb_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第六条（节选）　市和区、县（市）人民政府及其有关部门应当通过多种形式组织开展健康教育，
明示途径核对
-/
def check_f7979d994ea1_6 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .means, "通过", "多种形式", "组织开展健康教育"⟩
theorem rule_f7979d994ea1_6 (e : Evidence) :
    review check_f7979d994ea1_6 e = .met ↔ fulfilled check_f7979d994ea1_6 e :=
  met_iff check_f7979d994ea1_6 e
example : tests check_f7979d994ea1_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十七条（节选）　城乡公共汽车客运经营者应当根据出行需要及特点，因地制宜配置城乡公交线路和站点，
遵照依据核对
-/
def check_70255d153d62_37 : Rule := ⟨"城乡公共汽车客运经营者", .source, "根据", "出行需要及特点", "因地制宜配置城乡公交线路和站点"⟩
theorem rule_70255d153d62_37 (e : Evidence) :
    review check_70255d153d62_37 e = .met ↔ fulfilled check_70255d153d62_37 e :=
  met_iff check_70255d153d62_37 e
example : tests check_70255d153d62_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第七条（节选）　年度财务计划应当与本集体经济组织的发展规模、收入状况和成员实际承受能力相适应。
适应关系核对
-/
def check_e52333f8db5c_7 : Rule := ⟨"年度财务计划", .relation, "与", "本集体经济组织的发展规模、收入状况和成员实际承受能力", "相适应"⟩
theorem rule_e52333f8db5c_7 (e : Evidence) :
    review check_e52333f8db5c_7 e = .met ↔ fulfilled check_e52333f8db5c_7 e :=
  met_iff check_e52333f8db5c_7 e
example : tests check_e52333f8db5c_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当通过指导组建行业协会等方式，搭建企业信息交流平台，
明示途径核对
-/
def check_b7fbb9fe4361_25 : Rule := ⟨"市和区、县（市）人民政府", .means, "通过", "指导组建行业协会等方式", "搭建企业信息交流平台"⟩
theorem rule_b7fbb9fe4361_25 (e : Evidence) :
    review check_b7fbb9fe4361_25 e = .met ↔ fulfilled check_b7fbb9fe4361_25 e :=
  met_iff check_b7fbb9fe4361_25 e
example : tests check_b7fbb9fe4361_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第八条（节选）　未建设有综合管廊的区域内，通信等弱电线缆符合缆线管沟技术安全标准和条件的，应当采用缆线管沟方式建设。
明示途径核对
-/
def check_1173fc86e5ae_8 : Rule := ⟨"未建设有综合管廊的区域内，通信等弱电线缆符合缆线管沟技术安全标准和条件的，", .means, "采用", "缆线管沟方式", "建设"⟩
theorem rule_1173fc86e5ae_8 (e : Evidence) :
    review check_1173fc86e5ae_8 e = .met ↔ fulfilled check_1173fc86e5ae_8 e :=
  met_iff check_1173fc86e5ae_8 e
example : tests check_1173fc86e5ae_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第十七条（节选）　银行应当按照商品房预售资金监管协议，实施商品房预售资金监管。
遵照依据核对
-/
def check_77ddcffda703_17 : Rule := ⟨"银行", .source, "按照", "商品房预售资金监管协议", "实施商品房预售资金监管"⟩
theorem rule_77ddcffda703_17 (e : Evidence) :
    review check_77ddcffda703_17 e = .met ↔ fulfilled check_77ddcffda703_17 e :=
  met_iff check_77ddcffda703_17 e
example : tests check_77ddcffda703_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十八条（节选）　使用财政性资金实施养护的城市绿地，绿地养护管理单位委托专业养护单位实施日常养护管理的，应当通过招标投标方式确定具备相应养护能力的单位。
明示途径核对
-/
def check_1b4dd39acc1e_18 : Rule := ⟨"使用财政性资金实施养护的城市绿地，绿地养护管理单位委托专业养护单位实施日常养护管理的，", .means, "通过", "招标投标方式", "确定具备相应养护能力的单位"⟩
theorem rule_1b4dd39acc1e_18 (e : Evidence) :
    review check_1b4dd39acc1e_18 e = .met ↔ fulfilled check_1b4dd39acc1e_18 e :=
  met_iff check_1b4dd39acc1e_18 e
example : tests check_1b4dd39acc1e_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第十六条（节选）　在大运河遗产区、缓冲区内进行建设的，建设项目的选址、布局、高度、体量、造型、风格和色调，应当与大运河遗产景观环境相协调。
协调关系核对
-/
def check_51c721a75d5f_16 : Rule := ⟨"在大运河遗产区、缓冲区内进行建设的，建设项目的选址、布局、高度、体量、造型、风格和色调，", .relation, "与", "大运河遗产景观环境", "相协调"⟩
theorem rule_51c721a75d5f_16 (e : Evidence) :
    review check_51c721a75d5f_16 e = .met ↔ fulfilled check_51c721a75d5f_16 e :=
  met_iff check_51c721a75d5f_16 e
example : tests check_51c721a75d5f_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第十九条（节选）　设置的防护、警示设施应当与大运河遗产景观环境相协调。
协调关系核对
-/
def check_51c721a75d5f_19 : Rule := ⟨"设置的防护、警示设施", .relation, "与", "大运河遗产景观环境", "相协调"⟩
theorem rule_51c721a75d5f_19 (e : Evidence) :
    review check_51c721a75d5f_19 e = .met ↔ fulfilled check_51c721a75d5f_19 e :=
  met_iff check_51c721a75d5f_19 e
example : tests check_51c721a75d5f_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第四十条（节选）　学前教育机构应当根据国家、省、市有关规定，招聘和配齐工作人员。
遵照依据核对
-/
def check_6414920be96c_40 : Rule := ⟨"学前教育机构", .source, "根据", "国家、省、市有关规定", "招聘和配齐工作人员"⟩
theorem rule_6414920be96c_40 (e : Evidence) :
    review check_6414920be96c_40 e = .met ↔ fulfilled check_6414920be96c_40 e :=
  met_iff check_6414920be96c_40 e
example : tests check_6414920be96c_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第十七条（节选）　古城墙修复部分应当与原风格相协调，
协调关系核对
-/
def check_310a62bb0129_17 : Rule := ⟨"古城墙修复部分", .relation, "与", "原风格", "相协调"⟩
theorem rule_310a62bb0129_17 (e : Evidence) :
    review check_310a62bb0129_17 e = .met ↔ fulfilled check_310a62bb0129_17 e :=
  met_iff check_310a62bb0129_17 e
example : tests check_310a62bb0129_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第十八条（节选）　安装的照明设施应当与古城墙景观相协调，
协调关系核对
-/
def check_310a62bb0129_18 : Rule := ⟨"安装的照明设施", .relation, "与", "古城墙景观", "相协调"⟩
theorem rule_310a62bb0129_18 (e : Evidence) :
    review check_310a62bb0129_18 e = .met ↔ fulfilled check_310a62bb0129_18 e :=
  met_iff check_310a62bb0129_18 e
example : tests check_310a62bb0129_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第八条（节选）　居住区配套基础设施的建设应当按照法律、法规的有关规定及相关技术标准实施。
遵照依据核对
-/
def check_19a52761a995_8 : Rule := ⟨"居住区配套基础设施的建设", .source, "按照", "法律、法规的有关规定及相关技术标准", "实施"⟩
theorem rule_19a52761a995_8 (e : Evidence) :
    review check_19a52761a995_8 e = .met ↔ fulfilled check_19a52761a995_8 e :=
  met_iff check_19a52761a995_8 e
example : tests check_19a52761a995_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二十五条（节选）　居住区配套设施应当按照其规划设计用途进行使用，
遵照依据核对
-/
def check_19a52761a995_25 : Rule := ⟨"居住区配套设施", .source, "按照", "其规划设计用途", "进行使用"⟩
theorem rule_19a52761a995_25 (e : Evidence) :
    review check_19a52761a995_25 e = .met ↔ fulfilled check_19a52761a995_25 e :=
  met_iff check_19a52761a995_25 e
example : tests check_19a52761a995_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十三条（节选）　城市公交、供水、排水、供气、供热、供电、通信、消防、广告等设施的建设计划，应当与市政设施各专项规划和年度改善实施计划相衔接。
衔接关系核对
-/
def check_8afb9d0ad596_13 : Rule := ⟨"城市公交、供水、排水、供气、供热、供电、通信、消防、广告等设施的建设计划，", .relation, "与", "市政设施各专项规划和年度改善实施计划", "相衔接"⟩
theorem rule_8afb9d0ad596_13 (e : Evidence) :
    review check_8afb9d0ad596_13 e = .met ↔ fulfilled check_8afb9d0ad596_13 e :=
  met_iff check_8afb9d0ad596_13 e
example : tests check_8afb9d0ad596_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十三条（节选）　市和区、县（市）人民政府及其有关部门应当采取措施，培育多层次、递进式的数字贸易企业梯队，
明示途径核对
-/
def check_eb661f87f076_13 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .means, "采取", "措施", "培育多层次、递进式的数字贸易企业梯队"⟩
theorem rule_eb661f87f076_13 (e : Evidence) :
    review check_eb661f87f076_13 e = .met ↔ fulfilled check_eb661f87f076_13 e :=
  met_iff check_eb661f87f076_13 e
example : tests check_eb661f87f076_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十五条（节选）　智慧经济发展总体规划和专项规划确定设置公众通信基站的建筑物、构筑物和公共设施，建设单位应当按照公众通信基站建设设计标准，预留基站和室内无线分布系统所需的机房、电源、管道和天面空间。
遵照依据核对
-/
def check_f7d7a0ce10e0_15 : Rule := ⟨"智慧经济发展总体规划和专项规划确定设置公众通信基站的建筑物、构筑物和公共设施，建设单位", .source, "按照", "公众通信基站建设设计标准", "预留基站和室内无线分布系统所需的机房、电源、管道和天面空间"⟩
theorem rule_f7d7a0ce10e0_15 (e : Evidence) :
    review check_f7d7a0ce10e0_15 e = .met ↔ fulfilled check_f7d7a0ce10e0_15 e :=
  met_iff check_f7d7a0ce10e0_15 e
example : tests check_f7d7a0ce10e0_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当采取措施鼓励单位和个人进行智能制造技术研究，
明示途径核对
-/
def check_f7d7a0ce10e0_22 : Rule := ⟨"市和区、县（市）人民政府", .means, "采取", "措施", "鼓励单位和个人进行智能制造技术研究"⟩
theorem rule_f7d7a0ce10e0_22 (e : Evidence) :
    review check_f7d7a0ce10e0_22 e = .met ↔ fulfilled check_f7d7a0ce10e0_22 e :=
  met_iff check_f7d7a0ce10e0_22 e
example : tests check_f7d7a0ce10e0_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十六条（节选）　市和区、县（市）人民政府应当采取措施鼓励符合条件的单位和个人依法发起设立网络信贷、网络证券、网络保险、网络支付、众筹等新型互联网金融机构，
明示途径核对
-/
def check_f7d7a0ce10e0_26 : Rule := ⟨"市和区、县（市）人民政府", .means, "采取", "措施", "鼓励符合条件的单位和个人依法发起设立网络信贷、网络证券、网络保险、网络支付、众筹等新型互联网金融机构"⟩
theorem rule_f7d7a0ce10e0_26 (e : Evidence) :
    review check_f7d7a0ce10e0_26 e = .met ↔ fulfilled check_f7d7a0ce10e0_26 e :=
  met_iff check_f7d7a0ce10e0_26 e
example : tests check_f7d7a0ce10e0_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当采取措施支持移动互联网的相关产业发展。
明示途径核对
-/
def check_f7d7a0ce10e0_27 : Rule := ⟨"市和区、县（市）人民政府", .means, "采取", "措施", "支持移动互联网的相关产业发展"⟩
theorem rule_f7d7a0ce10e0_27 (e : Evidence) :
    review check_f7d7a0ce10e0_27 e = .met ↔ fulfilled check_f7d7a0ce10e0_27 e :=
  met_iff check_f7d7a0ce10e0_27 e
example : tests check_f7d7a0ce10e0_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十三条（节选）　市和区、县（市）人民政府应当通过设立投资基金等方式，建立智慧经济投资融资机制，
明示途径核对
-/
def check_f7d7a0ce10e0_43 : Rule := ⟨"市和区、县（市）人民政府", .means, "通过", "设立投资基金等方式", "建立智慧经济投资融资机制"⟩
theorem rule_f7d7a0ce10e0_43 (e : Evidence) :
    review check_f7d7a0ce10e0_43 e = .met ↔ fulfilled check_f7d7a0ce10e0_43 e :=
  met_iff check_f7d7a0ce10e0_43 e
example : tests check_f7d7a0ce10e0_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三十三条（节选）　对采用节能措施的民用建筑进行装饰装修的，建设单位、施工单位应当采取必要的保护措施，防止损坏建筑围护结构保温隔热系统、建筑用能系统、可再生能源利用系统等建筑节能设施。
明示途径核对
-/
def check_847d4b1e5572_33 : Rule := ⟨"对采用节能措施的民用建筑进行装饰装修的，建设单位、施工单位", .means, "采取", "必要的保护措施", "防止损坏建筑围护结构保温隔热系统、建筑用能系统、可再生能源利用系统等建筑节能设施"⟩
theorem rule_847d4b1e5572_33 (e : Evidence) :
    review check_847d4b1e5572_33 e = .met ↔ fulfilled check_847d4b1e5572_33 e :=
  met_iff check_847d4b1e5572_33 e
example : tests check_847d4b1e5572_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第九条（节选）　水行政主管部门、城市河道管理部门应当采用视频监控、无人机巡查、卫星遥感等方式提高河湖监测、预警的自动化程度，
明示途径核对
-/
def check_71edcb100373_9 : Rule := ⟨"水行政主管部门、城市河道管理部门", .means, "采用", "视频监控、无人机巡查、卫星遥感等方式", "提高河湖监测、预警的自动化程度"⟩
theorem rule_71edcb100373_9 (e : Evidence) :
    review check_71edcb100373_9 e = .met ↔ fulfilled check_71edcb100373_9 e :=
  met_iff check_71edcb100373_9 e
example : tests check_71edcb100373_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第四条（节选）　法律援助是政府的责任，市和区、县（市）人民政府应当采取积极措施推动法律援助工作，
明示途径核对
-/
def check_d8f27f9cc890_4 : Rule := ⟨"法律援助是政府的责任，市和区、县（市）人民政府", .means, "采取", "积极措施", "推动法律援助工作"⟩
theorem rule_d8f27f9cc890_4 (e : Evidence) :
    review check_d8f27f9cc890_4 e = .met ↔ fulfilled check_d8f27f9cc890_4 e :=
  met_iff check_d8f27f9cc890_4 e
example : tests check_d8f27f9cc890_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第二十八条（节选）　市科技、农业农村、卫生健康、教育、城乡建设、规划和自然资源等部门应当通过委派高级技术人员入驻服务站（所）进行技术指导等方式，支持淳安特别生态功能区民生发展。
明示途径核对
-/
def check_a1529ebaba4b_28 : Rule := ⟨"市科技、农业农村、卫生健康、教育、城乡建设、规划和自然资源等部门", .means, "通过", "委派高级技术人员入驻服务站（所）进行技术指导等方式", "支持淳安特别生态功能区民生发展"⟩
theorem rule_a1529ebaba4b_28 (e : Evidence) :
    review check_a1529ebaba4b_28 e = .met ↔ fulfilled check_a1529ebaba4b_28 e :=
  met_iff check_a1529ebaba4b_28 e
example : tests check_a1529ebaba4b_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第三十六条（节选）　市人民政府、淳安县人民政府及其部门应当依照有关规定和职责分工，对淳安特别生态功能区保护、开发、建设活动进行监督检查，
遵照依据核对
-/
def check_a1529ebaba4b_36 : Rule := ⟨"市人民政府、淳安县人民政府及其部门", .source, "依照", "有关规定和职责分工", "对淳安特别生态功能区保护、开发、建设活动进行监督检查"⟩
theorem rule_a1529ebaba4b_36 (e : Evidence) :
    review check_a1529ebaba4b_36 e = .met ↔ fulfilled check_a1529ebaba4b_36 e :=
  met_iff check_a1529ebaba4b_36 e
example : tests check_a1529ebaba4b_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第四十三条（节选）　含有住宅物业的建设项目，应当采用公开招标方式选聘物业服务人；
明示途径核对
-/
def check_2b7f3803d975_43 : Rule := ⟨"含有住宅物业的建设项目，", .means, "采用", "公开招标方式", "选聘物业服务人"⟩
theorem rule_2b7f3803d975_43 (e : Evidence) :
    review check_2b7f3803d975_43 e = .met ↔ fulfilled check_2b7f3803d975_43 e :=
  met_iff check_2b7f3803d975_43 e
example : tests check_2b7f3803d975_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十二条（节选）　排放工业噪声的企业事业单位和其他生产经营者，应当采取有效措施，减少振动、降低噪声。
明示途径核对
-/
def check_3c3f403e91cb_22 : Rule := ⟨"排放工业噪声的企业事业单位和其他生产经营者，", .means, "采取", "有效措施", "减少振动、降低噪声"⟩
theorem rule_3c3f403e91cb_22 (e : Evidence) :
    review check_3c3f403e91cb_22 e = .met ↔ fulfilled check_3c3f403e91cb_22 e :=
  met_iff check_3c3f403e91cb_22 e
example : tests check_3c3f403e91cb_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十五条（节选）　使用空调器、冷却塔、水泵、油烟净化器、风机、发电机、变压器、锅炉、空压机、音响、切割机等可能产生噪声污染的设备、设施的，经营管理者应当采取有效的噪声污染防治措施，防止、减轻噪声污染。
明示途径核对
-/
def check_3c3f403e91cb_25 : Rule := ⟨"使用空调器、冷却塔、水泵、油烟净化器、风机、发电机、变压器、锅炉、空压机、音响、切割机等可能产生噪声污染的设备、设施的，经营管理者", .means, "采取", "有效的噪声污染防治措施", "防止、减轻噪声污染"⟩
theorem rule_3c3f403e91cb_25 (e : Evidence) :
    review check_3c3f403e91cb_25 e = .met ↔ fulfilled check_3c3f403e91cb_25 e :=
  met_iff check_3c3f403e91cb_25 e
example : tests check_3c3f403e91cb_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十八条（节选）　文化娱乐、体育、餐饮等场所经营管理者应当采取有效措施防止、减轻噪声污染。
明示途径核对
-/
def check_3c3f403e91cb_28 : Rule := ⟨"文化娱乐、体育、餐饮等场所经营管理者", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_3c3f403e91cb_28 (e : Evidence) :
    review check_3c3f403e91cb_28 e = .met ↔ fulfilled check_3c3f403e91cb_28 e :=
  met_iff check_3c3f403e91cb_28 e
example : tests check_3c3f403e91cb_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第三十条（节选）　饲养宠物的，应当采取有效措施，避免产生干扰周边居民正常生活的噪声。
明示途径核对
-/
def check_3c3f403e91cb_30 : Rule := ⟨"饲养宠物的，", .means, "采取", "有效措施", "避免产生干扰周边居民正常生活的噪声"⟩
theorem rule_3c3f403e91cb_30 (e : Evidence) :
    review check_3c3f403e91cb_30 e = .met ↔ fulfilled check_3c3f403e91cb_30 e :=
  met_iff check_3c3f403e91cb_30 e
example : tests check_3c3f403e91cb_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第十六条（节选）　从事开发建设、生产经营和其他活动，应当采取有效措施，防止水土流失和水体污染，
明示途径核对
-/
def check_12a0eb08ee46_16 : Rule := ⟨"从事开发建设、生产经营和其他活动，", .means, "采取", "有效措施", "防止水土流失和水体污染"⟩
theorem rule_12a0eb08ee46_16 (e : Evidence) :
    review check_12a0eb08ee46_16 e = .met ↔ fulfilled check_12a0eb08ee46_16 e :=
  met_iff check_12a0eb08ee46_16 e
example : tests check_12a0eb08ee46_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十七条（节选）　社会信用主管部门、行业领域信用管理部门应当根据监测结果开展治理，
遵照依据核对
-/
def check_0c87d3256e78_27 : Rule := ⟨"社会信用主管部门、行业领域信用管理部门", .source, "根据", "监测结果", "开展治理"⟩
theorem rule_0c87d3256e78_27 (e : Evidence) :
    review check_0c87d3256e78_27 e = .met ↔ fulfilled check_0c87d3256e78_27 e :=
  met_iff check_0c87d3256e78_27 e
example : tests check_0c87d3256e78_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第十九条（节选）　良渚古城遗址保护区域内农村村民住宅的建筑风貌、高度、体量和色彩等，应当与良渚古城遗址景观环境相协调。
协调关系核对
-/
def check_89cebb83f849_19 : Rule := ⟨"良渚古城遗址保护区域内农村村民住宅的建筑风貌、高度、体量和色彩等，", .relation, "与", "良渚古城遗址景观环境", "相协调"⟩
theorem rule_89cebb83f849_19 (e : Evidence) :
    review check_89cebb83f849_19 e = .met ↔ fulfilled check_89cebb83f849_19 e :=
  met_iff check_89cebb83f849_19 e
example : tests check_89cebb83f849_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第十六条（节选）　杭州跨境电商综试区应当采取一区多园的布局方式，建设线下综合园区平台，
明示途径核对
-/
def check_1397956036ca_16 : Rule := ⟨"杭州跨境电商综试区", .means, "采取", "一区多园的布局方式", "建设线下综合园区平台"⟩
theorem rule_1397956036ca_16 (e : Evidence) :
    review check_1397956036ca_16 e = .met ↔ fulfilled check_1397956036ca_16 e :=
  met_iff check_1397956036ca_16 e
example : tests check_1397956036ca_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第四十二条（节选）　市跨境电商综试办应当根据跨境电子商务发展需要制定工作计划和进展安排，形成制度创新清单，
遵照依据核对
-/
def check_1397956036ca_42 : Rule := ⟨"市跨境电商综试办", .source, "根据", "跨境电子商务发展需要制定工作计划和进展安排", "形成制度创新清单"⟩
theorem rule_1397956036ca_42 (e : Evidence) :
    review check_1397956036ca_42 e = .met ↔ fulfilled check_1397956036ca_42 e :=
  met_iff check_1397956036ca_42 e
example : tests check_1397956036ca_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二十七条（节选）　市商务、文化、旅游等部门应当采取措施推动杭州老字号与文化创意产业、旅游业等融合发展，
明示途径核对
-/
def check_c161619ed6b6_27 : Rule := ⟨"市商务、文化、旅游等部门", .means, "采取", "措施", "推动杭州老字号与文化创意产业、旅游业等融合发展"⟩
theorem rule_c161619ed6b6_27 (e : Evidence) :
    review check_c161619ed6b6_27 e = .met ↔ fulfilled check_c161619ed6b6_27 e :=
  met_iff check_c161619ed6b6_27 e
example : tests check_c161619ed6b6_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十条（节选）　风景区内各建设项目的选址、布局、高度、体量、造型、风格和色调等，应当与周围景观和环境相协调。
协调关系核对
-/
def check_c7039608f55f_30 : Rule := ⟨"风景区内各建设项目的选址、布局、高度、体量、造型、风格和色调等，", .relation, "与", "周围景观和环境", "相协调"⟩
theorem rule_c7039608f55f_30 (e : Evidence) :
    review check_c7039608f55f_30 e = .met ↔ fulfilled check_c7039608f55f_30 e :=
  met_iff check_c7039608f55f_30 e
example : tests check_c7039608f55f_30 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十三条（节选）　湿地公园外围保护地带和周边景观控制区所在地的国土空间详细规划应当与湿地公园总体规划相衔接，
衔接关系核对
-/
def check_4a4ad3f009f2_13 : Rule := ⟨"湿地公园外围保护地带和周边景观控制区所在地的国土空间详细规划", .relation, "与", "湿地公园总体规划", "相衔接"⟩
theorem rule_4a4ad3f009f2_13 (e : Evidence) :
    review check_4a4ad3f009f2_13 e = .met ↔ fulfilled check_4a4ad3f009f2_13 e :=
  met_iff check_4a4ad3f009f2_13 e
example : tests check_4a4ad3f009f2_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十九条（节选）　高新区应当根据产业发展需要，重点引进战略科学家、行业领军人才和高水平创新团队、青年科技人才、卓越工程师和技术骨干。
遵照依据核对
-/
def check_d85438399aa2_29 : Rule := ⟨"高新区", .source, "根据", "产业发展需要", "重点引进战略科学家、行业领军人才和高水平创新团队、青年科技人才、卓越工程师和技术骨干"⟩
theorem rule_d85438399aa2_29 (e : Evidence) :
    review check_d85438399aa2_29 e = .met ↔ fulfilled check_d85438399aa2_29 e :=
  met_iff check_d85438399aa2_29 e
example : tests check_d85438399aa2_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
