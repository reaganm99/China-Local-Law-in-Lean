import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第二十四条（节选）　省人民政府水行政主管部门制定乌江流域水量分配方案，应当与国务院水行政主管部门制定的水量分配方案相协调，
协调关系核对
-/
def check_560d0390d2af_24 : Rule := ⟨"省人民政府水行政主管部门制定乌江流域水量分配方案，", .relation, "与", "国务院水行政主管部门制定的水量分配方案", "相协调"⟩
theorem rule_560d0390d2af_24 (e : Evidence) :
    review check_560d0390d2af_24 e = .met ↔ fulfilled check_560d0390d2af_24 e :=
  met_iff check_560d0390d2af_24 e
example : tests check_560d0390d2af_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第三十三条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_560d0390d2af_33 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_560d0390d2af_33 (e : Evidence) :
    review check_560d0390d2af_33 e = .met ↔ fulfilled check_560d0390d2af_33 e :=
  met_iff check_560d0390d2af_33 e
example : tests check_560d0390d2af_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第四十条（节选）　乌江流域县级以上人民政府应当根据城镇排水与污水处理规划，有计划地组织建设城镇污水处理设施、再生水利用设施和与其相配套的城镇排水管网，
遵照依据核对
-/
def check_560d0390d2af_40 : Rule := ⟨"乌江流域县级以上人民政府", .source, "根据", "城镇排水与污水处理规划", "有计划地组织建设城镇污水处理设施、再生水利用设施和与其相配套的城镇排水管网"⟩
theorem rule_560d0390d2af_40 (e : Evidence) :
    review check_560d0390d2af_40 e = .met ↔ fulfilled check_560d0390d2af_40 e :=
  met_iff check_560d0390d2af_40 e
example : tests check_560d0390d2af_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第十四条（节选）　县级以上人民政府应当按照数字乡村建设的要求，遵照实用、节俭、符合农民生产生活需要和社会治理要求的原则，
遵照依据核对
-/
def check_3d4c7a530326_14 : Rule := ⟨"县级以上人民政府", .source, "按照", "数字乡村建设的要求", "遵照实用、节俭、符合农民生产生活需要和社会治理要求的原则"⟩
theorem rule_3d4c7a530326_14 (e : Evidence) :
    review check_3d4c7a530326_14 e = .met ↔ fulfilled check_3d4c7a530326_14 e :=
  met_iff check_3d4c7a530326_14 e
example : tests check_3d4c7a530326_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十二条（节选）　广播、电视、报刊、互联网等媒体应当通过专题专栏、公益广告、纪录片、宣传片、文艺节目等方式，宣传优秀民族文化。
明示途径核对
-/
def check_e4d9db9a20ae_42 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .means, "通过", "专题专栏、公益广告、纪录片、宣传片、文艺节目等方式", "宣传优秀民族文化"⟩
theorem rule_e4d9db9a20ae_42 (e : Evidence) :
    review check_e4d9db9a20ae_42 e = .met ↔ fulfilled check_e4d9db9a20ae_42 e :=
  met_iff check_e4d9db9a20ae_42 e
example : tests check_e4d9db9a20ae_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第四十六条（节选）　新建、改建、扩建居住社区，应当按照国家有关规定，同步规划、设计、建设用于居民日常健身的配套体育场地设施，
遵照依据核对
-/
def check_c455b91e5b79_46 : Rule := ⟨"新建、改建、扩建居住社区，", .source, "按照", "国家有关规定", "同步规划、设计、建设用于居民日常健身的配套体育场地设施"⟩
theorem rule_c455b91e5b79_46 (e : Evidence) :
    review check_c455b91e5b79_46 e = .met ↔ fulfilled check_c455b91e5b79_46 e :=
  met_iff check_c455b91e5b79_46 e
example : tests check_c455b91e5b79_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第六条（节选）　供销合作社应当按照政府授权履行相应的职能，完成政府委托的任务，
遵照依据核对
-/
def check_8cb4a4378733_6 : Rule := ⟨"供销合作社", .source, "按照", "政府授权履行相应的职能", "完成政府委托的任务"⟩
theorem rule_8cb4a4378733_6 (e : Evidence) :
    review check_8cb4a4378733_6 e = .met ↔ fulfilled check_8cb4a4378733_6 e :=
  met_iff check_8cb4a4378733_6 e
