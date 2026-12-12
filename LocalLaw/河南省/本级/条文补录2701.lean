import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十八条（节选）　自贸试验区应当根据发展需要，不断扩大开放的领域、试点内容，
遵照依据核对
-/
def check_47349151b751_18 : Rule := ⟨"自贸试验区", .source, "根据", "发展需要", "不断扩大开放的领域、试点内容"⟩
theorem rule_47349151b751_18 (e : Evidence) :
    review check_47349151b751_18 e = .met ↔ fulfilled check_47349151b751_18 e :=
  met_iff check_47349151b751_18 e
example : tests check_47349151b751_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十二条（节选）　自贸试验区应当根据多式联运发展需要，探索赋予国际铁路运单物权凭证功能，
遵照依据核对
-/
def check_47349151b751_32 : Rule := ⟨"自贸试验区", .source, "根据", "多式联运发展需要", "探索赋予国际铁路运单物权凭证功能"⟩
theorem rule_47349151b751_32 (e : Evidence) :
    review check_47349151b751_32 e = .met ↔ fulfilled check_47349151b751_32 e :=
  met_iff check_47349151b751_32 e
example : tests check_47349151b751_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十条（节选）　乡村振兴规划的编制，应当与国土空间规划相衔接，
衔接关系核对
-/
def check_5f8b6588fa94_10 : Rule := ⟨"乡村振兴规划的编制，", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_5f8b6588fa94_10 (e : Evidence) :
    review check_5f8b6588fa94_10 e = .met ↔ fulfilled check_5f8b6588fa94_10 e :=
  met_iff check_5f8b6588fa94_10 e
example : tests check_5f8b6588fa94_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第八条（节选）　市、县、乡人民政府编制城乡规划及其他规划，涉及云台山景区的，应当与云台山景区规划相衔接。
衔接关系核对
-/
def check_9d14d090eaf7_8 : Rule := ⟨"市、县、乡人民政府编制城乡规划及其他规划，涉及云台山景区的，", .relation, "与", "云台山景区规划", "相衔接"⟩
theorem rule_9d14d090eaf7_8 (e : Evidence) :
    review check_9d14d090eaf7_8 e = .met ↔ fulfilled check_9d14d090eaf7_8 e :=
  met_iff check_9d14d090eaf7_8 e
example : tests check_9d14d090eaf7_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第五条（节选）　省人大常委会有关办事机构、工作机构应当按照职责分工，为代表建议、批评和意见的提出和办理提供服务保障。
遵照依据核对
-/
def check_399f28a2a29b_5 : Rule := ⟨"省人大常委会有关办事机构、工作机构", .source, "按照", "职责分工", "为代表建议、批评和意见的提出和办理提供服务保障"⟩
theorem rule_399f28a2a29b_5 (e : Evidence) :
    review check_399f28a2a29b_5 e = .met ↔ fulfilled check_399f28a2a29b_5 e :=
  met_iff check_399f28a2a29b_5 e
example : tests check_399f28a2a29b_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第七条（节选）　各级物价、财政、工商、监察等有关部门应当根据各自职责，相互配合，
遵照依据核对
-/
def check_36cc2c82e290_7 : Rule := ⟨"各级物价、财政、工商、监察等有关部门", .source, "根据", "各自职责", "相互配合"⟩
theorem rule_36cc2c82e290_7 (e : Evidence) :
    review check_36cc2c82e290_7 e = .met ↔ fulfilled check_36cc2c82e290_7 e :=
  met_iff check_36cc2c82e290_7 e
example : tests check_36cc2c82e290_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第七条（节选）　劳动行政部门、工会和企业代表组织应当通过协调劳动关系三方机制，共同研究处理工资集体协商中的重大问题。
明示途径核对
-/
def check_1cd99d1303c2_7 : Rule := ⟨"劳动行政部门、工会和企业代表组织", .means, "通过", "协调劳动关系三方机制", "共同研究处理工资集体协商中的重大问题"⟩
theorem rule_1cd99d1303c2_7 (e : Evidence) :
    review check_1cd99d1303c2_7 e = .met ↔ fulfilled check_1cd99d1303c2_7 e :=
  met_iff check_1cd99d1303c2_7 e
example : tests check_1cd99d1303c2_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第四条（节选）　各级国家机关应当按照建设高效规范、公平竞争、充分开放的全国统一大市场的要求，破除阻碍市场准入卡点，
遵照依据核对
-/
def check_691b26ad3739_4 : Rule := ⟨"各级国家机关", .source, "按照", "建设高效规范、公平竞争、充分开放的全国统一大市场的要求", "破除阻碍市场准入卡点"⟩
theorem rule_691b26ad3739_4 (e : Evidence) :
    review check_691b26ad3739_4 e = .met ↔ fulfilled check_691b26ad3739_4 e :=
  met_iff check_691b26ad3739_4 e
example : tests check_691b26ad3739_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第十四条（节选）　设立分支机构应当按国家规定报批，
遵照依据核对
-/
def check_df76a975640b_14 : Rule := ⟨"设立分支机构", .source, "按", "国家规定", "报批"⟩
theorem rule_df76a975640b_14 (e : Evidence) :
    review check_df76a975640b_14 e = .met ↔ fulfilled check_df76a975640b_14 e :=
  met_iff check_df76a975640b_14 e
