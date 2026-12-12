import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第八条（节选）　县级以上人民政府应当根据资源禀赋、产业特征、区位优势、发展水平等基础条件，围绕长江三角洲区域一体化发展和中部崛起战略，
遵照依据核对
-/
def check_9979e6132a52_8 : Rule := ⟨"县级以上人民政府", .source, "根据", "资源禀赋、产业特征、区位优势、发展水平等基础条件", "围绕长江三角洲区域一体化发展和中部崛起战略"⟩
theorem rule_9979e6132a52_8 (e : Evidence) :
    review check_9979e6132a52_8 e = .met ↔ fulfilled check_9979e6132a52_8 e :=
  met_iff check_9979e6132a52_8 e
example : tests check_9979e6132a52_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第七条（节选）　县级以上人民政府及其人力资源和社会保障部门、经济和信息化主管部门、国有资产监督管理机构、监察机关等，应当依照各自职责，对企业民主管理工作提供服务和指导、进行检查和监督。
遵照依据核对
-/
def check_a57eea822575_7 : Rule := ⟨"县级以上人民政府及其人力资源和社会保障部门、经济和信息化主管部门、国有资产监督管理机构、监察机关等，", .source, "依照", "各自职责", "对企业民主管理工作提供服务和指导、进行检查和监督"⟩
theorem rule_a57eea822575_7 (e : Evidence) :
    review check_a57eea822575_7 e = .met ↔ fulfilled check_a57eea822575_7 e :=
  met_iff check_a57eea822575_7 e
example : tests check_a57eea822575_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第七条（节选）　战略性新兴产业发展规划和实施方案应当根据产业发展趋势和本地产业发展实际，确立战略性新兴产业发展重点领域。
遵照依据核对
-/
def check_7e7f5cd456b2_7 : Rule := ⟨"战略性新兴产业发展规划和实施方案", .source, "根据", "产业发展趋势和本地产业发展实际", "确立战略性新兴产业发展重点领域"⟩
theorem rule_7e7f5cd456b2_7 (e : Evidence) :
    review check_7e7f5cd456b2_7 e = .met ↔ fulfilled check_7e7f5cd456b2_7 e :=
  met_iff check_7e7f5cd456b2_7 e
example : tests check_7e7f5cd456b2_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十六条（节选）　在桑蚕集中产区从事磷肥、硫酸、砖瓦、水泥等生产的单位和个人，在桑蚕发育敏感期应当采取有效措施，严格限制氟、硫等有害物质的排放。
明示途径核对
-/
def check_41386f0ad75b_26 : Rule := ⟨"在桑蚕集中产区从事磷肥、硫酸、砖瓦、水泥等生产的单位和个人，在桑蚕发育敏感期", .means, "采取", "有效措施", "严格限制氟、硫等有害物质的排放"⟩
theorem rule_41386f0ad75b_26 (e : Evidence) :
    review check_41386f0ad75b_26 e = .met ↔ fulfilled check_41386f0ad75b_26 e :=
  met_iff check_41386f0ad75b_26 e
example : tests check_41386f0ad75b_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第八条（节选）　农村公路规划应当依据国民经济和社会发展规划，符合土地利用总体规划，
遵照依据核对
-/
def check_77511b143c63_8 : Rule := ⟨"农村公路规划", .source, "依据", "国民经济和社会发展规划", "符合土地利用总体规划"⟩
theorem rule_77511b143c63_8 (e : Evidence) :
    review check_77511b143c63_8 e = .met ↔ fulfilled check_77511b143c63_8 e :=
  met_iff check_77511b143c63_8 e
example : tests check_77511b143c63_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第十二条（节选）　农村能源的开发利用应当与城乡建设、生态农业、环境保护、卫生防病等相结合，
结合关系核对
-/
def check_4d620c48defe_12 : Rule := ⟨"农村能源的开发利用", .relation, "与", "城乡建设、生态农业、环境保护、卫生防病等", "相结合"⟩
theorem rule_4d620c48defe_12 (e : Evidence) :
    review check_4d620c48defe_12 e = .met ↔ fulfilled check_4d620c48defe_12 e :=
  met_iff check_4d620c48defe_12 e
example : tests check_4d620c48defe_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第八条（节选）　常务委员会监督司法工作，应当依照有关法律法规规定的方式和程序进行，
遵照依据核对
-/
def check_2610cae826b7_8 : Rule := ⟨"常务委员会监督司法工作，", .source, "依照", "有关法律法规规定的方式和程序", "进行"⟩
theorem rule_2610cae826b7_8 (e : Evidence) :
    review check_2610cae826b7_8 e = .met ↔ fulfilled check_2610cae826b7_8 e :=
  met_iff check_2610cae826b7_8 e