example : tests check_8cb4a4378733_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第十条（节选）　公共信息基础设施建设，应当按照资源共享的原则，实现互联互通。
遵照依据核对
-/
def check_ad01ba2e01b0_10 : Rule := ⟨"公共信息基础设施建设，", .source, "按照", "资源共享的原则", "实现互联互通"⟩
theorem rule_ad01ba2e01b0_10 (e : Evidence) :
    review check_ad01ba2e01b0_10 e = .met ↔ fulfilled check_ad01ba2e01b0_10 e :=
  met_iff check_ad01ba2e01b0_10 e
example : tests check_ad01ba2e01b0_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第十条（节选）　市州、县级人民政府应当结合本地实际，培育和巩固当地特色阅读品牌。
结合情形核对
-/
def check_7fc973665ef2_10 : Rule := ⟨"市州、县级人民政府", .circumstance, "结合", "本地实际", "培育和巩固当地特色阅读品牌"⟩
theorem rule_7fc973665ef2_10 (e : Evidence) :
    review check_7fc973665ef2_10 e = .met ↔ fulfilled check_7fc973665ef2_10 e :=
  met_iff check_7fc973665ef2_10 e
example : tests check_7fc973665ef2_10 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第二十六条（节选）　乡镇（街道）、村（社区）图书馆（室）应当根据当地经济发展水平，逐年增加文献总量，
遵照依据核对
-/
def check_3b1abaed1961_26 : Rule := ⟨"乡镇（街道）、村（社区）图书馆（室）", .source, "根据", "当地经济发展水平", "逐年增加文献总量"⟩
theorem rule_3b1abaed1961_26 (e : Evidence) :
    review check_3b1abaed1961_26 e = .met ↔ fulfilled check_3b1abaed1961_26 e :=
  met_iff check_3b1abaed1961_26 e
example : tests check_3b1abaed1961_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十五条（节选）　公路建设用地应当按照有关法律、行政法规的规定办理。
遵照依据核对
-/
def check_fe13ece2359a_15 : Rule := ⟨"公路建设用地", .source, "按照", "有关法律、行政法规的规定", "办理"⟩
theorem rule_fe13ece2359a_15 (e : Evidence) :
    review check_fe13ece2359a_15 e = .met ↔ fulfilled check_fe13ece2359a_15 e :=
  met_iff check_fe13ece2359a_15 e
example : tests check_fe13ece2359a_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十五条（节选）　二级以上技术等级的农村公路（含大型以上桥梁和隧道工程）项目应当按照国家有关规定，分初步设计和施工图设计两个阶段进行；
遵照依据核对
-/
def check_fe13ece2359a_45 : Rule := ⟨"二级以上技术等级的农村公路（含大型以上桥梁和隧道工程）项目", .source, "按照", "国家有关规定", "分初步设计和施工图设计两个阶段进行"⟩
theorem rule_fe13ece2359a_45 (e : Evidence) :
    review check_fe13ece2359a_45 e = .met ↔ fulfilled check_fe13ece2359a_45 e :=
  met_iff check_fe13ece2359a_45 e
example : tests check_fe13ece2359a_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三条（节选）　养老服务发展应当与经济社会发展水平相适应，
适应关系核对
-/
def check_452161a4cf5b_3 : Rule := ⟨"养老服务发展", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_452161a4cf5b_3 (e : Evidence) :
    review check_452161a4cf5b_3 e = .met ↔ fulfilled check_452161a4cf5b_3 e :=
  met_iff check_452161a4cf5b_3 e
example : tests check_452161a4cf5b_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第八条（节选）　排放噪声的单位和个人应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_b581e6e7ef0b_8 : Rule := ⟨"排放噪声的单位和个人", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_b581e6e7ef0b_8 (e : Evidence) :
    review check_b581e6e7ef0b_8 e = .met ↔ fulfilled check_b581e6e7ef0b_8 e :=
  met_iff check_b581e6e7ef0b_8 e
