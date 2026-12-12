import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第二十四条（节选）　市、区县（市）人民代表大会常务委员会和乡镇人民代表大会，应当通过定期听取和审议专项工作报告、执法检查、开展满意度测评等方式，加强对农村环境卫生工作的监督。
明示途径核对
-/
def check_88a5f9195744_24 : Rule := ⟨"市、区县（市）人民代表大会常务委员会和乡镇人民代表大会，", .means, "通过", "定期听取和审议专项工作报告、执法检查、开展满意度测评等方式", "加强对农村环境卫生工作的监督"⟩
theorem rule_88a5f9195744_24 (e : Evidence) :
    review check_88a5f9195744_24 e = .met ↔ fulfilled check_88a5f9195744_24 e :=
  met_iff check_88a5f9195744_24 e
example : tests check_88a5f9195744_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十三条（节选）　编制交通、市政公用、绿化、消防、旅游等专项规划，应当与保护规划相衔接。
衔接关系核对
-/
def check_826390397154_23 : Rule := ⟨"编制交通、市政公用、绿化、消防、旅游等专项规划，", .relation, "与", "保护规划", "相衔接"⟩
theorem rule_826390397154_23 (e : Evidence) :
    review check_826390397154_23 e = .met ↔ fulfilled check_826390397154_23 e :=
  met_iff check_826390397154_23 e
example : tests check_826390397154_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四十条（节选）　历史文化街区和历史文化风貌区核心保护范围内的建筑物外装修、装饰、色彩，市政设施、雕塑等设计与安装位置，应当与历史文化街区和历史文化风貌区的总体环境相协调。
协调关系核对
-/
def check_826390397154_40 : Rule := ⟨"历史文化街区和历史文化风貌区核心保护范围内的建筑物外装修、装饰、色彩，市政设施、雕塑等设计与安装位置，", .relation, "与", "历史文化街区和历史文化风貌区的总体环境", "相协调"⟩
theorem rule_826390397154_40 (e : Evidence) :
    review check_826390397154_40 e = .met ↔ fulfilled check_826390397154_40 e :=
  met_iff check_826390397154_40 e
example : tests check_826390397154_40 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第二十三条（节选）　设置户外广告、牌匾标识等户外设施，应当根据城市的风貌、格局和区域功能、道路特点等统一规划，整体设计，
遵照依据核对
-/
def check_3dc8d3147aba_23 : Rule := ⟨"设置户外广告、牌匾标识等户外设施，", .source, "根据", "城市的风貌、格局和区域功能、道路特点等统一规划", "整体设计"⟩
theorem rule_3dc8d3147aba_23 (e : Evidence) :
    review check_3dc8d3147aba_23 e = .met ↔ fulfilled check_3dc8d3147aba_23 e :=
  met_iff check_3dc8d3147aba_23 e
example : tests check_3dc8d3147aba_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十三条（节选）　市、县（市）城乡规划主管部门、镇人民政府应当根据城市、镇的发展需要，有计划、分区域组织编制控制性详细规划。
遵照依据核对
-/
def check_74a9f6ad62ef_13 : Rule := ⟨"市、县（市）城乡规划主管部门、镇人民政府", .source, "根据", "城市、镇的发展需要", "有计划、分区域组织编制控制性详细规划"⟩
theorem rule_74a9f6ad62ef_13 (e : Evidence) :
    review check_74a9f6ad62ef_13 e = .met ↔ fulfilled check_74a9f6ad62ef_13 e :=
  met_iff check_74a9f6ad62ef_13 e
example : tests check_74a9f6ad62ef_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十九条（节选）　修改经依法批准的城乡规划应当按照规定的权限、条件和程序进行，
遵照依据核对
-/
def check_74a9f6ad62ef_19 : Rule := ⟨"修改经依法批准的城乡规划", .source, "按照", "规定的权限、条件和程序", "进行"⟩
theorem rule_74a9f6ad62ef_19 (e : Evidence) :
    review check_74a9f6ad62ef_19 e = .met ↔ fulfilled check_74a9f6ad62ef_19 e :=
  met_iff check_74a9f6ad62ef_19 e
example : tests check_74a9f6ad62ef_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十一条（节选）　开发、改造居民居住区时应当按照环境保护的要求，将住宅楼和商业经营用房实施分开规划建设。
遵照依据核对
-/
def check_bc0254bd9d34_11 : Rule := ⟨"开发、改造居民居住区时", .source, "按照", "环境保护的要求", "将住宅楼和商业经营用房实施分开规划建设"⟩
theorem rule_bc0254bd9d34_11 (e : Evidence) :
    review check_bc0254bd9d34_11 e = .met ↔ fulfilled check_bc0254bd9d34_11 e :=
  met_iff check_bc0254bd9d34_11 e