example : tests check_2610cae826b7_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第五十二条（节选）　撤职案应当采用书面形式，写明撤职的对象和理由，
明示途径核对
-/
def check_4c700194e7f5_52 : Rule := ⟨"撤职案", .means, "采用", "书面形式", "写明撤职的对象和理由"⟩
theorem rule_4c700194e7f5_52 (e : Evidence) :
    review check_4c700194e7f5_52 e = .met ↔ fulfilled check_4c700194e7f5_52 e :=
  met_iff check_4c700194e7f5_52 e
example : tests check_4c700194e7f5_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第四十六条（节选）　各级人民代表大会常务委员会、有关国家机关应当按照职责和信息数据共享、开放、利用的需要，做好数据库建设和维护相关工作。
遵照依据核对
-/
def check_b59bc37483d7_46 : Rule := ⟨"各级人民代表大会常务委员会、有关国家机关", .source, "按照", "职责和信息数据共享、开放、利用的需要", "做好数据库建设和维护相关工作"⟩
theorem rule_b59bc37483d7_46 (e : Evidence) :
    review check_b59bc37483d7_46 e = .met ↔ fulfilled check_b59bc37483d7_46 e :=
  met_iff check_b59bc37483d7_46 e
example : tests check_b59bc37483d7_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第六条（节选）　商会的设立、变更和注销应当依照有关法律、法规以及国家和省有关规定办理。
遵照依据核对
-/
def check_9a2f85d84462_6 : Rule := ⟨"商会的设立、变更和注销", .source, "依照", "有关法律、法规以及国家和省有关规定", "办理"⟩
theorem rule_9a2f85d84462_6 (e : Evidence) :
    review check_9a2f85d84462_6 e = .met ↔ fulfilled check_9a2f85d84462_6 e :=
  met_iff check_9a2f85d84462_6 e
example : tests check_9a2f85d84462_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第二十六条（节选）　矿产资源开采、地下工程建设，应当采取防护性措施，防止地下水污染。
明示途径核对
-/
def check_49950c55d872_26 : Rule := ⟨"矿产资源开采、地下工程建设，", .means, "采取", "防护性措施", "防止地下水污染"⟩
theorem rule_49950c55d872_26 (e : Evidence) :
    review check_49950c55d872_26 e = .met ↔ fulfilled check_49950c55d872_26 e :=
  met_iff check_49950c55d872_26 e
example : tests check_49950c55d872_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第十条（节选）　城市中的照明、供电、给排水、供气、供热、道路交通、通讯、园林绿化、城市雕塑、防洪、防震等市政公用设施应当与周围环境相协调，
协调关系核对
-/
def check_1c86b9f9bc44_10 : Rule := ⟨"城市中的照明、供电、给排水、供气、供热、道路交通、通讯、园林绿化、城市雕塑、防洪、防震等市政公用设施", .relation, "与", "周围环境", "相协调"⟩
theorem rule_1c86b9f9bc44_10 (e : Evidence) :
    review check_1c86b9f9bc44_10 e = .met ↔ fulfilled check_1c86b9f9bc44_10 e :=
  met_iff check_1c86b9f9bc44_10 e
example : tests check_1c86b9f9bc44_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第十五条（节选）　工会、共青团、妇联、工商联、残联、老龄工作机构和消保委等应当按照各自职责，参与多元化解纠纷机制建设，
遵照依据核对
-/
def check_45e59abc919f_15 : Rule := ⟨"工会、共青团、妇联、工商联、残联、老龄工作机构和消保委等", .source, "按照", "各自职责", "参与多元化解纠纷机制建设"⟩
theorem rule_45e59abc919f_15 (e : Evidence) :
    review check_45e59abc919f_15 e = .met ↔ fulfilled check_45e59abc919f_15 e :=
  met_iff check_45e59abc919f_15 e
example : tests check_45e59abc919f_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十二条（节选）　承包地的相邻各方，应当按照有利生产、团结互助、公平合理的精神，处理截水、排水、通行、通风、采光等方面的相邻关系。
遵照依据核对
-/
def check_f13257741bc5_22 : Rule := ⟨"承包地的相邻各方，", .source, "按照", "有利生产、团结互助、公平合理的精神", "处理截水、排水、通行、通风、采光等方面的相邻关系"⟩
theorem rule_f13257741bc5_22 (e : Evidence) :
    review check_f13257741bc5_22 e = .met ↔ fulfilled check_f13257741bc5_22 e :=
  met_iff check_f13257741bc5_22 e