example : tests check_b581e6e7ef0b_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十五条（节选）　从事电子废物拆解、利用、处置的单位应当按照国家有关法律、法规规定和技术规范要求，对电子废物进行拆解、利用和处置，
遵照依据核对
-/
def check_8be41f09ca4b_45 : Rule := ⟨"从事电子废物拆解、利用、处置的单位", .source, "按照", "国家有关法律、法规规定和技术规范要求", "对电子废物进行拆解、利用和处置"⟩
theorem rule_8be41f09ca4b_45 (e : Evidence) :
    review check_8be41f09ca4b_45 e = .met ↔ fulfilled check_8be41f09ca4b_45 e :=
  met_iff check_8be41f09ca4b_45 e
example : tests check_8be41f09ca4b_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第八条（节选）　广播、电影、电视、报刊、互联网等媒体应当采取各种形式宣传国防教育，
明示途径核对
-/
def check_1cba9b5b6430_8 : Rule := ⟨"广播、电影、电视、报刊、互联网等媒体", .means, "采取", "各种形式", "宣传国防教育"⟩
theorem rule_1cba9b5b6430_8 (e : Evidence) :
    review check_1cba9b5b6430_8 e = .met ↔ fulfilled check_1cba9b5b6430_8 e :=
  met_iff check_1cba9b5b6430_8 e
example : tests check_1cba9b5b6430_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第十五条（节选）　地质灾害治理工程应当按照国家规定的勘查、设计、施工和监理程序进行。
遵照依据核对
-/
def check_fcf593e694bf_15 : Rule := ⟨"地质灾害治理工程", .source, "按照", "国家规定的勘查、设计、施工和监理程序", "进行"⟩
theorem rule_fcf593e694bf_15 (e : Evidence) :
    review check_fcf593e694bf_15 e = .met ↔ fulfilled check_fcf593e694bf_15 e :=
  met_iff check_fcf593e694bf_15 e
example : tests check_fcf593e694bf_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十二条（节选）　当地人民政府应当采取措施，对历史遗留的已被破坏的矿山地质环境，
明示途径核对
-/
def check_fcf593e694bf_22 : Rule := ⟨"当地人民政府", .means, "采取", "措施", "对历史遗留的已被破坏的矿山地质环境"⟩
theorem rule_fcf593e694bf_22 (e : Evidence) :
    review check_fcf593e694bf_22 e = .met ↔ fulfilled check_fcf593e694bf_22 e :=
  met_iff check_fcf593e694bf_22 e
example : tests check_fcf593e694bf_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第四十一条（节选）　房地产开发企业向买受人提供的住宅质量保证书和住宅使用说明书应当根据国家有关规定，载明保修单位、保修范围、保修期限、保修责任、能源消耗指标、节能措施等内容。
遵照依据核对
-/
def check_ccc6e08697fc_41 : Rule := ⟨"房地产开发企业向买受人提供的住宅质量保证书和住宅使用说明书", .source, "根据", "国家有关规定", "载明保修单位、保修范围、保修期限、保修责任、能源消耗指标、节能措施等内容"⟩
theorem rule_ccc6e08697fc_41 (e : Evidence) :
    review check_ccc6e08697fc_41 e = .met ↔ fulfilled check_ccc6e08697fc_41 e :=
  met_iff check_ccc6e08697fc_41 e
example : tests check_ccc6e08697fc_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五条（节选）　脱贫攻坚应当与区域发展相结合，
结合关系核对
-/
def check_fbfe4831ebdb_5 : Rule := ⟨"脱贫攻坚", .relation, "与", "区域发展", "相结合"⟩
theorem rule_fbfe4831ebdb_5 (e : Evidence) :
    review check_fbfe4831ebdb_5 e = .met ↔ fulfilled check_fbfe4831ebdb_5 e :=
  met_iff check_fbfe4831ebdb_5 e
