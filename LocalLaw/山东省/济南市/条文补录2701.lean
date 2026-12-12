import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四十八条（节选）　集体合同的订立、变更、解除和终止等应当依照有关法律、法规的规定办理。
遵照依据核对
-/
def check_441b8cf717e2_48 : Rule := ⟨"集体合同的订立、变更、解除和终止等", .source, "依照", "有关法律、法规的规定", "办理"⟩
theorem rule_441b8cf717e2_48 (e : Evidence) :
    review check_441b8cf717e2_48 e = .met ↔ fulfilled check_441b8cf717e2_48 e :=
  met_iff check_441b8cf717e2_48 e
example : tests check_441b8cf717e2_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十九条（节选）　市、区县人民政府应当通过专项督查、日常检查、执法监督等方式，对本级人民政府有关部门以及下级人民政府优化营商环境工作进行监督检查，
明示途径核对
-/
def check_3f81740941e3_59 : Rule := ⟨"市、区县人民政府", .means, "通过", "专项督查、日常检查、执法监督等方式", "对本级人民政府有关部门以及下级人民政府优化营商环境工作进行监督检查"⟩
theorem rule_3f81740941e3_59 (e : Evidence) :
    review check_3f81740941e3_59 e = .met ↔ fulfilled check_3f81740941e3_59 e :=
  met_iff check_3f81740941e3_59 e
example : tests check_3f81740941e3_59 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第二十三条（节选）　市、区县人民政府应当按照有关规定，对享受最低生活保障的重度残疾人按照有关规定免费适配基本型辅助器具，
遵照依据核对
-/
def check_1f90cda263ef_23 : Rule := ⟨"市、区县人民政府", .source, "按照", "有关规定", "对享受最低生活保障的重度残疾人按照有关规定免费适配基本型辅助器具"⟩
theorem rule_1f90cda263ef_23 (e : Evidence) :
    review check_1f90cda263ef_23 e = .met ↔ fulfilled check_1f90cda263ef_23 e :=
  met_iff check_1f90cda263ef_23 e
example : tests check_1f90cda263ef_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文节选
第二十三条（节选）　对当事人进行行政处罚，应当按照《中华人民共和国行政处罚法》的有关规定办理。
遵照依据核对
-/
def check_36bd767f9057_23 : Rule := ⟨"对当事人进行行政处罚，", .source, "按照", "《中华人民共和国行政处罚法》的有关规定", "办理"⟩
theorem rule_36bd767f9057_23 (e : Evidence) :
    review check_36bd767f9057_23 e = .met ↔ fulfilled check_36bd767f9057_23 e :=
  met_iff check_36bd767f9057_23 e
example : tests check_36bd767f9057_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第二十二条（节选）　行业主管部门发现经营者在预付卡发行、兑付、预收资金管理等环节存在违法违规行为的，应当采取约谈经营者负责人、责令限期改正等监管措施，督促其整改到位。
明示途径核对
-/
def check_d69e5555fb81_22 : Rule := ⟨"行业主管部门发现经营者在预付卡发行、兑付、预收资金管理等环节存在违法违规行为的，", .means, "采取", "约谈经营者负责人、责令限期改正等监管措施", "督促其整改到位"⟩
theorem rule_d69e5555fb81_22 (e : Evidence) :
    review check_d69e5555fb81_22 e = .met ↔ fulfilled check_d69e5555fb81_22 e :=
  met_iff check_d69e5555fb81_22 e
example : tests check_d69e5555fb81_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十七条（节选）　历史文化名城、名镇、名村和历史文化街区、传统风貌区保护规划的主要内容应当按照国家、省有关规定确定。
遵照依据核对
-/
def check_bf198918c95b_17 : Rule := ⟨"历史文化名城、名镇、名村和历史文化街区、传统风貌区保护规划的主要内容", .source, "按照", "国家、省有关规定", "确定"⟩
theorem rule_bf198918c95b_17 (e : Evidence) :
    review check_bf198918c95b_17 e = .met ↔ fulfilled check_bf198918c95b_17 e :=
  met_iff check_bf198918c95b_17 e