example : tests check_f13257741bc5_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第四条（节选）　县级以上人民政府有关部门、司法机关、人民团体、社会组织、村民委员会、居民委员会、企业事业单位，应当依照国家和省有关规定，做好反家庭暴力工作。
遵照依据核对
-/
def check_d3fa09ece13e_4 : Rule := ⟨"县级以上人民政府有关部门、司法机关、人民团体、社会组织、村民委员会、居民委员会、企业事业单位，", .source, "依照", "国家和省有关规定", "做好反家庭暴力工作"⟩
theorem rule_d3fa09ece13e_4 (e : Evidence) :
    review check_d3fa09ece13e_4 e = .met ↔ fulfilled check_d3fa09ece13e_4 e :=
  met_iff check_d3fa09ece13e_4 e
example : tests check_d3fa09ece13e_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第十八条（节选）　县级以上人民政府应当采取措施，预防和治理耕地土壤流失、污染，
明示途径核对
-/
def check_9f8569187095_18 : Rule := ⟨"县级以上人民政府", .means, "采取", "措施", "预防和治理耕地土壤流失、污染"⟩
theorem rule_9f8569187095_18 (e : Evidence) :
    review check_9f8569187095_18 e = .met ↔ fulfilled check_9f8569187095_18 e :=
  met_iff check_9f8569187095_18 e
example : tests check_9f8569187095_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第九条（节选）　土壤污染防治规划应当与生态环境分区管控方案和生态环境准入清单相衔接，
衔接关系核对
-/
def check_f81f171ae96c_9 : Rule := ⟨"土壤污染防治规划", .relation, "与", "生态环境分区管控方案和生态环境准入清单", "相衔接"⟩
theorem rule_f81f171ae96c_9 (e : Evidence) :
    review check_f81f171ae96c_9 e = .met ↔ fulfilled check_f81f171ae96c_9 e :=
  met_iff check_f81f171ae96c_9 e
example : tests check_f81f171ae96c_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第十一条（节选）　企业职工代表大会中的妇女代表比例，应当与本单位女职工比例相适应。
适应关系核对
-/
def check_a8e4bc7c704c_11 : Rule := ⟨"企业职工代表大会中的妇女代表比例，", .relation, "与", "本单位女职工比例", "相适应"⟩
theorem rule_a8e4bc7c704c_11 (e : Evidence) :
    review check_a8e4bc7c704c_11 e = .met ↔ fulfilled check_a8e4bc7c704c_11 e :=
  met_iff check_a8e4bc7c704c_11 e
example : tests check_a8e4bc7c704c_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第二十九条（节选）　县级以上人民政府应当采取措施支持妇女生育后重返工作岗位，
明示途径核对
-/
def check_a8e4bc7c704c_29 : Rule := ⟨"县级以上人民政府", .means, "采取", "措施", "支持妇女生育后重返工作岗位"⟩
theorem rule_a8e4bc7c704c_29 (e : Evidence) :
    review check_a8e4bc7c704c_29 e = .met ↔ fulfilled check_a8e4bc7c704c_29 e :=
  met_iff check_a8e4bc7c704c_29 e
example : tests check_a8e4bc7c704c_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第七条（节选）　县级以上人民政府以及有关部门应当采取多种方式，总结推广促进民营经济发展工作先进经验和典型做法，
明示途径核对
-/
def check_3156a40e9e32_7 : Rule := ⟨"县级以上人民政府以及有关部门", .means, "采取", "多种方式", "总结推广促进民营经济发展工作先进经验和典型做法"⟩
theorem rule_3156a40e9e32_7 (e : Evidence) :
    review check_3156a40e9e32_7 e = .met ↔ fulfilled check_3156a40e9e32_7 e :=
  met_iff check_3156a40e9e32_7 e
example : tests check_3156a40e9e32_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第二十六条（节选）　城市水土流失治理，应当采取植树、种草、固坡、雨水蓄渗和利用等措施，防止河、沟、渠、湖泊淤积，
明示途径核对
-/
def check_7613982e552a_26 : Rule := ⟨"城市水土流失治理，", .means, "采取", "植树、种草、固坡、雨水蓄渗和利用等措施", "防止河、沟、渠、湖泊淤积"⟩
theorem rule_7613982e552a_26 (e : Evidence) :
    review check_7613982e552a_26 e = .met ↔ fulfilled check_7613982e552a_26 e :=
  met_iff check_7613982e552a_26 e