example : tests check_fbfe4831ebdb_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第二十六条（节选）　易地扶贫搬迁应当与其他扶贫措施相衔接，
衔接关系核对
-/
def check_fbfe4831ebdb_26 : Rule := ⟨"易地扶贫搬迁", .relation, "与", "其他扶贫措施", "相衔接"⟩
theorem rule_fbfe4831ebdb_26 (e : Evidence) :
    review check_fbfe4831ebdb_26 e = .met ↔ fulfilled check_fbfe4831ebdb_26 e :=
  met_iff check_fbfe4831ebdb_26 e
example : tests check_fbfe4831ebdb_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十四条（节选）　相关单位应当根据定点扶贫部门和单位的行业特点和资源优势，合理编制定点扶贫规划和年度工作计划，
遵照依据核对
-/
def check_fbfe4831ebdb_34 : Rule := ⟨"相关单位", .source, "根据", "定点扶贫部门和单位的行业特点和资源优势", "合理编制定点扶贫规划和年度工作计划"⟩
theorem rule_fbfe4831ebdb_34 (e : Evidence) :
    review check_fbfe4831ebdb_34 e = .met ↔ fulfilled check_fbfe4831ebdb_34 e :=
  met_iff check_fbfe4831ebdb_34 e
example : tests check_fbfe4831ebdb_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十八条（节选）　公共数据平台、企业数据中心等集中式大数据存储中心，应当根据国家相关技术标准、规范要求和保障数据安全需要，科学选址，
遵照依据核对
-/
def check_a29264758ec6_18 : Rule := ⟨"公共数据平台、企业数据中心等集中式大数据存储中心，", .source, "根据", "国家相关技术标准、规范要求和保障数据安全需要", "科学选址"⟩
theorem rule_a29264758ec6_18 (e : Evidence) :
    review check_a29264758ec6_18 e = .met ↔ fulfilled check_a29264758ec6_18 e :=
  met_iff check_a29264758ec6_18 e
example : tests check_a29264758ec6_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十六条（节选）　各级人民政府及有关部门和公共机构、公共服务企业因信息公开、数据开放以及公示、公告等需要公布企业、个人数据的，应当采取脱密、脱敏等措施，防止泄露国家秘密、商业秘密和个人信息。
明示途径核对
-/
def check_a29264758ec6_26 : Rule := ⟨"各级人民政府及有关部门和公共机构、公共服务企业因信息公开、数据开放以及公示、公告等需要公布企业、个人数据的，", .means, "采取", "脱密、脱敏等措施", "防止泄露国家秘密、商业秘密和个人信息"⟩
theorem rule_a29264758ec6_26 (e : Evidence) :
    review check_a29264758ec6_26 e = .met ↔ fulfilled check_a29264758ec6_26 e :=
  met_iff check_a29264758ec6_26 e
example : tests check_a29264758ec6_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十六条（节选）　煤炭、水泥、石灰、石膏、砂土等易产生扬尘的物料的贮存、运输应当采取有效措施防止扬尘。
明示途径核对
-/
def check_af8aece8f9ad_56 : Rule := ⟨"煤炭、水泥、石灰、石膏、砂土等易产生扬尘的物料的贮存、运输", .means, "采取", "有效措施", "防止扬尘"⟩
theorem rule_af8aece8f9ad_56 (e : Evidence) :
    review check_af8aece8f9ad_56 e = .met ↔ fulfilled check_af8aece8f9ad_56 e :=
  met_iff check_af8aece8f9ad_56 e
example : tests check_af8aece8f9ad_56 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第四十五条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_e614d2d8eabb_45 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_e614d2d8eabb_45 (e : Evidence) :
    review check_e614d2d8eabb_45 e = .met ↔ fulfilled check_e614d2d8eabb_45 e :=
  met_iff check_e614d2d8eabb_45 e
example : tests check_e614d2d8eabb_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十三条（节选）　本省应当采取措施支持女性人才成长，
明示途径核对
-/
def check_8c87335f528a_13 : Rule := ⟨"本省", .means, "采取", "措施", "支持女性人才成长"⟩
theorem rule_8c87335f528a_13 (e : Evidence) :
    review check_8c87335f528a_13 e = .met ↔ fulfilled check_8c87335f528a_13 e :=
  met_iff check_8c87335f528a_13 e