example : tests check_bf198918c95b_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十三条（节选）　保护规划划定的保护范围内设置的户外广告、牌匾标识、照明设备、线缆等外部设施，应当与保护范围内的整体风貌相协调。
协调关系核对
-/
def check_bf198918c95b_43 : Rule := ⟨"保护规划划定的保护范围内设置的户外广告、牌匾标识、照明设备、线缆等外部设施，", .relation, "与", "保护范围内的整体风貌", "相协调"⟩
theorem rule_bf198918c95b_43 (e : Evidence) :
    review check_bf198918c95b_43 e = .met ↔ fulfilled check_bf198918c95b_43 e :=
  met_iff check_bf198918c95b_43 e
example : tests check_bf198918c95b_43 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第十一条（节选）　名泉保护规划应当与国土空间总体规划、历史文化名城名镇名村保护规划、生态环境保护规划、水资源综合规划、山体保护规划相衔接，
衔接关系核对
-/
def check_c423a8a4710f_11 : Rule := ⟨"名泉保护规划", .relation, "与", "国土空间总体规划、历史文化名城名镇名村保护规划、生态环境保护规划、水资源综合规划、山体保护规划", "相衔接"⟩
theorem rule_c423a8a4710f_11 (e : Evidence) :
    review check_c423a8a4710f_11 e = .met ↔ fulfilled check_c423a8a4710f_11 e :=
  met_iff check_c423a8a4710f_11 e
example : tests check_c423a8a4710f_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第五条（节选）　市、县（市）民政部门应当依据城市规划编制地名规划，
遵照依据核对
-/
def check_d29f06259dff_5 : Rule := ⟨"市、县（市）民政部门", .source, "依据", "城市规划", "编制地名规划"⟩
theorem rule_d29f06259dff_5 (e : Evidence) :
    review check_d29f06259dff_5 e = .met ↔ fulfilled check_d29f06259dff_5 e :=
  met_iff check_d29f06259dff_5 e
example : tests check_d29f06259dff_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四条（节选）　应当依照法定的权限和程序，从国家整体利益出发，
遵照依据核对
-/
def check_c6e29f0666d5_4 : Rule := ⟨"", .source, "依照", "法定的权限和程序", "从国家整体利益出发"⟩
theorem rule_c6e29f0666d5_4 (e : Evidence) :
    review check_c6e29f0666d5_4 e = .met ↔ fulfilled check_c6e29f0666d5_4 e :=
  met_iff check_c6e29f0666d5_4 e
example : tests check_c6e29f0666d5_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五十七条（节选）　立法规划、年度立法计划应当与省人民代表大会常务委员会的立法规划、年度立法计划相协调。
协调关系核对
-/
def check_c6e29f0666d5_57 : Rule := ⟨"立法规划、年度立法计划", .relation, "与", "省人民代表大会常务委员会的立法规划、年度立法计划", "相协调"⟩
theorem rule_c6e29f0666d5_57 (e : Evidence) :
    review check_c6e29f0666d5_57 e = .met ↔ fulfilled check_c6e29f0666d5_57 e :=
  met_iff check_c6e29f0666d5_57 e
example : tests check_c6e29f0666d5_57 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十二条（节选）　临街机动车辆清洗站（点）清洗机动车辆所产生的污水、污泥、油污等污物应当按照相关规定处理，
遵照依据核对
-/
def check_62465ef20e47_32 : Rule := ⟨"临街机动车辆清洗站（点）清洗机动车辆所产生的污水、污泥、油污等污物", .source, "按照", "相关规定", "处理"⟩
theorem rule_62465ef20e47_32 (e : Evidence) :
    review check_62465ef20e47_32 e = .met ↔ fulfilled check_62465ef20e47_32 e :=
  met_iff check_62465ef20e47_32 e
example : tests check_62465ef20e47_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十四条（节选）　城市照明应当与建筑、道路、广场、园林绿化、水域、广告标识等被照明对象及周边环境相协调，
协调关系核对
-/
def check_62465ef20e47_34 : Rule := ⟨"城市照明", .relation, "与", "建筑、道路、广场、园林绿化、水域、广告标识等被照明对象及周边环境", "相协调"⟩
theorem rule_62465ef20e47_34 (e : Evidence) :
    review check_62465ef20e47_34 e = .met ↔ fulfilled check_62465ef20e47_34 e :=
  met_iff check_62465ef20e47_34 e
example : tests check_62465ef20e47_34 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十条（节选）　城市轨道交通规划应当与铁路、航空、公路和城市其他交通规划相衔接，
衔接关系核对
-/
def check_43b306a64e48_10 : Rule := ⟨"城市轨道交通规划", .relation, "与", "铁路、航空、公路和城市其他交通规划", "相衔接"⟩
theorem rule_43b306a64e48_10 (e : Evidence) :
    review check_43b306a64e48_10 e = .met ↔ fulfilled check_43b306a64e48_10 e :=
  met_iff check_43b306a64e48_10 e