example : tests check_7613982e552a_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第七条（节选）　公园、广场、景区等公共场所的经营者、管理者应当结合实际，为献血公益宣传活动提供便利。
结合情形核对
-/
def check_b50419df9aef_7 : Rule := ⟨"公园、广场、景区等公共场所的经营者、管理者", .circumstance, "结合", "实际", "为献血公益宣传活动提供便利"⟩
theorem rule_b50419df9aef_7 (e : Evidence) :
    review check_b50419df9aef_7 e = .met ↔ fulfilled check_b50419df9aef_7 e :=
  met_iff check_b50419df9aef_7 e
example : tests check_b50419df9aef_7 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第九条（节选）　广播电台、电视台终止，应当按照原审批程序申报，
遵照依据核对
-/
def check_a6fb4b4326b4_9 : Rule := ⟨"广播电台、电视台终止，", .source, "按照", "原审批程序", "申报"⟩
theorem rule_a6fb4b4326b4_9 (e : Evidence) :
    review check_a6fb4b4326b4_9 e = .met ↔ fulfilled check_a6fb4b4326b4_9 e :=
  met_iff check_a6fb4b4326b4_9 e
example : tests check_a6fb4b4326b4_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第三十条（节选）　开办广播电视视频点播业务，应当按照国家有关规定报批，
遵照依据核对
-/
def check_a6fb4b4326b4_30 : Rule := ⟨"开办广播电视视频点播业务，", .source, "按照", "国家有关规定", "报批"⟩
theorem rule_a6fb4b4326b4_30 (e : Evidence) :
    review check_a6fb4b4326b4_30 e = .met ↔ fulfilled check_a6fb4b4326b4_30 e :=
  met_iff check_a6fb4b4326b4_30 e
example : tests check_a6fb4b4326b4_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三十九条（节选）　施工单位应当按照工程设计要求、施工技术标准和合同的约定，对建筑材料、建筑构配件和设备进行检验，
遵照依据核对
-/
def check_7e4076edc1b0_39 : Rule := ⟨"施工单位", .source, "按照", "工程设计要求、施工技术标准和合同的约定", "对建筑材料、建筑构配件和设备进行检验"⟩
theorem rule_7e4076edc1b0_39 (e : Evidence) :
    review check_7e4076edc1b0_39 e = .met ↔ fulfilled check_7e4076edc1b0_39 e :=
  met_iff check_7e4076edc1b0_39 e
example : tests check_7e4076edc1b0_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第十一条（节选）　对不适宜赋权的事项，应当通过延伸服务窗口等方式办理，
明示途径核对
-/
def check_f9a55d8ca21e_11 : Rule := ⟨"对不适宜赋权的事项，", .means, "通过", "延伸服务窗口等方式", "办理"⟩
theorem rule_f9a55d8ca21e_11 (e : Evidence) :
    review check_f9a55d8ca21e_11 e = .met ↔ fulfilled check_f9a55d8ca21e_11 e :=
  met_iff check_f9a55d8ca21e_11 e
example : tests check_f9a55d8ca21e_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十九条（节选）　志愿服务组织安排志愿者参与志愿服务活动，应当与志愿者的年龄、知识、技能和身体状况相适应，
适应关系核对
-/
def check_66b8747fe55b_19 : Rule := ⟨"志愿服务组织安排志愿者参与志愿服务活动，", .relation, "与", "志愿者的年龄、知识、技能和身体状况", "相适应"⟩
theorem rule_66b8747fe55b_19 (e : Evidence) :
    review check_66b8747fe55b_19 e = .met ↔ fulfilled check_66b8747fe55b_19 e :=
  met_iff check_66b8747fe55b_19 e
example : tests check_66b8747fe55b_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第十二条（节选）　淮河、巢湖流域以及其他水体受污染地区的县级以上人民政府应当采取有效措施，加强对排污企业以及排污口的监督管理，
明示途径核对
-/
def check_38276d6bed22_12 : Rule := ⟨"淮河、巢湖流域以及其他水体受污染地区的县级以上人民政府", .means, "采取", "有效措施", "加强对排污企业以及排污口的监督管理"⟩
theorem rule_38276d6bed22_12 (e : Evidence) :
    review check_38276d6bed22_12 e = .met ↔ fulfilled check_38276d6bed22_12 e :=
  met_iff check_38276d6bed22_12 e