example : tests check_8c87335f528a_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十四条（节选）　企业事业单位职工代表大会中的女职工代表所占比例，应当与本单位女职工所占比例相适应。
适应关系核对
-/
def check_8c87335f528a_14 : Rule := ⟨"企业事业单位职工代表大会中的女职工代表所占比例，", .relation, "与", "本单位女职工所占比例", "相适应"⟩
theorem rule_8c87335f528a_14 (e : Evidence) :
    review check_8c87335f528a_14 e = .met ↔ fulfilled check_8c87335f528a_14 e :=
  met_iff check_8c87335f528a_14 e
example : tests check_8c87335f528a_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第七十三条（节选）　国外及港澳台地区的组织和个人在本省行政区域内从事建设工程活动，应当按照国家有关规定管理，
遵照依据核对
-/
def check_314e16b7b217_73 : Rule := ⟨"国外及港澳台地区的组织和个人在本省行政区域内从事建设工程活动，", .source, "按照", "国家有关规定", "管理"⟩
theorem rule_314e16b7b217_73 (e : Evidence) :
    review check_314e16b7b217_73 e = .met ↔ fulfilled check_314e16b7b217_73 e :=
  met_iff check_314e16b7b217_73 e
example : tests check_314e16b7b217_73 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二十一条（节选）　教育行政部门、学校主管部门、学校及其他教育机构，应当按照使用与培训相结合的原则，制定教师培训规划和计划，
遵照依据核对
-/
def check_94309a0da2f0_21 : Rule := ⟨"教育行政部门、学校主管部门、学校及其他教育机构，", .source, "按照", "使用与培训相结合的原则", "制定教师培训规划和计划"⟩
theorem rule_94309a0da2f0_21 (e : Evidence) :
    review check_94309a0da2f0_21 e = .met ↔ fulfilled check_94309a0da2f0_21 e :=
  met_iff check_94309a0da2f0_21 e
example : tests check_94309a0da2f0_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十五条（节选）　供水、供电、燃气、银行、邮政、通信等经营者应当根据经营服务范围和规模，合理布局服务网点，
遵照依据核对
-/
def check_0b7bbd2bd614_25 : Rule := ⟨"供水、供电、燃气、银行、邮政、通信等经营者", .source, "根据", "经营服务范围和规模", "合理布局服务网点"⟩
theorem rule_0b7bbd2bd614_25 (e : Evidence) :
    review check_0b7bbd2bd614_25 e = .met ↔ fulfilled check_0b7bbd2bd614_25 e :=
  met_iff check_0b7bbd2bd614_25 e
example : tests check_0b7bbd2bd614_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十条（节选）　各级人民政府及有关部门、精神文明建设工作指导机构应当通过开办市民学校、农民夜校、家长学校、道德讲堂等方式，开展中华民族优秀传统文化、传统美德、社会公德、职业道德、家庭美德、个人品德以及法律法规、职业技能等宣传教育，
明示途径核对
-/
def check_0b7bbd2bd614_40 : Rule := ⟨"各级人民政府及有关部门、精神文明建设工作指导机构", .means, "通过", "开办市民学校、农民夜校、家长学校、道德讲堂等方式", "开展中华民族优秀传统文化、传统美德、社会公德、职业道德、家庭美德、个人品德以及法律法规、职业技能等宣传教育"⟩
theorem rule_0b7bbd2bd614_40 (e : Evidence) :
    review check_0b7bbd2bd614_40 e = .met ↔ fulfilled check_0b7bbd2bd614_40 e :=
  met_iff check_0b7bbd2bd614_40 e
example : tests check_0b7bbd2bd614_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三十六条（节选）　包价旅游合同应当采用书面形式，载明法律、法规规定的事项以及旅游安全、导游服务内容等事项。
明示途径核对
-/
def check_c368abf7ef45_36 : Rule := ⟨"包价旅游合同", .means, "采用", "书面形式", "载明法律、法规规定的事项以及旅游安全、导游服务内容等事项"⟩
theorem rule_c368abf7ef45_36 (e : Evidence) :
    review check_c368abf7ef45_36 e = .met ↔ fulfilled check_c368abf7ef45_36 e :=
  met_iff check_c368abf7ef45_36 e