example : tests check_df76a975640b_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十四条（节选）　学校开展体育课教学、课外体育活动、体育竞赛，应当采取相应措施保障学生人身健康和安全。
明示途径核对
-/
def check_4568346432a9_24 : Rule := ⟨"学校开展体育课教学、课外体育活动、体育竞赛，", .means, "采取", "相应措施", "保障学生人身健康和安全"⟩
theorem rule_4568346432a9_24 (e : Evidence) :
    review check_4568346432a9_24 e = .met ↔ fulfilled check_4568346432a9_24 e :=
  met_iff check_4568346432a9_24 e
example : tests check_4568346432a9_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第七条（节选）　高新技术产业开发区、经济技术开发区、农业科技园区等功能区的管理机构，应当采取更加有利于促进科技成果转化的措施，推动科技成果转化。
明示途径核对
-/
def check_42ea0b1b1720_7 : Rule := ⟨"高新技术产业开发区、经济技术开发区、农业科技园区等功能区的管理机构，", .means, "采取", "更加有利于促进科技成果转化的措施", "推动科技成果转化"⟩
theorem rule_42ea0b1b1720_7 (e : Evidence) :
    review check_42ea0b1b1720_7 e = .met ↔ fulfilled check_42ea0b1b1720_7 e :=
  met_iff check_42ea0b1b1720_7 e
example : tests check_42ea0b1b1720_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十一条（节选）　税务机关应当根据经济发展实际和税源状况，科学预测税收收入；
遵照依据核对
-/
def check_79443357d75e_21 : Rule := ⟨"税务机关", .source, "根据", "经济发展实际和税源状况", "科学预测税收收入"⟩
theorem rule_79443357d75e_21 (e : Evidence) :
    review check_79443357d75e_21 e = .met ↔ fulfilled check_79443357d75e_21 e :=
  met_iff check_79443357d75e_21 e
example : tests check_79443357d75e_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第十八条（节选）　政府参建以及社会资本投资建设的文化设施，应当根据投资情况，区分公益和产业属性，
遵照依据核对
-/
def check_b66457cdcfc8_18 : Rule := ⟨"政府参建以及社会资本投资建设的文化设施，", .source, "根据", "投资情况", "区分公益和产业属性"⟩
theorem rule_b66457cdcfc8_18 (e : Evidence) :
    review check_b66457cdcfc8_18 e = .met ↔ fulfilled check_b66457cdcfc8_18 e :=
  met_iff check_b66457cdcfc8_18 e
example : tests check_b66457cdcfc8_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第九条（节选）　编制省道、县道、乡道规划，应当与上一级的公路规划相衔接。
衔接关系核对
-/
def check_23b4da955db5_9 : Rule := ⟨"编制省道、县道、乡道规划，", .relation, "与", "上一级的公路规划", "相衔接"⟩
theorem rule_23b4da955db5_9 (e : Evidence) :
    review check_23b4da955db5_9 e = .met ↔ fulfilled check_23b4da955db5_9 e :=
  met_iff check_23b4da955db5_9 e
example : tests check_23b4da955db5_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第九条（节选）　农村公路规划应当根据国民经济和社会发展规划、国土空间规划和当地经济社会发展需要编制，
遵照依据核对
-/
def check_9104310cc12f_9 : Rule := ⟨"农村公路规划", .source, "根据", "国民经济和社会发展规划、国土空间规划和当地经济社会发展需要", "编制"⟩
theorem rule_9104310cc12f_9 (e : Evidence) :
    review check_9104310cc12f_9 e = .met ↔ fulfilled check_9104310cc12f_9 e :=
  met_iff check_9104310cc12f_9 e
example : tests check_9104310cc12f_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三十五条（节选）　县级以上交通运输、财政和审计部门应当按照各自的职责范围，认真履行监督职责，
遵照依据核对
-/
def check_9104310cc12f_35 : Rule := ⟨"县级以上交通运输、财政和审计部门", .source, "按照", "各自的职责范围", "认真履行监督职责"⟩
theorem rule_9104310cc12f_35 (e : Evidence) :
    review check_9104310cc12f_35 e = .met ↔ fulfilled check_9104310cc12f_35 e :=
  met_iff check_9104310cc12f_35 e
example : tests check_9104310cc12f_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十九条（节选）　在传统风貌协调区内进行的建设项目，其布局、性质、高度、体量、造型、色彩和建筑密度等，必须与名城景观、风貌相协调。
协调关系核对
-/
def check_053fc9e6f8cb_19 : Rule := ⟨"在传统风貌协调区内进行的建设项目，其布局、性质、高度、体量、造型、色彩和建筑密度等，", .relation, "与", "名城景观、风貌", "相协调"⟩
theorem rule_053fc9e6f8cb_19 (e : Evidence) :
    review check_053fc9e6f8cb_19 e = .met ↔ fulfilled check_053fc9e6f8cb_19 e :=
  met_iff check_053fc9e6f8cb_19 e
example : tests check_053fc9e6f8cb_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十一条（节选）　专项规划、区域规划应当依据发展规划编制，
遵照依据核对
-/
def check_d8803f276de1_11 : Rule := ⟨"专项规划、区域规划", .source, "依据", "发展规划", "编制"⟩
theorem rule_d8803f276de1_11 (e : Evidence) :
    review check_d8803f276de1_11 e = .met ↔ fulfilled check_d8803f276de1_11 e :=
  met_iff check_d8803f276de1_11 e
example : tests check_d8803f276de1_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第七条（节选）　规范性文件备案审查工作应当与代表工作相结合，
结合关系核对
-/
def check_d76a9909748f_7 : Rule := ⟨"规范性文件备案审查工作", .relation, "与", "代表工作", "相结合"⟩
theorem rule_d76a9909748f_7 (e : Evidence) :
    review check_d76a9909748f_7 e = .met ↔ fulfilled check_d76a9909748f_7 e :=
  met_iff check_d76a9909748f_7 e