example : tests check_43b306a64e48_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十九条（节选）　在建设项目施工中，城市轨道交通经营单位应当采用有效措施，保护径流通道，
明示途径核对
-/
def check_43b306a64e48_19 : Rule := ⟨"在建设项目施工中，城市轨道交通经营单位", .means, "采用", "有效措施", "保护径流通道"⟩
theorem rule_43b306a64e48_19 (e : Evidence) :
    review check_43b306a64e48_19 e = .met ↔ fulfilled check_43b306a64e48_19 e :=
  met_iff check_43b306a64e48_19 e
example : tests check_43b306a64e48_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第十二条（节选）　大气污染物防治设施因维修、故障等原因不能正常运行的，排污单位应当采取有效措施，确保大气污染物排放达到规定的标准。
明示途径核对
-/
def check_c779bbecc27a_12 : Rule := ⟨"大气污染物防治设施因维修、故障等原因不能正常运行的，排污单位", .means, "采取", "有效措施", "确保大气污染物排放达到规定的标准"⟩
theorem rule_c779bbecc27a_12 (e : Evidence) :
    review check_c779bbecc27a_12 e = .met ↔ fulfilled check_c779bbecc27a_12 e :=
  met_iff check_c779bbecc27a_12 e
example : tests check_c779bbecc27a_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十条（节选）　编制山体保护规划应当与土地利用总体规划、城乡规划相衔接，
衔接关系核对
-/
def check_f1add642c296_10 : Rule := ⟨"编制山体保护规划", .relation, "与", "土地利用总体规划、城乡规划", "相衔接"⟩
theorem rule_f1add642c296_10 (e : Evidence) :
    review check_f1add642c296_10 e = .met ↔ fulfilled check_f1add642c296_10 e :=
  met_iff check_f1add642c296_10 e
example : tests check_f1add642c296_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十二条（节选）　志愿服务组织和志愿服务对象应当根据实际情况，为志愿者提供与志愿服务相适应的支持和保障。
遵照依据核对
-/
def check_11dc18d790f9_22 : Rule := ⟨"志愿服务组织和志愿服务对象", .source, "根据", "实际情况", "为志愿者提供与志愿服务相适应的支持和保障"⟩
theorem rule_11dc18d790f9_22 (e : Evidence) :
    review check_11dc18d790f9_22 e = .met ↔ fulfilled check_11dc18d790f9_22 e :=
  met_iff check_11dc18d790f9_22 e
example : tests check_11dc18d790f9_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第四条（节选）　户外广告和牌匾标识设置应当与区域规划功能相适应，
适应关系核对
-/
def check_3dd15d4afca7_4 : Rule := ⟨"户外广告和牌匾标识设置", .relation, "与", "区域规划功能", "相适应"⟩
theorem rule_3dd15d4afca7_4 (e : Evidence) :
    review check_3dd15d4afca7_4 e = .met ↔ fulfilled check_3dd15d4afca7_4 e :=
  met_iff check_3dd15d4afca7_4 e
example : tests check_3dd15d4afca7_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第二十二条（节选）　市、区县人民政府应当立足济南资源禀赋和产业发展实际，推进空天信息、量子信息、元宇宙等未来产业发展，
结合情形核对
-/
def check_bc4d8377eac5_22 : Rule := ⟨"市、区县人民政府", .circumstance, "立足", "济南资源禀赋和产业发展实际", "推进空天信息、量子信息、元宇宙等未来产业发展"⟩
theorem rule_bc4d8377eac5_22 (e : Evidence) :
    review check_bc4d8377eac5_22 e = .met ↔ fulfilled check_bc4d8377eac5_22 e :=
  met_iff check_bc4d8377eac5_22 e
example : tests check_bc4d8377eac5_22 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第九条（节选）　市、区县人民政府应当按照国家、省有关规定，对促进旅游发展做出突出贡献的单位和个人给予表扬奖励。
遵照依据核对
-/
def check_ea6bed7598ef_9 : Rule := ⟨"市、区县人民政府", .source, "按照", "国家、省有关规定", "对促进旅游发展做出突出贡献的单位和个人给予表扬奖励"⟩
theorem rule_ea6bed7598ef_9 (e : Evidence) :
    review check_ea6bed7598ef_9 e = .met ↔ fulfilled check_ea6bed7598ef_9 e :=
  met_iff check_ea6bed7598ef_9 e