example : tests check_c368abf7ef45_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十条（节选）　各级人民政府应当采取措施，引导和鼓励农村劳动力在当地就业创业，
明示途径核对
-/
def check_fa3cc8e38677_20 : Rule := ⟨"各级人民政府", .means, "采取", "措施", "引导和鼓励农村劳动力在当地就业创业"⟩
theorem rule_fa3cc8e38677_20 (e : Evidence) :
    review check_fa3cc8e38677_20 e = .met ↔ fulfilled check_fa3cc8e38677_20 e :=
  met_iff check_fa3cc8e38677_20 e
example : tests check_fa3cc8e38677_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十九条（节选）　垃圾的投放、收集、贮存、运输、处理等环节应当采取有效措施防止扬散、流失和渗漏，
明示途径核对
-/
def check_11dd5901e280_19 : Rule := ⟨"垃圾的投放、收集、贮存、运输、处理等环节", .means, "采取", "有效措施", "防止扬散、流失和渗漏"⟩
theorem rule_11dd5901e280_19 (e : Evidence) :
    review check_11dd5901e280_19 e = .met ↔ fulfilled check_11dd5901e280_19 e :=
  met_iff check_11dd5901e280_19 e
example : tests check_11dd5901e280_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十八条（节选）　国家档案馆应当依照《中华人民共和国档案法》的有关规定，分期分批向社会开放档案，
遵照依据核对
-/
def check_97a7792f7b11_28 : Rule := ⟨"国家档案馆", .source, "依照", "《中华人民共和国档案法》的有关规定", "分期分批向社会开放档案"⟩
theorem rule_97a7792f7b11_28 (e : Evidence) :
    review check_97a7792f7b11_28 e = .met ↔ fulfilled check_97a7792f7b11_28 e :=
  met_iff check_97a7792f7b11_28 e
example : tests check_97a7792f7b11_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第三十一条（节选）　经营者应当按照国家规定标准设置游览路线、卫生、环保设施、森林防火、安全警示等标识。
遵照依据核对
-/
def check_3449659e2555_31 : Rule := ⟨"经营者", .source, "按照", "国家规定标准", "设置游览路线、卫生、环保设施、森林防火、安全警示等标识"⟩
theorem rule_3449659e2555_31 (e : Evidence) :
    review check_3449659e2555_31 e = .met ↔ fulfilled check_3449659e2555_31 e :=
  met_iff check_3449659e2555_31 e
example : tests check_3449659e2555_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四十一条（节选）　县级以上人民政府应当根据城镇排水与污水处理规划，有计划地组织建设城镇污水处理设施、再生水利用设施和与其相配套的城镇排水管网、污泥无害化处理处置设施；
遵照依据核对
-/
def check_065fd24002b8_41 : Rule := ⟨"县级以上人民政府", .source, "根据", "城镇排水与污水处理规划", "有计划地组织建设城镇污水处理设施、再生水利用设施和与其相配套的城镇排水管网、污泥无害化处理处置设施"⟩
theorem rule_065fd24002b8_41 (e : Evidence) :
    review check_065fd24002b8_41 e = .met ↔ fulfilled check_065fd24002b8_41 e :=
  met_iff check_065fd24002b8_41 e
example : tests check_065fd24002b8_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第十二条（节选）　国民经济和社会发展规划、城乡规划的编制，重大建设项目、工业聚集区、产业园区的布局，应当与当地水资源的承载能力和防洪要求相适应，
适应关系核对
-/
def check_1f2bc661ef49_12 : Rule := ⟨"国民经济和社会发展规划、城乡规划的编制，重大建设项目、工业聚集区、产业园区的布局，", .relation, "与", "当地水资源的承载能力和防洪要求", "相适应"⟩
theorem rule_1f2bc661ef49_12 (e : Evidence) :
    review check_1f2bc661ef49_12 e = .met ↔ fulfilled check_1f2bc661ef49_12 e :=
  met_iff check_1f2bc661ef49_12 e