example : tests check_d76a9909748f_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第七条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当采取有效措施，防止、减少土壤污染，
明示途径核对
-/
def check_e299141fd178_7 : Rule := ⟨"土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", .means, "采取", "有效措施", "防止、减少土壤污染"⟩
theorem rule_e299141fd178_7 (e : Evidence) :
    review check_e299141fd178_7 e = .met ↔ fulfilled check_e299141fd178_7 e :=
  met_iff check_e299141fd178_7 e
example : tests check_e299141fd178_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第十二条（节选）　立法计划应当与省人民代表大会常务委员会年度工作要点、监督工作计划、代表工作计划相协调，
协调关系核对
-/
def check_8f72b9c1c125_12 : Rule := ⟨"立法计划", .relation, "与", "省人民代表大会常务委员会年度工作要点、监督工作计划、代表工作计划", "相协调"⟩
theorem rule_8f72b9c1c125_12 (e : Evidence) :
    review check_8f72b9c1c125_12 e = .met ↔ fulfilled check_8f72b9c1c125_12 e :=
  met_iff check_8f72b9c1c125_12 e
example : tests check_8f72b9c1c125_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第十九条（节选）　直接涉及人民群众切身利益的地方性法规，应当通过举行座谈会、听证会、论证会等方式公开听取意见。
明示途径核对
-/
def check_8f72b9c1c125_19 : Rule := ⟨"直接涉及人民群众切身利益的地方性法规，", .means, "通过", "举行座谈会、听证会、论证会等方式", "公开听取意见"⟩
theorem rule_8f72b9c1c125_19 (e : Evidence) :
    review check_8f72b9c1c125_19 e = .met ↔ fulfilled check_8f72b9c1c125_19 e :=
  met_iff check_8f72b9c1c125_19 e
example : tests check_8f72b9c1c125_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第十五条（节选）　县（市）以上人民政府统一组织开发的房地产项目，应当通过公开招标方式确定房地产开发企业。
明示途径核对
-/
def check_05959a896a9e_15 : Rule := ⟨"县（市）以上人民政府统一组织开发的房地产项目，", .means, "通过", "公开招标方式", "确定房地产开发企业"⟩
theorem rule_05959a896a9e_15 (e : Evidence) :
    review check_05959a896a9e_15 e = .met ↔ fulfilled check_05959a896a9e_15 e :=
  met_iff check_05959a896a9e_15 e
example : tests check_05959a896a9e_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十一条（节选）　房地产开发项目的勘察、设计、施工及监理等单位应当依照有关法律、法规的规定和合同的约定，承担相应的质量责任。
遵照依据核对
-/
def check_05959a896a9e_21 : Rule := ⟨"房地产开发项目的勘察、设计、施工及监理等单位", .source, "依照", "有关法律、法规的规定和合同的约定", "承担相应的质量责任"⟩
theorem rule_05959a896a9e_21 (e : Evidence) :
    review check_05959a896a9e_21 e = .met ↔ fulfilled check_05959a896a9e_21 e :=
  met_iff check_05959a896a9e_21 e
example : tests check_05959a896a9e_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十四条（节选）　县级以上人民政府土地管理部门（以下简称出让方）与土地使用者应当按照平等、自愿、有偿的原则和国家规定的合同标准规范签订土地使用权出让合同。
遵照依据核对
-/
def check_169e13b00238_14 : Rule := ⟨"县级以上人民政府土地管理部门（以下简称出让方）与土地使用者", .source, "按照", "平等、自愿、有偿的原则和国家规定的合同标准", "规范签订土地使用权出让合同"⟩
theorem rule_169e13b00238_14 (e : Evidence) :
    review check_169e13b00238_14 e = .met ↔ fulfilled check_169e13b00238_14 e :=
  met_iff check_169e13b00238_14 e
example : tests check_169e13b00238_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十七条（节选）　排放油烟的餐饮服务和经营场所，应当按照要求安装并正常使用油烟净化设施等污染防治设施，
遵照依据核对
-/
def check_770015c23e98_57 : Rule := ⟨"排放油烟的餐饮服务和经营场所，", .source, "按照", "要求", "安装并正常使用油烟净化设施等污染防治设施"⟩
theorem rule_770015c23e98_57 (e : Evidence) :
    review check_770015c23e98_57 e = .met ↔ fulfilled check_770015c23e98_57 e :=
  met_iff check_770015c23e98_57 e
example : tests check_770015c23e98_57 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第十九条（节选）　宗教活动场所在建筑物、构筑物外部设置宗教标识物，应当与周边整体环境风格相协调。
协调关系核对
-/
def check_8ac7202f8442_19 : Rule := ⟨"宗教活动场所在建筑物、构筑物外部设置宗教标识物，", .relation, "与", "周边整体环境风格", "相协调"⟩
theorem rule_8ac7202f8442_19 (e : Evidence) :
    review check_8ac7202f8442_19 e = .met ↔ fulfilled check_8ac7202f8442_19 e :=
  met_iff check_8ac7202f8442_19 e
example : tests check_8ac7202f8442_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第十四条（节选）　司法行政、教育等有关部门应当按照职责，对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人实施义务教育，
遵照依据核对
-/
def check_4f5560a58513_14 : Rule := ⟨"司法行政、教育等有关部门", .source, "按照", "职责", "对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人实施义务教育"⟩
theorem rule_4f5560a58513_14 (e : Evidence) :
    review check_4f5560a58513_14 e = .met ↔ fulfilled check_4f5560a58513_14 e :=
  met_iff check_4f5560a58513_14 e