example : tests check_ea6bed7598ef_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第三条（节选）　既有多层住宅增设电梯应当与小区整治改造相结合，
结合关系核对
-/
def check_42993a6cb260_3 : Rule := ⟨"既有多层住宅增设电梯", .relation, "与", "小区整治改造", "相结合"⟩
theorem rule_42993a6cb260_3 (e : Evidence) :
    review check_42993a6cb260_3 e = .met ↔ fulfilled check_42993a6cb260_3 e :=
  met_iff check_42993a6cb260_3 e
example : tests check_42993a6cb260_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十二条（节选）　村民委员会对存入银行的资金应当按照国家有关规定管理。
遵照依据核对
-/
def check_d3bbc6e4d1fc_12 : Rule := ⟨"村民委员会对存入银行的资金", .source, "按照", "国家有关规定", "管理"⟩
theorem rule_d3bbc6e4d1fc_12 (e : Evidence) :
    review check_d3bbc6e4d1fc_12 e = .met ↔ fulfilled check_d3bbc6e4d1fc_12 e :=
  met_iff check_d3bbc6e4d1fc_12 e
example : tests check_d3bbc6e4d1fc_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十七条（节选）　村民委员会对国家在农田基本建设、农业开发、农业技术推广、农业机械更新、文教卫生的投资和扶贫救济等资金，必须按照有关规定管理，
遵照依据核对
-/
def check_d3bbc6e4d1fc_17 : Rule := ⟨"村民委员会对国家在农田基本建设、农业开发、农业技术推广、农业机械更新、文教卫生的投资和扶贫救济等资金，", .source, "按照", "有关规定", "管理"⟩
theorem rule_d3bbc6e4d1fc_17 (e : Evidence) :
    review check_d3bbc6e4d1fc_17 e = .met ↔ fulfilled check_d3bbc6e4d1fc_17 e :=
  met_iff check_d3bbc6e4d1fc_17 e
example : tests check_d3bbc6e4d1fc_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第三十三条（节选）　对当事人进行行政处罚，应当按照《中华人民共和国行政处罚法》的有关规定办理。
遵照依据核对
-/
def check_600cb1eb0c98_33 : Rule := ⟨"对当事人进行行政处罚，", .source, "按照", "《中华人民共和国行政处罚法》的有关规定", "办理"⟩
theorem rule_600cb1eb0c98_33 (e : Evidence) :
    review check_600cb1eb0c98_33 e = .met ↔ fulfilled check_600cb1eb0c98_33 e :=
  met_iff check_600cb1eb0c98_33 e
example : tests check_600cb1eb0c98_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十一条（节选）　水土保持规划应当与土地利用、水资源、城乡规划、环境保护、林地保护利用等方面的规划相协调。
协调关系核对
-/
def check_3c9b7394c1ce_11 : Rule := ⟨"水土保持规划", .relation, "与", "土地利用、水资源、城乡规划、环境保护、林地保护利用等方面的规划", "相协调"⟩
theorem rule_3c9b7394c1ce_11 (e : Evidence) :
    review check_3c9b7394c1ce_11 e = .met ↔ fulfilled check_3c9b7394c1ce_11 e :=
  met_iff check_3c9b7394c1ce_11 e
example : tests check_3c9b7394c1ce_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十四条（节选）　风沙区水土流失治理，应当采取沟渠整治、土地平整、放淤压沙和营造林网林带等措施，建立防风固沙防护体系。
明示途径核对
-/
def check_3c9b7394c1ce_24 : Rule := ⟨"风沙区水土流失治理，", .means, "采取", "沟渠整治、土地平整、放淤压沙和营造林网林带等措施", "建立防风固沙防护体系"⟩
theorem rule_3c9b7394c1ce_24 (e : Evidence) :
    review check_3c9b7394c1ce_24 e = .met ↔ fulfilled check_3c9b7394c1ce_24 e :=
  met_iff check_3c9b7394c1ce_24 e