example : tests check_bc0254bd9d34_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十八条（节选）　工程施工单位在施工过程中，应当采取封闭、遮挡、喷淋等相应措施，严格控制扬尘对居民居住环境的污染。
明示途径核对
-/
def check_bc0254bd9d34_28 : Rule := ⟨"工程施工单位在施工过程中，", .means, "采取", "封闭、遮挡、喷淋等相应措施", "严格控制扬尘对居民居住环境的污染"⟩
theorem rule_bc0254bd9d34_28 (e : Evidence) :
    review check_bc0254bd9d34_28 e = .met ↔ fulfilled check_bc0254bd9d34_28 e :=
  met_iff check_bc0254bd9d34_28 e
example : tests check_bc0254bd9d34_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第六条（节选）　市、区县（市）城市排水主管部门应当根据降雨规律、暴雨内涝风险等因素，编制内涝防治专项规划，
遵照依据核对
-/
def check_36aa82c3d685_6 : Rule := ⟨"市、区县（市）城市排水主管部门", .source, "根据", "降雨规律、暴雨内涝风险等因素", "编制内涝防治专项规划"⟩
theorem rule_36aa82c3d685_6 (e : Evidence) :
    review check_36aa82c3d685_6 e = .met ↔ fulfilled check_36aa82c3d685_6 e :=
  met_iff check_36aa82c3d685_6 e
example : tests check_36aa82c3d685_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十条（节选）　卫生、文化和新闻出版、民政等部门，妇女联合会等社会团体，城乡基层群众性自治组织应当采取措施，加强对留守妇女和空巢、失独、年老等妇女的人文关怀和心理疏导。
明示途径核对
-/
def check_7cb2c352e524_10 : Rule := ⟨"卫生、文化和新闻出版、民政等部门，妇女联合会等社会团体，城乡基层群众性自治组织", .means, "采取", "措施", "加强对留守妇女和空巢、失独、年老等妇女的人文关怀和心理疏导"⟩
theorem rule_7cb2c352e524_10 (e : Evidence) :
    review check_7cb2c352e524_10 e = .met ↔ fulfilled check_7cb2c352e524_10 e :=
  met_iff check_7cb2c352e524_10 e
example : tests check_7cb2c352e524_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十一条（节选）　市、区、县（市）人民政府应当采取措施，促进妇女就业，
明示途径核对
-/
def check_7cb2c352e524_11 : Rule := ⟨"市、区、县（市）人民政府", .means, "采取", "措施", "促进妇女就业"⟩
theorem rule_7cb2c352e524_11 (e : Evidence) :
    review check_7cb2c352e524_11 e = .met ↔ fulfilled check_7cb2c352e524_11 e :=
  met_iff check_7cb2c352e524_11 e
example : tests check_7cb2c352e524_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第十四条（节选）　学校食堂、配餐单位应当根据学生的成长特点和营养需求，参照国家《学生餐营养指南》科学制定供餐食谱，
遵照依据核对
-/
def check_1d5d10721ebf_14 : Rule := ⟨"学校食堂、配餐单位", .source, "根据", "学生的成长特点和营养需求", "参照国家《学生餐营养指南》科学制定供餐食谱"⟩
theorem rule_1d5d10721ebf_14 (e : Evidence) :
    review check_1d5d10721ebf_14 e = .met ↔ fulfilled check_1d5d10721ebf_14 e :=
  met_iff check_1d5d10721ebf_14 e
example : tests check_1d5d10721ebf_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第二十条（节选）　学校应当按照国家学生体质健康标准，每年对学生进行速度、耐力、柔韧度、爆发力等方面的测试，
遵照依据核对
-/
def check_a8eb9c3d8121_20 : Rule := ⟨"学校", .source, "按照", "国家学生体质健康标准", "每年对学生进行速度、耐力、柔韧度、爆发力等方面的测试"⟩
theorem rule_a8eb9c3d8121_20 (e : Evidence) :
    review check_a8eb9c3d8121_20 e = .met ↔ fulfilled check_a8eb9c3d8121_20 e :=
  met_iff check_a8eb9c3d8121_20 e
example : tests check_a8eb9c3d8121_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第四十三条（节选）　小学、初级中学、普通高中应当按照全市统一的时间安排开学和假期工作，
遵照依据核对
-/
def check_a8eb9c3d8121_43 : Rule := ⟨"小学、初级中学、普通高中", .source, "按照", "全市统一的时间", "安排开学和假期工作"⟩
theorem rule_a8eb9c3d8121_43 (e : Evidence) :
    review check_a8eb9c3d8121_43 e = .met ↔ fulfilled check_a8eb9c3d8121_43 e :=
  met_iff check_a8eb9c3d8121_43 e