example : tests check_4f5560a58513_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第四十九条（节选）　学生人均公用经费标准应当根据经济和社会发展状况适时调整，满足教育教学基本需要。
遵照依据核对
-/
def check_4f5560a58513_49 : Rule := ⟨"学生人均公用经费标准", .source, "根据", "经济和社会发展状况适时调整", "满足教育教学基本需要"⟩
theorem rule_4f5560a58513_49 (e : Evidence) :
    review check_4f5560a58513_49 e = .met ↔ fulfilled check_4f5560a58513_49 e :=
  met_iff check_4f5560a58513_49 e
example : tests check_4f5560a58513_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四十七条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_f1c7849e8b92_47 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_f1c7849e8b92_47 (e : Evidence) :
    review check_f1c7849e8b92_47 e = .met ↔ fulfilled check_f1c7849e8b92_47 e :=
  met_iff check_f1c7849e8b92_47 e
example : tests check_f1c7849e8b92_47 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第九条（节选）　制定城乡规划，应当根据本地经济社会协调发展的需要，科学预测城乡发展，
遵照依据核对
-/
def check_dfa23be1148e_9 : Rule := ⟨"制定城乡规划，", .source, "根据", "本地经济社会协调发展的需要", "科学预测城乡发展"⟩
theorem rule_dfa23be1148e_9 (e : Evidence) :
    review check_dfa23be1148e_9 e = .met ↔ fulfilled check_dfa23be1148e_9 e :=
  met_iff check_dfa23be1148e_9 e
example : tests check_dfa23be1148e_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十三条（节选）　区域内交通、水资源开发利用、生态环境保护等专项规划的编制应当与区域性城镇体系规划相衔接。
衔接关系核对
-/
def check_dfa23be1148e_13 : Rule := ⟨"区域内交通、水资源开发利用、生态环境保护等专项规划的编制", .relation, "与", "区域性城镇体系规划", "相衔接"⟩
theorem rule_dfa23be1148e_13 (e : Evidence) :
    review check_dfa23be1148e_13 e = .met ↔ fulfilled check_dfa23be1148e_13 e :=
  met_iff check_dfa23be1148e_13 e
example : tests check_dfa23be1148e_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第八条（节选）　职工代表大会和工会委员会中女代表、女委员的比例应当与女职工比例相适应。
适应关系核对
-/
def check_cdbfca7e26ee_8 : Rule := ⟨"职工代表大会和工会委员会中女代表、女委员的比例", .relation, "与", "女职工比例", "相适应"⟩
theorem rule_cdbfca7e26ee_8 (e : Evidence) :
    review check_cdbfca7e26ee_8 e = .met ↔ fulfilled check_cdbfca7e26ee_8 e :=
  met_iff check_cdbfca7e26ee_8 e
example : tests check_cdbfca7e26ee_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十条（节选）　归侨、侨眷及侨眷子女（均含配偶）自费出国学习，学成回国要求国家安排工作的，应当按照本省对留学回国人员的有关规定执行。
遵照依据核对
-/
def check_89606e9ec8ea_20 : Rule := ⟨"归侨、侨眷及侨眷子女（均含配偶）自费出国学习，学成回国要求国家安排工作的，", .source, "按照", "本省对留学回国人员的有关规定", "执行"⟩
theorem rule_89606e9ec8ea_20 (e : Evidence) :
    review check_89606e9ec8ea_20 e = .met ↔ fulfilled check_89606e9ec8ea_20 e :=
  met_iff check_89606e9ec8ea_20 e
example : tests check_89606e9ec8ea_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第四十四条（节选）　评标应当按照招标文件载明的评标标准和方法进行，
遵照依据核对
-/
def check_25a91bd07b24_44 : Rule := ⟨"评标", .source, "按照", "招标文件载明的评标标准和方法", "进行"⟩
theorem rule_25a91bd07b24_44 (e : Evidence) :
    review check_25a91bd07b24_44 e = .met ↔ fulfilled check_25a91bd07b24_44 e :=
  met_iff check_25a91bd07b24_44 e
example : tests check_25a91bd07b24_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十六条（节选）　在文物保护单位的建设控制地带内进行工程建设，其工程的形式、高度、体量、色调应当与文物保护单位的历史风貌和周边环境相协调。
协调关系核对
-/
def check_25ba3f7da0ea_16 : Rule := ⟨"在文物保护单位的建设控制地带内进行工程建设，其工程的形式、高度、体量、色调", .relation, "与", "文物保护单位的历史风貌和周边环境", "相协调"⟩
theorem rule_25ba3f7da0ea_16 (e : Evidence) :
    review check_25ba3f7da0ea_16 e = .met ↔ fulfilled check_25ba3f7da0ea_16 e :=
  met_iff check_25ba3f7da0ea_16 e
example : tests check_25ba3f7da0ea_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十四条（节选）　报刊、广播、电视应当采取多种形式，宣传保护残疾人的有关法律、法规和政策，
明示途径核对
-/
def check_69a281abd2c7_34 : Rule := ⟨"报刊、广播、电视", .means, "采取", "多种形式", "宣传保护残疾人的有关法律、法规和政策"⟩
theorem rule_69a281abd2c7_34 (e : Evidence) :
    review check_69a281abd2c7_34 e = .met ↔ fulfilled check_69a281abd2c7_34 e :=
  met_iff check_69a281abd2c7_34 e