example : tests check_38276d6bed22_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十三条（节选）　景区应当按照国家标准、行业标准设置停车场、公厕、无障碍设施、通信、水电等设施以及旅游指示牌、警示牌、解说牌。
遵照依据核对
-/
def check_950f5ebbbdd9_43 : Rule := ⟨"景区", .source, "按照", "国家标准、行业标准", "设置停车场、公厕、无障碍设施、通信、水电等设施以及旅游指示牌、警示牌、解说牌"⟩
theorem rule_950f5ebbbdd9_43 (e : Evidence) :
    review check_950f5ebbbdd9_43 e = .met ↔ fulfilled check_950f5ebbbdd9_43 e :=
  met_iff check_950f5ebbbdd9_43 e
example : tests check_950f5ebbbdd9_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十六条（节选）　对已有铁塔、站址应当采取措施，完善共享机制。
明示途径核对
-/
def check_679c8df46a00_26 : Rule := ⟨"对已有铁塔、站址", .means, "采取", "措施", "完善共享机制"⟩
theorem rule_679c8df46a00_26 (e : Evidence) :
    review check_679c8df46a00_26 e = .met ↔ fulfilled check_679c8df46a00_26 e :=
  met_iff check_679c8df46a00_26 e
example : tests check_679c8df46a00_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第二十条（节选）　各级机关国内公务接待应当按照规定的接待范围和标准执行。
遵照依据核对
-/
def check_2aa9dca3357f_20 : Rule := ⟨"各级机关国内公务接待", .source, "按照", "规定的接待范围和标准", "执行"⟩
theorem rule_2aa9dca3357f_20 (e : Evidence) :
    review check_2aa9dca3357f_20 e = .met ↔ fulfilled check_2aa9dca3357f_20 e :=
  met_iff check_2aa9dca3357f_20 e
example : tests check_2aa9dca3357f_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第二十八条（节选）　银行、保险等金融机构应当按照国家有关规定，为林业发展提供信贷、保险支持，
遵照依据核对
-/
def check_bad1e7055965_28 : Rule := ⟨"银行、保险等金融机构", .source, "按照", "国家有关规定", "为林业发展提供信贷、保险支持"⟩
theorem rule_bad1e7055965_28 (e : Evidence) :
    review check_bad1e7055965_28 e = .met ↔ fulfilled check_bad1e7055965_28 e :=
  met_iff check_bad1e7055965_28 e
example : tests check_bad1e7055965_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第十六条（节选）　普通小学、初级中等学校应当按照就近、便利的原则，接收能适应普通学校学习生活的残疾儿童、少年入学，
遵照依据核对
-/
def check_37b92f9c4313_16 : Rule := ⟨"普通小学、初级中等学校", .source, "按照", "就近、便利的原则", "接收能适应普通学校学习生活的残疾儿童、少年入学"⟩
theorem rule_37b92f9c4313_16 (e : Evidence) :
    review check_37b92f9c4313_16 e = .met ↔ fulfilled check_37b92f9c4313_16 e :=
  met_iff check_37b92f9c4313_16 e
example : tests check_37b92f9c4313_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十一条（节选）　有清真饮食习惯的少数民族人口相对较多的居住区和旅游区、学校、医院、高速公路服务区等管理单位，应当采取有效措施保障清真餐饮服务，
明示途径核对
-/
def check_0c2e78fc951c_31 : Rule := ⟨"有清真饮食习惯的少数民族人口相对较多的居住区和旅游区、学校、医院、高速公路服务区等管理单位，", .means, "采取", "有效措施", "保障清真餐饮服务"⟩
theorem rule_0c2e78fc951c_31 (e : Evidence) :
    review check_0c2e78fc951c_31 e = .met ↔ fulfilled check_0c2e78fc951c_31 e :=
  met_iff check_0c2e78fc951c_31 e
example : tests check_0c2e78fc951c_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第十九条（节选）　气象灾害监测、预警设施因不可抗力因素遭受破坏时，当地人民政府应当采取紧急措施，组织修复。
明示途径核对
-/
def check_bbd810c42320_19 : Rule := ⟨"气象灾害监测、预警设施因不可抗力因素遭受破坏时，当地人民政府", .means, "采取", "紧急措施", "组织修复"⟩
theorem rule_bbd810c42320_19 (e : Evidence) :
    review check_bbd810c42320_19 e = .met ↔ fulfilled check_bbd810c42320_19 e :=
  met_iff check_bbd810c42320_19 e