example : tests check_a8eb9c3d8121_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第二十六条（节选）　房地产经纪机构应当通过房地产经纪网上管理和服务平台，办理房地产经纪服务合同和存量房买卖合同、房屋租赁合同网上签约（以下简称网签）备案。
明示途径核对
-/
def check_149080b38a14_26 : Rule := ⟨"房地产经纪机构", .means, "通过", "房地产经纪网上管理和服务平台", "办理房地产经纪服务合同和存量房买卖合同、房屋租赁合同网上签约（以下简称网签）备案"⟩
theorem rule_149080b38a14_26 (e : Evidence) :
    review check_149080b38a14_26 e = .met ↔ fulfilled check_149080b38a14_26 e :=
  met_iff check_149080b38a14_26 e
example : tests check_149080b38a14_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第十一条（节选）　买方应当按照合同约定使用技术和支付费用。
遵照依据核对
-/
def check_4bb0702fabce_11 : Rule := ⟨"买方", .source, "按照", "合同约定", "使用技术和支付费用"⟩
theorem rule_4bb0702fabce_11 (e : Evidence) :
    review check_4bb0702fabce_11 e = .met ↔ fulfilled check_4bb0702fabce_11 e :=
  met_iff check_4bb0702fabce_11 e
example : tests check_4bb0702fabce_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第十九条（节选）　公共停车场应当按照无障碍设施工程建设标准，为残疾人设置无障碍专用停车位。
遵照依据核对
-/
def check_5bb1250bb6e6_19 : Rule := ⟨"公共停车场", .source, "按照", "无障碍设施工程建设标准", "为残疾人设置无障碍专用停车位"⟩
theorem rule_5bb1250bb6e6_19 (e : Evidence) :
    review check_5bb1250bb6e6_19 e = .met ↔ fulfilled check_5bb1250bb6e6_19 e :=
  met_iff check_5bb1250bb6e6_19 e
example : tests check_5bb1250bb6e6_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第二十四条（节选）　政府投资建设的公共停车场，应当采取招标、拍卖等方式，确定经营者。
明示途径核对
-/
def check_5bb1250bb6e6_24 : Rule := ⟨"政府投资建设的公共停车场，", .means, "采取", "招标、拍卖等方式", "确定经营者"⟩
theorem rule_5bb1250bb6e6_24 (e : Evidence) :
    review check_5bb1250bb6e6_24 e = .met ↔ fulfilled check_5bb1250bb6e6_24 e :=
  met_iff check_5bb1250bb6e6_24 e
example : tests check_5bb1250bb6e6_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十条（节选）　市人民政府和沿江区、县人民政府应当结合区位布局、夜间景观、标志建筑、商业设施等综合要素，引导进行景区、街区、商业橱窗的亮化展示，
结合情形核对
-/
def check_f97717d27600_20 : Rule := ⟨"市人民政府和沿江区、县人民政府", .circumstance, "结合", "区位布局、夜间景观、标志建筑、商业设施等综合要素", "引导进行景区、街区、商业橱窗的亮化展示"⟩
theorem rule_f97717d27600_20 (e : Evidence) :
    review check_f97717d27600_20 e = .met ↔ fulfilled check_f97717d27600_20 e :=
  met_iff check_f97717d27600_20 e
example : tests check_f97717d27600_20 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第六条（节选）　对确实难以保障就近入学，并且公共交通不能满足学生上下学需要的农村地区，市、区县（市）人民政府应当采取措施，保障接受义务教育的学生获得校车服务。
明示途径核对
-/
def check_ed2472ebe6fb_6 : Rule := ⟨"对确实难以保障就近入学，并且公共交通不能满足学生上下学需要的农村地区，市、区县（市）人民政府", .means, "采取", "措施", "保障接受义务教育的学生获得校车服务"⟩
theorem rule_ed2472ebe6fb_6 (e : Evidence) :
    review check_ed2472ebe6fb_6 e = .met ↔ fulfilled check_ed2472ebe6fb_6 e :=
  met_iff check_ed2472ebe6fb_6 e
example : tests check_ed2472ebe6fb_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十八条（节选）　殡仪服务单位收取殡仪服务费用，应当按照省、市价格部门批准的价格标准执行，
遵照依据核对
-/
def check_1b7ca53c8619_18 : Rule := ⟨"殡仪服务单位收取殡仪服务费用，", .source, "按照", "省、市价格部门批准的价格标准", "执行"⟩
theorem rule_1b7ca53c8619_18 (e : Evidence) :
    review check_1b7ca53c8619_18 e = .met ↔ fulfilled check_1b7ca53c8619_18 e :=
  met_iff check_1b7ca53c8619_18 e
example : tests check_1b7ca53c8619_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第四十二条（节选）　电梯检验收费应当按照规定标准执行，
遵照依据核对
-/
def check_7772e4cc1411_42 : Rule := ⟨"电梯检验收费", .source, "按照", "规定标准", "执行"⟩
theorem rule_7772e4cc1411_42 (e : Evidence) :
    review check_7772e4cc1411_42 e = .met ↔ fulfilled check_7772e4cc1411_42 e :=
  met_iff check_7772e4cc1411_42 e
example : tests check_7772e4cc1411_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