example : tests check_69a281abd2c7_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第四十二条（节选）　对享受最低生活保障待遇后生活仍有特殊困难的残疾人家庭，应当采取其他措施保障其基本生活；
明示途径核对
-/
def check_69a281abd2c7_42 : Rule := ⟨"对享受最低生活保障待遇后生活仍有特殊困难的残疾人家庭，", .means, "采取", "其他措施", "保障其基本生活"⟩
theorem rule_69a281abd2c7_42 (e : Evidence) :
    review check_69a281abd2c7_42 e = .met ↔ fulfilled check_69a281abd2c7_42 e :=
  met_iff check_69a281abd2c7_42 e
example : tests check_69a281abd2c7_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十条（节选）　乡（镇）、村庄规划应当与水土保持规划和地质灾害规划相衔接。
衔接关系核对
-/
def check_2b68b592b27e_20 : Rule := ⟨"乡（镇）、村庄规划", .relation, "与", "水土保持规划和地质灾害规划", "相衔接"⟩
theorem rule_2b68b592b27e_20 (e : Evidence) :
    review check_2b68b592b27e_20 e = .met ↔ fulfilled check_2b68b592b27e_20 e :=
  met_iff check_2b68b592b27e_20 e
example : tests check_2b68b592b27e_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十九条（节选）　调蓄径流和分配水量，应当依据流域规划和水中长期供求规划，制定水量分配方案，
遵照依据核对
-/
def check_3241d34b8d9a_29 : Rule := ⟨"调蓄径流和分配水量，", .source, "依据", "流域规划和水中长期供求规划", "制定水量分配方案"⟩
theorem rule_3241d34b8d9a_29 (e : Evidence) :
    review check_3241d34b8d9a_29 e = .met ↔ fulfilled check_3241d34b8d9a_29 e :=
  met_iff check_3241d34b8d9a_29 e
example : tests check_3241d34b8d9a_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十三条（节选）　矿山建设工程安全设施的设计审查、检查和竣工后的验收，应当按照法律、法规的规定，邀请工会组织参加。
遵照依据核对
-/
def check_6ecc53321c72_13 : Rule := ⟨"矿山建设工程安全设施的设计审查、检查和竣工后的验收，", .source, "按照", "法律、法规的规定", "邀请工会组织参加"⟩
theorem rule_6ecc53321c72_13 (e : Evidence) :
    review check_6ecc53321c72_13 e = .met ↔ fulfilled check_6ecc53321c72_13 e :=
  met_iff check_6ecc53321c72_13 e
example : tests check_6ecc53321c72_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十七条（节选）　在自然灾害和突发事件中，交通运输管理部门对执行救助任务并标有红十字标志的人员、物资和交通工具，应当按照国家和省对抢险救灾车辆通行的规定，优先放行。
遵照依据核对
-/
def check_43d84fba478b_17 : Rule := ⟨"在自然灾害和突发事件中，交通运输管理部门对执行救助任务并标有红十字标志的人员、物资和交通工具，", .source, "按照", "国家和省对抢险救灾车辆通行的规定", "优先放行"⟩
theorem rule_43d84fba478b_17 (e : Evidence) :
    review check_43d84fba478b_17 e = .met ↔ fulfilled check_43d84fba478b_17 e :=
  met_iff check_43d84fba478b_17 e
example : tests check_43d84fba478b_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第二十二条（节选）　红十字标志的使用范围和办法，应当按照国家有关规定执行，
遵照依据核对
-/
def check_43d84fba478b_22 : Rule := ⟨"红十字标志的使用范围和办法，", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_43d84fba478b_22 (e : Evidence) :
    review check_43d84fba478b_22 e = .met ↔ fulfilled check_43d84fba478b_22 e :=
  met_iff check_43d84fba478b_22 e
example : tests check_43d84fba478b_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二十九条（节选）　各级人民政府应当采取特殊措施，保障少数民族适龄少年儿童，
明示途径核对
-/
def check_07f843d22685_29 : Rule := ⟨"各级人民政府", .means, "采取", "特殊措施", "保障少数民族适龄少年儿童"⟩
theorem rule_07f843d22685_29 (e : Evidence) :
    review check_07f843d22685_29 e = .met ↔ fulfilled check_07f843d22685_29 e :=
  met_iff check_07f843d22685_29 e
example : tests check_07f843d22685_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十四条（节选）　广播电台、电视台增加节目套数或开办专业频率、频道，应当按照开办广播电台、电视台的程序报批。
遵照依据核对
-/
def check_ea0cb3dc4372_14 : Rule := ⟨"广播电台、电视台增加节目套数或开办专业频率、频道，", .source, "按照", "开办广播电台、电视台的程序", "报批"⟩
theorem rule_ea0cb3dc4372_14 (e : Evidence) :
    review check_ea0cb3dc4372_14 e = .met ↔ fulfilled check_ea0cb3dc4372_14 e :=
  met_iff check_ea0cb3dc4372_14 e
example : tests check_ea0cb3dc4372_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十四条（节选）　利用外资建设广播电视网应当按规定程序报批。
遵照依据核对
-/
def check_ea0cb3dc4372_24 : Rule := ⟨"利用外资建设广播电视网", .source, "按", "规定程序", "报批"⟩
theorem rule_ea0cb3dc4372_24 (e : Evidence) :
    review check_ea0cb3dc4372_24 e = .met ↔ fulfilled check_ea0cb3dc4372_24 e :=
  met_iff check_ea0cb3dc4372_24 e