example : tests check_bbd810c42320_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第十一条（节选）　气象探测设施和探测环境因不可抗力因素遭受破坏时，当地人民政府和气象主管机构应当采取紧急措施，组织力量修复，
明示途径核对
-/
def check_76b96af48ee4_11 : Rule := ⟨"气象探测设施和探测环境因不可抗力因素遭受破坏时，当地人民政府和气象主管机构", .means, "采取", "紧急措施", "组织力量修复"⟩
theorem rule_76b96af48ee4_11 (e : Evidence) :
    review check_76b96af48ee4_11 e = .met ↔ fulfilled check_76b96af48ee4_11 e :=
  met_iff check_76b96af48ee4_11 e
example : tests check_76b96af48ee4_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第二十九条（节选）　船舶安全航速应当根据能见度、通航密度、船舶操纵性能和风、浪、水流、船路状况以及周围环境等主要因素决定。
遵照依据核对
-/
def check_ecdabc431c35_29 : Rule := ⟨"船舶安全航速", .source, "根据", "能见度、通航密度、船舶操纵性能和风、浪、水流、船路状况以及周围环境等主要因素", "决定"⟩
theorem rule_ecdabc431c35_29 (e : Evidence) :
    review check_ecdabc431c35_29 e = .met ↔ fulfilled check_ecdabc431c35_29 e :=
  met_iff check_ecdabc431c35_29 e
example : tests check_ecdabc431c35_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第十七条（节选）　县级以上人民政府市场监督管理、国有资产监督管理、工业和信息化、税务等有关部门应当按照各自职责，对市场经营管理人员和经营者进行法治宣传教育和培训，
遵照依据核对
-/
def check_2c3c4f340eb3_17 : Rule := ⟨"县级以上人民政府市场监督管理、国有资产监督管理、工业和信息化、税务等有关部门", .source, "按照", "各自职责", "对市场经营管理人员和经营者进行法治宣传教育和培训"⟩
theorem rule_2c3c4f340eb3_17 (e : Evidence) :
    review check_2c3c4f340eb3_17 e = .met ↔ fulfilled check_2c3c4f340eb3_17 e :=
  met_iff check_2c3c4f340eb3_17 e
example : tests check_2c3c4f340eb3_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第十条（节选）　修改湖泊保护规划，应当按照规划编制程序经原批准机关批准。
遵照依据核对
-/
def check_859254ef0180_10 : Rule := ⟨"修改湖泊保护规划，", .source, "按照", "规划", "编制程序经原批准机关批准"⟩
theorem rule_859254ef0180_10 (e : Evidence) :
    review check_859254ef0180_10 e = .met ↔ fulfilled check_859254ef0180_10 e :=
  met_iff check_859254ef0180_10 e
example : tests check_859254ef0180_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十五条（节选）　对已经分类投放的生活垃圾，应当按照规定分类收集、分类运输、分类处理。
遵照依据核对
-/
def check_10eb88f5813f_25 : Rule := ⟨"对已经分类投放的生活垃圾，", .source, "按照", "规定分类", "收集、分类运输、分类处理"⟩
theorem rule_10eb88f5813f_25 (e : Evidence) :
    review check_10eb88f5813f_25 e = .met ↔ fulfilled check_10eb88f5813f_25 e :=
  met_iff check_10eb88f5813f_25 e
example : tests check_10eb88f5813f_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十六条（节选）　采矿权人应当按照国家有关规定提取矿区生态修复费用，专门用于矿区生态修复，
遵照依据核对
-/
def check_113bc7058f59_16 : Rule := ⟨"采矿权人", .source, "按照", "国家有关规定提取矿区生态修复费用", "专门用于矿区生态修复"⟩
theorem rule_113bc7058f59_16 (e : Evidence) :
    review check_113bc7058f59_16 e = .met ↔ fulfilled check_113bc7058f59_16 e :=
  met_iff check_113bc7058f59_16 e