example : tests check_1f2bc661ef49_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十六条（节选）　工程建设项目涉及多项测绘服务的，应当按照国家和省的有关规定，统一测绘基准、技术规范和标准，
遵照依据核对
-/
def check_67148e06e594_16 : Rule := ⟨"工程建设项目涉及多项测绘服务的，", .source, "按照", "国家和省的有关规定", "统一测绘基准、技术规范和标准"⟩
theorem rule_67148e06e594_16 (e : Evidence) :
    review check_67148e06e594_16 e = .met ↔ fulfilled check_67148e06e594_16 e :=
  met_iff check_67148e06e594_16 e
example : tests check_67148e06e594_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四条（节选）　在本省行政区域内进行经济建设、政治建设、文化建设、社会建设等活动，应当与生态文明建设相协调，
协调关系核对
-/
def check_7dcdcdea39ef_4 : Rule := ⟨"在本省行政区域内进行经济建设、政治建设、文化建设、社会建设等活动，", .relation, "与", "生态文明建设", "相协调"⟩
theorem rule_7dcdcdea39ef_4 (e : Evidence) :
    review check_7dcdcdea39ef_4 e = .met ↔ fulfilled check_7dcdcdea39ef_4 e :=
  met_iff check_7dcdcdea39ef_4 e
example : tests check_7dcdcdea39ef_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第二十六条（节选）　管道停止运行、封存、报废的，管道企业应当采取必要的安全防护措施，报县级以上人民政府管道保护主管部门备案。
明示途径核对
-/
def check_6e85c9b5517a_26 : Rule := ⟨"管道停止运行、封存、报废的，管道企业", .means, "采取", "必要的安全防护措施", "报县级以上人民政府管道保护主管部门备案"⟩
theorem rule_6e85c9b5517a_26 (e : Evidence) :
    review check_6e85c9b5517a_26 e = .met ↔ fulfilled check_6e85c9b5517a_26 e :=
  met_iff check_6e85c9b5517a_26 e
example : tests check_6e85c9b5517a_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十四条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织对信用主体实施信用惩戒措施的，应当与信用主体失信行为的性质、情节、社会危害程度相适应，
适应关系核对
-/
def check_12718b360098_34 : Rule := ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织对信用主体实施信用惩戒措施的，", .relation, "与", "信用主体失信行为的性质、情节、社会危害程度", "相适应"⟩
theorem rule_12718b360098_34 (e : Evidence) :
    review check_12718b360098_34 e = .met ↔ fulfilled check_12718b360098_34 e :=
  met_iff check_12718b360098_34 e
example : tests check_12718b360098_34 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第二十条（节选）　公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆、青少年宫、纪念馆、展览馆、会议中心、剧场、戏院、音乐厅等公共文化设施，应当依照有关法律、法规，开展社会科学普及活动。
遵照依据核对
-/
def check_fe6b11dfd193_20 : Rule := ⟨"公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆、青少年宫、纪念馆、展览馆、会议中心、剧场、戏院、音乐厅等公共文化设施，", .source, "依照", "有关法律、法规", "开展社会科学普及活动"⟩
theorem rule_fe6b11dfd193_20 (e : Evidence) :
    review check_fe6b11dfd193_20 e = .met ↔ fulfilled check_fe6b11dfd193_20 e :=
  met_iff check_fe6b11dfd193_20 e
example : tests check_fe6b11dfd193_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第七条（节选）　绿化规划应当与国土利用总体规划相衔接。
衔接关系核对
-/
def check_e9f8a6ff89a5_7 : Rule := ⟨"绿化规划", .relation, "与", "国土利用总体规划", "相衔接"⟩
theorem rule_e9f8a6ff89a5_7 (e : Evidence) :
    review check_e9f8a6ff89a5_7 e = .met ↔ fulfilled check_e9f8a6ff89a5_7 e :=
  met_iff check_e9f8a6ff89a5_7 e