example : tests check_ea0cb3dc4372_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十七条（节选）　有线电视台、有线广播电视站，应当按照省财政、物价部门核定的标准向用户收取费用，用于事业发展。
遵照依据核对
-/
def check_ea0cb3dc4372_27 : Rule := ⟨"有线电视台、有线广播电视站，", .source, "按照", "省财政、物价部门核定的标准向用户收取费用", "用于事业发展"⟩
theorem rule_ea0cb3dc4372_27 (e : Evidence) :
    review check_ea0cb3dc4372_27 e = .met ↔ fulfilled check_ea0cb3dc4372_27 e :=
  met_iff check_ea0cb3dc4372_27 e
example : tests check_ea0cb3dc4372_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第三十七条（节选）　工程量清单应当按照国家清单计价标准编制。
遵照依据核对
-/
def check_7e283fb819b8_37 : Rule := ⟨"工程量清单", .source, "按照", "国家清单计价标准", "编制"⟩
theorem rule_7e283fb819b8_37 (e : Evidence) :
    review check_7e283fb819b8_37 e = .met ↔ fulfilled check_7e283fb819b8_37 e :=
  met_iff check_7e283fb819b8_37 e
example : tests check_7e283fb819b8_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第五十二条（节选）　发展改革、财政、审计、国有资产监督管理等部门应当按照职责，对政府投资建设工程立项审批、资金落实、资金拨付、资金监管、审计监督以及国有企业经营业绩考核等方面进行监督管理。
遵照依据核对
-/
def check_7e283fb819b8_52 : Rule := ⟨"发展改革、财政、审计、国有资产监督管理等部门", .source, "按照", "职责", "对政府投资建设工程立项审批、资金落实、资金拨付、资金监管、审计监督以及国有企业经营业绩考核等方面进行监督管理"⟩
theorem rule_7e283fb819b8_52 (e : Evidence) :
    review check_7e283fb819b8_52 e = .met ↔ fulfilled check_7e283fb819b8_52 e :=
  met_iff check_7e283fb819b8_52 e
example : tests check_7e283fb819b8_52 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十七条（节选）　志愿服务组织安排志愿者参与志愿服务活动，应当与志愿者的年龄、知识、技能和身体状况相适应，
适应关系核对
-/
def check_e57ef731a3a7_27 : Rule := ⟨"志愿服务组织安排志愿者参与志愿服务活动，", .relation, "与", "志愿者的年龄、知识、技能和身体状况", "相适应"⟩
theorem rule_e57ef731a3a7_27 (e : Evidence) :
    review check_e57ef731a3a7_27 e = .met ↔ fulfilled check_e57ef731a3a7_27 e :=
  met_iff check_e57ef731a3a7_27 e
example : tests check_e57ef731a3a7_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十二条（节选）　缴款义务人应当按照规定的期限、金额和缴款方式履行政府非税收入缴纳义务。
遵照依据核对
-/
def check_f9862573d194_12 : Rule := ⟨"缴款义务人", .source, "按照", "规定的期限、金额和缴款方式", "履行政府非税收入缴纳义务"⟩
theorem rule_f9862573d194_12 (e : Evidence) :
    review check_f9862573d194_12 e = .met ↔ fulfilled check_f9862573d194_12 e :=
  met_iff check_f9862573d194_12 e
example : tests check_f9862573d194_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第二十四条（节选）　各级机关应当采取技术可行、经济合理的措施，降低能源资源消耗，
明示途径核对
-/
def check_adac27b83a11_24 : Rule := ⟨"各级机关", .means, "采取", "技术可行、经济合理的措施", "降低能源资源消耗"⟩
theorem rule_adac27b83a11_24 (e : Evidence) :
    review check_adac27b83a11_24 e = .met ↔ fulfilled check_adac27b83a11_24 e :=
  met_iff check_adac27b83a11_24 e
example : tests check_adac27b83a11_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第七条（节选）　林业、土地、农业、水利、环保、建设、地矿、交通、铁道等有关部门应当依照各自的职责分工，相互配合，
遵照依据核对
-/
def check_d27e3fa95473_7 : Rule := ⟨"林业、土地、农业、水利、环保、建设、地矿、交通、铁道等有关部门", .source, "依照", "各自的职责分工", "相互配合"⟩
theorem rule_d27e3fa95473_7 (e : Evidence) :
    review check_d27e3fa95473_7 e = .met ↔ fulfilled check_d27e3fa95473_7 e :=
  met_iff check_d27e3fa95473_7 e
example : tests check_d27e3fa95473_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第九条（节选）　机场所在地县级以上人民政府应当采取措施保障机场用电、用水、用气、供暖和交通、邮政、通信等畅通。
明示途径核对
-/
def check_4f52c375c26f_9 : Rule := ⟨"机场所在地县级以上人民政府", .means, "采取", "措施", "保障机场用电、用水、用气、供暖和交通、邮政、通信等畅通"⟩
theorem rule_4f52c375c26f_9 (e : Evidence) :
    review check_4f52c375c26f_9 e = .met ↔ fulfilled check_4f52c375c26f_9 e :=
  met_iff check_4f52c375c26f_9 e
example : tests check_4f52c375c26f_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第三十条（节选）　机场管理机构和航空运输企业等驻场经营服务企业，应当按照规定和实际需要提供安全、便捷的服务设施，
遵照依据核对
-/
def check_4f52c375c26f_30 : Rule := ⟨"机场管理机构和航空运输企业等驻场经营服务企业，", .source, "按照", "规定和实际需要", "提供安全、便捷的服务设施"⟩
theorem rule_4f52c375c26f_30 (e : Evidence) :
    review check_4f52c375c26f_30 e = .met ↔ fulfilled check_4f52c375c26f_30 e :=
  met_iff check_4f52c375c26f_30 e