example : tests check_113bc7058f59_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十一条（节选）　医疗卫生机构、公园、商场、机场、车站、码头、体育场馆、影剧院、风景名胜区等各类公共场所的经营管理单位，应当根据各自特点，面向公众开展经常性的科普宣传。
遵照依据核对
-/
def check_253f3f6f4997_31 : Rule := ⟨"医疗卫生机构、公园、商场、机场、车站、码头、体育场馆、影剧院、风景名胜区等各类公共场所的经营管理单位，", .source, "根据", "各自特点", "面向公众开展经常性的科普宣传"⟩
theorem rule_253f3f6f4997_31 (e : Evidence) :
    review check_253f3f6f4997_31 e = .met ↔ fulfilled check_253f3f6f4997_31 e :=
  met_iff check_253f3f6f4997_31 e
example : tests check_253f3f6f4997_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十八条（节选）　有关部门应当依照国家和省有关规定，把好政治关、史实关。
遵照依据核对
-/
def check_e62c607305a7_28 : Rule := ⟨"有关部门", .source, "依照", "国家和省有关规定", "把好政治关、史实关"⟩
theorem rule_e62c607305a7_28 (e : Evidence) :
    review check_e62c607305a7_28 e = .met ↔ fulfilled check_e62c607305a7_28 e :=
  met_iff check_e62c607305a7_28 e
example : tests check_e62c607305a7_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十二条（节选）　广播、电视、报刊、网络等媒体应当通过多种形式宣传老年教育，
明示途径核对
-/
def check_43e4e6395104_12 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "通过", "多种形式", "宣传老年教育"⟩
theorem rule_43e4e6395104_12 (e : Evidence) :
    review check_43e4e6395104_12 e = .met ↔ fulfilled check_43e4e6395104_12 e :=
  met_iff check_43e4e6395104_12 e
example : tests check_43e4e6395104_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第十条（节选）　城乡规划的编制、重大建设项目的布局、城镇规模、产业结构应当与当地的水资源条件相适应。
适应关系核对
-/
def check_bbd6fd231906_10 : Rule := ⟨"城乡规划的编制、重大建设项目的布局、城镇规模、产业结构", .relation, "与", "当地的水资源条件", "相适应"⟩
theorem rule_bbd6fd231906_10 (e : Evidence) :
    review check_bbd6fd231906_10 e = .met ↔ fulfilled check_bbd6fd231906_10 e :=
  met_iff check_bbd6fd231906_10 e
example : tests check_bbd6fd231906_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第十八条（节选）　取得取水许可证的单位和个人，应当按照单位产品的用水定额核定取水量，
遵照依据核对
-/
def check_bbd6fd231906_18 : Rule := ⟨"取得取水许可证的单位和个人，", .source, "按照", "单位产品的用水定额", "核定取水量"⟩
theorem rule_bbd6fd231906_18 (e : Evidence) :
    review check_bbd6fd231906_18 e = .met ↔ fulfilled check_bbd6fd231906_18 e :=
  met_iff check_bbd6fd231906_18 e
example : tests check_bbd6fd231906_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十一条（节选）　船舶含油污水、生活污水等应当按照国家相关规定收集、贮存。
遵照依据核对
-/
def check_a0207cd7bf41_21 : Rule := ⟨"船舶含油污水、生活污水等", .source, "按照", "国家相关规定", "收集、贮存"⟩
theorem rule_a0207cd7bf41_21 (e : Evidence) :
    review check_a0207cd7bf41_21 e = .met ↔ fulfilled check_a0207cd7bf41_21 e :=
  met_iff check_a0207cd7bf41_21 e
example : tests check_a0207cd7bf41_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十八条（节选）　设区的市、县级人民政府应当采取措施，有计划地组织有关部门对已经建成的建设工程进行抗震性能检查。
明示途径核对
-/
def check_ef08af2fbc0a_18 : Rule := ⟨"设区的市、县级人民政府", .means, "采取", "措施", "有计划地组织有关部门对已经建成的建设工程进行抗震性能检查"⟩
theorem rule_ef08af2fbc0a_18 (e : Evidence) :
    review check_ef08af2fbc0a_18 e = .met ↔ fulfilled check_ef08af2fbc0a_18 e :=
  met_iff check_ef08af2fbc0a_18 e
example : tests check_ef08af2fbc0a_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第三十条（节选）　用人单位与劳动者应当按照集体合同的约定，全面履行各自义务。
遵照依据核对
-/
def check_cd8f31594cfb_30 : Rule := ⟨"用人单位与劳动者", .source, "按照", "集体合同的约定", "全面履行各自义务"⟩
theorem rule_cd8f31594cfb_30 (e : Evidence) :
    review check_cd8f31594cfb_30 e = .met ↔ fulfilled check_cd8f31594cfb_30 e :=
  met_iff check_cd8f31594cfb_30 e