example : tests check_3c9b7394c1ce_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第二十三条（节选）　地质勘探、开采矿藏、开发地热、开凿试验井进行排水时，应当采取有效措施，防止地面沉降、水源枯竭。
明示途径核对
-/
def check_c2dd07cbd482_23 : Rule := ⟨"地质勘探、开采矿藏、开发地热、开凿试验井进行排水时，", .means, "采取", "有效措施", "防止地面沉降、水源枯竭"⟩
theorem rule_c2dd07cbd482_23 (e : Evidence) :
    review check_c2dd07cbd482_23 e = .met ↔ fulfilled check_c2dd07cbd482_23 e :=
  met_iff check_c2dd07cbd482_23 e
example : tests check_c2dd07cbd482_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十五条（节选）　市、区县水行政主管部门应当按照园林与林业发展规划组织营造、更新和管理护堤护岸林木。
遵照依据核对
-/
def check_6699a2a37f4b_35 : Rule := ⟨"市、区县水行政主管部门", .source, "按照", "园林与林业发展规划", "组织营造、更新和管理护堤护岸林木"⟩
theorem rule_6699a2a37f4b_35 (e : Evidence) :
    review check_6699a2a37f4b_35 e = .met ↔ fulfilled check_6699a2a37f4b_35 e :=
  met_iff check_6699a2a37f4b_35 e
example : tests check_6699a2a37f4b_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第八条（节选）　市、县（市、区）人民政府各有关部门和企业、事业单位应当根据国家有关规定和科学技术进步发展规划的要求，运用现代科学技术改造传统产业，
遵照依据核对
-/
def check_a73b39daba73_8 : Rule := ⟨"市、县（市、区）人民政府各有关部门和企业、事业单位", .source, "根据", "国家有关规定和科学技术进步发展规划的要求", "运用现代科学技术改造传统产业"⟩
theorem rule_a73b39daba73_8 (e : Evidence) :
    review check_a73b39daba73_8 e = .met ↔ fulfilled check_a73b39daba73_8 e :=
  met_iff check_a73b39daba73_8 e
example : tests check_a73b39daba73_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十六条（节选）　对当事人进行行政处罚，应当按照《中华人民共和国行政处罚法》的有关规定办理。
遵照依据核对
-/
def check_a73b39daba73_36 : Rule := ⟨"对当事人进行行政处罚，", .source, "按照", "《中华人民共和国行政处罚法》的有关规定", "办理"⟩
theorem rule_a73b39daba73_36 (e : Evidence) :
    review check_a73b39daba73_36 e = .met ↔ fulfilled check_a73b39daba73_36 e :=
  met_iff check_a73b39daba73_36 e
example : tests check_a73b39daba73_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第十八条（节选）　绩效考核应当按照依法、科学、因地制宜、统筹兼顾的原则进行，
遵照依据核对
-/
def check_183554a0a20c_18 : Rule := ⟨"绩效考核", .source, "按照", "依法、科学、因地制宜、统筹兼顾的原则", "进行"⟩
theorem rule_183554a0a20c_18 (e : Evidence) :
    review check_183554a0a20c_18 e = .met ↔ fulfilled check_183554a0a20c_18 e :=
  met_iff check_183554a0a20c_18 e
example : tests check_183554a0a20c_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十条（节选）　在完成地震小区划的地区，应当按照地震小区划结果确定抗震设防要求。
遵照依据核对
-/
def check_6130f85cc416_20 : Rule := ⟨"在完成地震小区划的地区，", .source, "按照", "地震小区划结果", "确定抗震设防要求"⟩
theorem rule_6130f85cc416_20 (e : Evidence) :
    review check_6130f85cc416_20 e = .met ↔ fulfilled check_6130f85cc416_20 e :=
  met_iff check_6130f85cc416_20 e
example : tests check_6130f85cc416_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第八条（节选）　本市各级人民政府及其有关部门、济南高新技术产业开发区管理委员会（以下简称高新区管委会）应当按照公开、公正、公平的原则，为在高新区从事创业、创新活动的组织和个人提供服务，
遵照依据核对
-/
def check_83f3af86cb9d_8 : Rule := ⟨"本市各级人民政府及其有关部门、济南高新技术产业开发区管理委员会（以下简称高新区管委会）", .source, "按照", "公开、公正、公平的原则", "为在高新区从事创业、创新活动的组织和个人提供服务"⟩
theorem rule_83f3af86cb9d_8 (e : Evidence) :
    review check_83f3af86cb9d_8 e = .met ↔ fulfilled check_83f3af86cb9d_8 e :=
  met_iff check_83f3af86cb9d_8 e
example : tests check_83f3af86cb9d_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