example : tests check_4f52c375c26f_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第二十八条（节选）　各类规划和建设项目应当与当地气候承载能力相适应，
适应关系核对
-/
def check_aa763e748043_28 : Rule := ⟨"各类规划和建设项目", .relation, "与", "当地气候承载能力", "相适应"⟩
theorem rule_aa763e748043_28 (e : Evidence) :
    review check_aa763e748043_28 e = .met ↔ fulfilled check_aa763e748043_28 e :=
  met_iff check_aa763e748043_28 e
example : tests check_aa763e748043_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四十六条（节选）　从事水上旅游、渔业生产等活动的船舶，应当采取措施防止污染水体。
明示途径核对
-/
def check_59572cad7cb7_46 : Rule := ⟨"从事水上旅游、渔业生产等活动的船舶，", .means, "采取", "措施", "防止污染水体"⟩
theorem rule_59572cad7cb7_46 (e : Evidence) :
    review check_59572cad7cb7_46 e = .met ↔ fulfilled check_59572cad7cb7_46 e :=
  met_iff check_59572cad7cb7_46 e
example : tests check_59572cad7cb7_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十条（节选）　湿地保护规划应当与国土空间规划、流域综合规划、自然保护地规划、生态环境保护规划等相衔接。
衔接关系核对
-/
def check_759913f3cad4_10 : Rule := ⟨"湿地保护规划", .relation, "与", "国土空间规划、流域综合规划、自然保护地规划、生态环境保护规划等", "相衔接"⟩
theorem rule_759913f3cad4_10 (e : Evidence) :
    review check_759913f3cad4_10 e = .met ↔ fulfilled check_759913f3cad4_10 e :=
  met_iff check_759913f3cad4_10 e
example : tests check_759913f3cad4_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第十七条（节选）　煤炭生产应当按照高效、清洁、充分利用的原则，综合开发利用煤矸石、煤泥、煤层气、矿井排放水以及与煤共伴生资源。
遵照依据核对
-/
def check_8ea8d7d183af_17 : Rule := ⟨"煤炭生产", .source, "按照", "高效、清洁、充分利用的原则", "综合开发利用煤矸石、煤泥、煤层气、矿井排放水以及与煤共伴生资源"⟩
theorem rule_8ea8d7d183af_17 (e : Evidence) :
    review check_8ea8d7d183af_17 e = .met ↔ fulfilled check_8ea8d7d183af_17 e :=
  met_iff check_8ea8d7d183af_17 e
example : tests check_8ea8d7d183af_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第六条（节选）　省人民政府应当采取措施，确保食盐专营的顺利实施。
明示途径核对
-/
def check_8dffd0848354_6 : Rule := ⟨"省人民政府", .means, "采取", "措施", "确保食盐专营的顺利实施"⟩
theorem rule_8dffd0848354_6 (e : Evidence) :
    review check_8dffd0848354_6 e = .met ↔ fulfilled check_8dffd0848354_6 e :=
  met_iff check_8dffd0848354_6 e
example : tests check_8dffd0848354_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十八条（节选）　人民法院应当通过巡回审判、以案说法、发布典型案例、法治公开课等形式，增强群众法治观念和规则意识，
明示途径核对
-/
def check_2b4ffb3c0643_18 : Rule := ⟨"人民法院", .means, "通过", "巡回审判、以案说法、发布典型案例、法治公开课等形式", "增强群众法治观念和规则意识"⟩
theorem rule_2b4ffb3c0643_18 (e : Evidence) :
    review check_2b4ffb3c0643_18 e = .met ↔ fulfilled check_2b4ffb3c0643_18 e :=
  met_iff check_2b4ffb3c0643_18 e
example : tests check_2b4ffb3c0643_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第六十二条（节选）　广播、电视、报刊、网络等媒体应当通过新闻报道、专题专栏、公益广告等形式，宣传和普及社会信用知识，
明示途径核对
-/
def check_d26d6050f7b1_62 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "通过", "新闻报道、专题专栏、公益广告等形式", "宣传和普及社会信用知识"⟩
theorem rule_d26d6050f7b1_62 (e : Evidence) :
    review check_d26d6050f7b1_62 e = .met ↔ fulfilled check_d26d6050f7b1_62 e :=
  met_iff check_d26d6050f7b1_62 e
example : tests check_d26d6050f7b1_62 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第十四条（节选）　国家机关，工会、共产主义青年团、妇女联合会、残疾人联合会等人民团体应当结合本单位实际，采用多种形式开展社会科学普及活动。
结合情形核对
-/
def check_6dc7fcfb8e83_14 : Rule := ⟨"国家机关，工会、共产主义青年团、妇女联合会、残疾人联合会等人民团体", .circumstance, "结合", "本单位实际", "采用多种形式开展社会科学普及活动"⟩
theorem rule_6dc7fcfb8e83_14 (e : Evidence) :
    review check_6dc7fcfb8e83_14 e = .met ↔ fulfilled check_6dc7fcfb8e83_14 e :=
  met_iff check_6dc7fcfb8e83_14 e
example : tests check_6dc7fcfb8e83_14 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五十二条（节选）　企业事业单位和组织，应当按照国家和省有关规定，从实施科学技术成果新增利润中提取一定比例，
遵照依据核对
-/
def check_5f8c0b41b568_52 : Rule := ⟨"企业事业单位和组织，", .source, "按照", "国家和省有关规定", "从实施科学技术成果新增利润中提取一定比例"⟩
theorem rule_5f8c0b41b568_52 (e : Evidence) :
    review check_5f8c0b41b568_52 e = .met ↔ fulfilled check_5f8c0b41b568_52 e :=
  met_iff check_5f8c0b41b568_52 e