example : tests check_cd8f31594cfb_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第十八条（节选）　非煤矿山企业应当按照审查通过的设计文件确定的生产能力、生产强度和生产定员组织生产。
遵照依据核对
-/
def check_9a6a6185dab3_18 : Rule := ⟨"非煤矿山企业", .source, "按照", "审查通过的设计文件", "确定的生产能力、生产强度和生产定员组织生产"⟩
theorem rule_9a6a6185dab3_18 (e : Evidence) :
    review check_9a6a6185dab3_18 e = .met ↔ fulfilled check_9a6a6185dab3_18 e :=
  met_iff check_9a6a6185dab3_18 e
example : tests check_9a6a6185dab3_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第十六条（节选）　建筑物的风格、高度、体量、色调等应当与该区域的传统文化相协调。
协调关系核对
-/
def check_68013b865e6c_16 : Rule := ⟨"建筑物的风格、高度、体量、色调等", .relation, "与", "该区域的传统文化", "相协调"⟩
theorem rule_68013b865e6c_16 (e : Evidence) :
    review check_68013b865e6c_16 e = .met ↔ fulfilled check_68013b865e6c_16 e :=
  met_iff check_68013b865e6c_16 e
example : tests check_68013b865e6c_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第八条（节选）　政府性基金项目的设立，应当依据法律、行政法规以及国务院和国务院财政部门的规定执行。
遵照依据核对
-/
def check_375558b297a5_8 : Rule := ⟨"政府性基金项目的设立，", .source, "依据", "法律、行政法规以及国务院和国务院财政部门的规定", "执行"⟩
theorem rule_375558b297a5_8 (e : Evidence) :
    review check_375558b297a5_8 e = .met ↔ fulfilled check_375558b297a5_8 e :=
  met_iff check_375558b297a5_8 e
example : tests check_375558b297a5_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十三条（节选）　各级人民政府和执收单位应当根据历年非税收入情况和预算年度收入增减变化因素，将所有非税收入纳入地方预决算和部门预决算统一编制，
遵照依据核对
-/
def check_375558b297a5_23 : Rule := ⟨"各级人民政府和执收单位", .source, "根据", "历年非税收入情况和预算年度收入增减变化因素", "将所有非税收入纳入地方预决算和部门预决算统一编制"⟩
theorem rule_375558b297a5_23 (e : Evidence) :
    review check_375558b297a5_23 e = .met ↔ fulfilled check_375558b297a5_23 e :=
  met_iff check_375558b297a5_23 e
example : tests check_375558b297a5_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第三条（节选）　预算审查监督应当按照规范、完整、科学、透明的原则进行。
遵照依据核对
-/
def check_b59635758246_3 : Rule := ⟨"预算审查监督", .source, "按照", "规范、完整、科学、透明的原则", "进行"⟩
theorem rule_b59635758246_3 (e : Evidence) :
    review check_b59635758246_3 e = .met ↔ fulfilled check_b59635758246_3 e :=
  met_iff check_b59635758246_3 e
example : tests check_b59635758246_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第四十三条（节选）　进行地下勘探、采矿、工程降排水、地下空间和地下热水资源的开发利用等可能干扰地下含水层的活动，应当采取防护性措施，防止地下水污染。
明示途径核对
-/
def check_f2a9deaf6849_43 : Rule := ⟨"进行地下勘探、采矿、工程降排水、地下空间和地下热水资源的开发利用等可能干扰地下含水层的活动，", .means, "采取", "防护性措施", "防止地下水污染"⟩
theorem rule_f2a9deaf6849_43 (e : Evidence) :
    review check_f2a9deaf6849_43 e = .met ↔ fulfilled check_f2a9deaf6849_43 e :=
  met_iff check_f2a9deaf6849_43 e
example : tests check_f2a9deaf6849_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十五条（节选）　管委会应当根据保护环境和恢复生态的需要，对重要景区、景点实行定期封闭轮休。
遵照依据核对
-/
def check_f60178427837_15 : Rule := ⟨"管委会", .source, "根据", "保护环境和恢复生态的需要", "对重要景区、景点实行定期封闭轮休"⟩
theorem rule_f60178427837_15 (e : Evidence) :
    review check_f60178427837_15 e = .met ↔ fulfilled check_f60178427837_15 e :=
  met_iff check_f60178427837_15 e
example : tests check_f60178427837_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