example : tests check_e9f8a6ff89a5_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第三十四条（节选）　法律援助机构应当按照规定，对申请法律援助的无固定生活来源的老年人免除经济困难审查。
遵照依据核对
-/
def check_cf0eaed83d48_34 : Rule := ⟨"法律援助机构", .source, "按照", "规定", "对申请法律援助的无固定生活来源的老年人免除经济困难审查"⟩
theorem rule_cf0eaed83d48_34 (e : Evidence) :
    review check_cf0eaed83d48_34 e = .met ↔ fulfilled check_cf0eaed83d48_34 e :=
  met_iff check_cf0eaed83d48_34 e
example : tests check_cf0eaed83d48_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第三十条（节选）　自然灾害应急预案应当依照有关法律、法规规定，针对各类自然灾害的性质、特点和可能造成的损失，
遵照依据核对
-/
def check_46c6e8b741f1_30 : Rule := ⟨"自然灾害应急预案", .source, "依照", "有关法律、法规规定", "针对各类自然灾害的性质、特点和可能造成的损失"⟩
theorem rule_46c6e8b741f1_30 (e : Evidence) :
    review check_46c6e8b741f1_30 e = .met ↔ fulfilled check_46c6e8b741f1_30 e :=
  met_iff check_46c6e8b741f1_30 e
example : tests check_46c6e8b741f1_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三十条（节选）　赤水河流域县级以上人民政府应当根据流域内生态环境保护的需要，
遵照依据核对
-/
def check_346715be7abf_30 : Rule := ⟨"赤水河流域县级以上人民政府", .source, "根据", "流域内生态环境", "保护的需要"⟩
theorem rule_346715be7abf_30 (e : Evidence) :
    review check_346715be7abf_30 e = .met ↔ fulfilled check_346715be7abf_30 e :=
  met_iff check_346715be7abf_30 e
example : tests check_346715be7abf_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第十一条（节选）　机动车的安全技术检验，应当按照国家机动车安全技术标准和规定的项目、方法进行。
遵照依据核对
-/
def check_38af5d638033_11 : Rule := ⟨"机动车的安全技术检验，", .source, "按照", "国家机动车安全技术标准和规定的项目、方法", "进行"⟩
theorem rule_38af5d638033_11 (e : Evidence) :
    review check_38af5d638033_11 e = .met ↔ fulfilled check_38af5d638033_11 e :=
  met_iff check_38af5d638033_11 e
example : tests check_38af5d638033_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第二十一条（节选）　邮政企业应当按照国家规定期限将查询结果告知查询人，
遵照依据核对
-/
def check_9f258ebe6e1e_21 : Rule := ⟨"邮政企业", .source, "按照", "国家规定期限将查询结果", "告知查询人"⟩
theorem rule_9f258ebe6e1e_21 (e : Evidence) :
    review check_9f258ebe6e1e_21 e = .met ↔ fulfilled check_9f258ebe6e1e_21 e :=
  met_iff check_9f258ebe6e1e_21 e
example : tests check_9f258ebe6e1e_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第十六条（节选）　县级、乡级人民代表大会举行会议审查预算草案前，应当采取多种形式，组织本级人民代表大会代表听取选民和社会各界的意见。
明示途径核对
-/
def check_143ab9313683_16 : Rule := ⟨"县级、乡级人民代表大会举行会议审查预算草案前，", .means, "采取", "多种形式", "组织本级人民代表大会代表听取选民和社会各界的意见"⟩
theorem rule_143ab9313683_16 (e : Evidence) :
    review check_143ab9313683_16 e = .met ↔ fulfilled check_143ab9313683_16 e :=
  met_iff check_143ab9313683_16 e
example : tests check_143ab9313683_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第十二条（节选）　风景名胜区规划应当与相关规划相协调。
协调关系核对
-/
def check_5398ec2875e1_12 : Rule := ⟨"风景名胜区规划", .relation, "与", "相关规划", "相协调"⟩
theorem rule_5398ec2875e1_12 (e : Evidence) :
    review check_5398ec2875e1_12 e = .met ↔ fulfilled check_5398ec2875e1_12 e :=
  met_iff check_5398ec2875e1_12 e
example : tests check_5398ec2875e1_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