example : tests check_5f8c0b41b568_52 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第八条（节选）　设区的市、县（市、区）人民政府应当根据本地经济社会发展需要，积极探索与河南省科学院共建共享的合作模式，
遵照依据核对
-/
def check_beedab703199_8 : Rule := ⟨"设区的市、县（市、区）人民政府", .source, "根据", "本地经济社会发展需要", "积极探索与河南省科学院共建共享的合作模式"⟩
theorem rule_beedab703199_8 (e : Evidence) :
    review check_beedab703199_8 e = .met ↔ fulfilled check_beedab703199_8 e :=
  met_iff check_beedab703199_8 e
example : tests check_beedab703199_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第二十条（节选）　统计调查应当按照统计调查制度组织实施。
遵照依据核对
-/
def check_13b32714f667_20 : Rule := ⟨"统计调查", .source, "按照", "统计调查制度", "组织实施"⟩
theorem rule_13b32714f667_20 (e : Evidence) :
    review check_13b32714f667_20 e = .met ↔ fulfilled check_13b32714f667_20 e :=
  met_iff check_13b32714f667_20 e
example : tests check_13b32714f667_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第二十四条（节选）　国家机关、企业事业单位和其他组织等统计调查对象，应当按照统计调查制度规定的方式报送统计资料。
遵照依据核对
-/
def check_13b32714f667_24 : Rule := ⟨"国家机关、企业事业单位和其他组织等统计调查对象，", .source, "按照", "统计调查制度规定的方式", "报送统计资料"⟩
theorem rule_13b32714f667_24 (e : Evidence) :
    review check_13b32714f667_24 e = .met ↔ fulfilled check_13b32714f667_24 e :=
  met_iff check_13b32714f667_24 e
example : tests check_13b32714f667_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第三十三条（节选）　县级以上人民政府及其城乡规划主管部门制定城市总体规划、控制性详细规划、养老设施布局专项规划，应当按照人均用地不少于0.1平方米的标准，分区分级合理规划设置养老服务设施。
遵照依据核对
-/
def check_74d5716a033c_33 : Rule := ⟨"县级以上人民政府及其城乡规划主管部门制定城市总体规划、控制性详细规划、养老设施布局专项规划，", .source, "按照", "人均用地不少于0.1平方米的标准", "分区分级合理规划设置养老服务设施"⟩
theorem rule_74d5716a033c_33 (e : Evidence) :
    review check_74d5716a033c_33 e = .met ↔ fulfilled check_74d5716a033c_33 e :=
  met_iff check_74d5716a033c_33 e
example : tests check_74d5716a033c_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三十条（节选）　经计量认证合格的产品质量检验机构应当按照认证的项目范围开展工作，
遵照依据核对
-/
def check_12406aee531a_30 : Rule := ⟨"经计量认证合格的产品质量检验机构", .source, "按照", "认证的项目范围", "开展工作"⟩
theorem rule_12406aee531a_30 (e : Evidence) :
    review check_12406aee531a_30 e = .met ↔ fulfilled check_12406aee531a_30 e :=
  met_iff check_12406aee531a_30 e
example : tests check_12406aee531a_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第八条（节选）　编制高标准粮田建设规划应当与土地利用总体规划、城乡规划、主体功能区规划、生态保护规划等规划相衔接。
衔接关系核对
-/
def check_5a858afb2679_8 : Rule := ⟨"编制高标准粮田建设规划", .relation, "与", "土地利用总体规划、城乡规划、主体功能区规划、生态保护规划等规划", "相衔接"⟩
theorem rule_5a858afb2679_8 (e : Evidence) :
    review check_5a858afb2679_8 e = .met ↔ fulfilled check_5a858afb2679_8 e :=
  met_iff check_5a858afb2679_8 e
example : tests check_5a858afb2679_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第十三条（节选）　县（市、区）人民政府应当按照国家和省规定标准组织协调相关部门做好高标准粮田建设工作。
遵照依据核对
-/
def check_5a858afb2679_13 : Rule := ⟨"县（市、区）人民政府", .source, "按照", "国家和省规定标准", "组织协调相关部门做好高标准粮田建设工作"⟩
theorem rule_5a858afb2679_13 (e : Evidence) :
    review check_5a858afb2679_13 e = .met ↔ fulfilled check_5a858afb2679_13 e :=
  met_iff check_5a858afb2679_13 e
example : tests check_5a858afb2679_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十二条（节选）　建设高速公路应当采取措施保护生态环境，
明示途径核对
-/
def check_36a9e4726305_12 : Rule := ⟨"建设高速公路", .means, "采取", "措施", "保护生态环境"⟩
theorem rule_36a9e4726305_12 (e : Evidence) :
    review check_36a9e4726305_12 e = .met ↔ fulfilled check_36a9e4726305_12 e :=
  met_iff check_36a9e4726305_12 e
example : tests check_36a9e4726305_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第二十二条（节选）　用水单位应当按照国家和省规定标准缴纳水费。
遵照依据核对
-/
def check_c05832e41427_22 : Rule := ⟨"用水单位", .source, "按照", "国家和省规定标准", "缴纳水费"⟩
theorem rule_c05832e41427_22 (e : Evidence) :
    review check_c05832e41427_22 e = .met ↔ fulfilled check_c05832e41427_22 e :=
  met_iff check_c05832e41427_22 e
example : tests check_c05832e41427_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
