import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第四条（节选）　人力资源市场活动遵循合法、公平、自愿、诚信的原则。
多项原则分项复核
-/
def check_e89c8cff8cf9_4 : Rule :=
  ⟨"人力资源市场活动", "遵循", "合法", "公平", ["自愿", "诚信"]⟩
theorem rule_e89c8cff8cf9_4 (e : Evidence) :
    review check_e89c8cff8cf9_4 e = .met ↔ confirmed check_e89c8cff8cf9_4 e :=
  met_iff check_e89c8cff8cf9_4 e
example : tests check_e89c8cff8cf9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第十一条（节选）　代表建议、批评和意见的交办，根据国家机关、组织的职责分工，按照分级负责、归口办理的原则，
并列原则分项复核
-/
def check_b3036c6a0651_11 : Rule :=
  ⟨"代表建议、批评和意见的交办，根据国家机关、组织的职责分工，", "按照", "分级负责", "归口办理", []⟩
theorem rule_b3036c6a0651_11 (e : Evidence) :
    review check_b3036c6a0651_11 e = .met ↔ confirmed check_b3036c6a0651_11 e :=
  met_iff check_b3036c6a0651_11 e
example : tests check_b3036c6a0651_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第六条（节选）　经营者应当遵循合法、公平、诚实信用原则，
多项原则分项复核
-/
def check_6de1381e0511_6 : Rule :=
  ⟨"经营者应当", "遵循", "合法", "公平", ["诚实信用"]⟩
theorem rule_6de1381e0511_6 (e : Evidence) :
    review check_6de1381e0511_6 e = .met ↔ confirmed check_6de1381e0511_6 e :=
  met_iff check_6de1381e0511_6 e
example : tests check_6de1381e0511_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第三条（节选）　全民健身应当以人民健康为中心，坚持政府引导、社会支持、全民参与，遵循科学文明、因地制宜、共建共享、保障安全的原则，
多项原则分项复核
-/
def check_6b7b02789fb2_3 : Rule :=
  ⟨"全民健身应当以人民健康为中心，坚持政府引导、社会支持、全民参与，", "遵循", "科学文明", "因地制宜", ["共建共享", "保障安全"]⟩
theorem rule_6b7b02789fb2_3 (e : Evidence) :
    review check_6b7b02789fb2_3 e = .met ↔ confirmed check_6b7b02789fb2_3 e :=
  met_iff check_6b7b02789fb2_3 e
example : tests check_6b7b02789fb2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第四条（节选）　公共法律服务应当坚持中国共产党的领导，坚持人民主体地位，以覆盖城乡、便捷高效、均等普惠为目标，坚持公共性、均等性、便利性原则，
多项原则分项复核
-/
def check_bd33d7233293_4 : Rule :=
  ⟨"公共法律服务应当坚持中国共产党的领导，坚持人民主体地位，以覆盖城乡、便捷高效、均等普惠为目标，", "坚持", "公共性", "均等性", ["便利性"]⟩
theorem rule_bd33d7233293_4 (e : Evidence) :
    review check_bd33d7233293_4 e = .met ↔ confirmed check_bd33d7233293_4 e :=
  met_iff check_bd33d7233293_4 e
example : tests check_bd33d7233293_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第三条（节选）　内部审计工作应当坚持中国共产党的领导，立足经济监督定位，遵循依法、独立、客观、公正的原则。
多项原则分项复核
-/
def check_2db6416b9e89_3 : Rule :=
  ⟨"内部审计工作应当坚持中国共产党的领导，立足经济监督定位，", "遵循", "依法", "独立", ["客观", "公正"]⟩
theorem rule_2db6416b9e89_3 (e : Evidence) :
    review check_2db6416b9e89_3 e = .met ↔ confirmed check_2db6416b9e89_3 e :=
  met_iff check_2db6416b9e89_3 e
example : tests check_2db6416b9e89_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三条（节选）　农村扶贫应当坚持创新、协调、绿色、开放、共享的发展理念，坚持政府主导、群众主体、精准扶贫、因地制宜的原则，
多项原则分项复核
-/
def check_26c40f5c1c83_3 : Rule :=
  ⟨"农村扶贫应当坚持创新、协调、绿色、开放、共享的发展理念，", "坚持", "政府主导", "群众主体", ["精准扶贫", "因地制宜"]⟩
theorem rule_26c40f5c1c83_3 (e : Evidence) :
    review check_26c40f5c1c83_3 e = .met ↔ confirmed check_26c40f5c1c83_3 e :=
  met_iff check_26c40f5c1c83_3 e
example : tests check_26c40f5c1c83_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第三条（节选）　司法鉴定活动应当遵循客观、公正、科学原则，
多项原则分项复核
-/
def check_8d9affa2c75a_3 : Rule :=
  ⟨"司法鉴定活动应当", "遵循", "客观", "公正", ["科学"]⟩
theorem rule_8d9affa2c75a_3 (e : Evidence) :
    review check_8d9affa2c75a_3 e = .met ↔ confirmed check_8d9affa2c75a_3 e :=
  met_iff check_8d9affa2c75a_3 e
example : tests check_8d9affa2c75a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第三条（节选）　土壤污染防治应当遵循保护优先、预防为主、风险管控、综合治理、污染者担责的原则，
多项原则分项复核
-/
def check_b306c911ce54_3 : Rule :=
  ⟨"土壤污染防治应当", "遵循", "保护优先", "预防为主", ["风险管控", "综合治理", "污染者担责"]⟩
theorem rule_b306c911ce54_3 (e : Evidence) :
    review check_b306c911ce54_3 e = .met ↔ confirmed check_b306c911ce54_3 e :=
  met_iff check_b306c911ce54_3 e
example : tests check_b306c911ce54_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三条（节选）　地方金融工作应当坚持党的领导，遵循依法依规、包容审慎、分类监管、创新发展的原则，
多项原则分项复核
-/
def check_4f44de9d7fdf_3 : Rule :=
  ⟨"地方金融工作应当坚持党的领导，", "遵循", "依法依规", "包容审慎", ["分类监管", "创新发展"]⟩
theorem rule_4f44de9d7fdf_3 (e : Evidence) :
    review check_4f44de9d7fdf_3 e = .met ↔ confirmed check_4f44de9d7fdf_3 e :=
  met_iff check_4f44de9d7fdf_3 e
example : tests check_4f44de9d7fdf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持预防为主、防治结合、综合治理、损害担责的原则。
多项原则分项复核
-/
def check_5be3f7717b57_3 : Rule :=
  ⟨"大气污染防治应当以改善大气环境质量为目标，", "坚持", "预防为主", "防治结合", ["综合治理", "损害担责"]⟩
theorem rule_5be3f7717b57_3 (e : Evidence) :
    review check_5be3f7717b57_3 e = .met ↔ confirmed check_5be3f7717b57_3 e :=
  met_iff check_5be3f7717b57_3 e
example : tests check_5be3f7717b57_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_eb60720ae008_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_eb60720ae008_4 (e : Evidence) :
    review check_eb60720ae008_4 e = .met ↔ confirmed check_eb60720ae008_4 e :=
  met_iff check_eb60720ae008_4 e
example : tests check_eb60720ae008_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第二条（节选）　水土保持实行全社会共同保护水土资源、开发利用水土资源者补偿、造成水土流失者治理恢复的原则。
多项原则分项复核
-/
def check_278d154d3bcf_2 : Rule :=
  ⟨"水土保持", "实行", "全社会共同保护水土资源", "开发利用水土资源者补偿", ["造成水土流失者治理恢复"]⟩
theorem rule_278d154d3bcf_2 (e : Evidence) :
    review check_278d154d3bcf_2 e = .met ↔ confirmed check_278d154d3bcf_2 e :=
  met_iff check_278d154d3bcf_2 e
example : tests check_278d154d3bcf_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第三条（节选）　防洪工作实行全面规划、统筹兼顾、标本兼治、综合治理的原则；
多项原则分项复核
-/
def check_b04108c9d107_3 : Rule :=
  ⟨"防洪工作", "实行", "全面规划", "统筹兼顾", ["标本兼治", "综合治理"]⟩
theorem rule_b04108c9d107_3 (e : Evidence) :
    review check_b04108c9d107_3 e = .met ↔ confirmed check_b04108c9d107_3 e :=
  met_iff check_b04108c9d107_3 e
example : tests check_b04108c9d107_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三条（节选）　居民委员会的选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持公开、公平、公正的原则。
多项原则分项复核
-/
def check_a588f2b4c5d3_3 : Rule :=
  ⟨"居民委员会的选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_a588f2b4c5d3_3 (e : Evidence) :
    review check_a588f2b4c5d3_3 e = .met ↔ confirmed check_a588f2b4c5d3_3 e :=
  met_iff check_a588f2b4c5d3_3 e
example : tests check_a588f2b4c5d3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第三条（节选）　开发区应当坚持创新、协调、绿色、开放、共享的发展理念，遵循统一规划、市场主导、产业集聚、特色发展的原则，
多项原则分项复核
-/
def check_6bc1d3a5fdd7_3 : Rule :=
  ⟨"开发区应当坚持创新、协调、绿色、开放、共享的发展理念，", "遵循", "统一规划", "市场主导", ["产业集聚", "特色发展"]⟩
theorem rule_6bc1d3a5fdd7_3 (e : Evidence) :
    review check_6bc1d3a5fdd7_3 e = .met ↔ confirmed check_6bc1d3a5fdd7_3 e :=
  met_iff check_6bc1d3a5fdd7_3 e
example : tests check_6bc1d3a5fdd7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第三条（节选）　村民委员会的选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持公开、公平、公正的原则。
多项原则分项复核
-/
def check_1fce0984abe0_3 : Rule :=
  ⟨"村民委员会的选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_1fce0984abe0_3 (e : Evidence) :
    review check_1fce0984abe0_3 e = .met ↔ confirmed check_1fce0984abe0_3 e :=
  met_iff check_1fce0984abe0_3 e
example : tests check_1fce0984abe0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_068a878dedaa_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_068a878dedaa_4 (e : Evidence) :
    review check_068a878dedaa_4 e = .met ↔ confirmed check_068a878dedaa_4 e :=
  met_iff check_068a878dedaa_4 e
example : tests check_068a878dedaa_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第三条（节选）　气候资源的保护和利用，应当遵循自然生态规律，坚持统筹规划、保护优先、合理利用、趋利避害的原则，
多项原则分项复核
-/
def check_abc73e5515db_3 : Rule :=
  ⟨"气候资源的保护和利用，应当遵循自然生态规律，", "坚持", "统筹规划", "保护优先", ["合理利用", "趋利避害"]⟩
theorem rule_abc73e5515db_3 (e : Evidence) :
    review check_abc73e5515db_3 e = .met ↔ confirmed check_abc73e5515db_3 e :=
  met_iff check_abc73e5515db_3 e
example : tests check_abc73e5515db_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第四条（节选）　石家河遗址保护工作应当坚持统一规划、保护为主、合理利用、加强管理的工作原则，
多项原则分项复核
-/
def check_a11a0060db5d_4 : Rule :=
  ⟨"石家河遗址保护工作应当", "坚持", "统一规划", "保护为主", ["合理利用", "加强管理的工作"]⟩
theorem rule_a11a0060db5d_4 (e : Evidence) :
    review check_a11a0060db5d_4 e = .met ↔ confirmed check_a11a0060db5d_4 e :=
  met_iff check_a11a0060db5d_4 e
example : tests check_a11a0060db5d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第三条（节选）　磷石膏污染防治坚持减量化、资源化、无害化和损害担责原则，
多项原则分项复核
-/
def check_218f6b4eadcd_3 : Rule :=
  ⟨"磷石膏污染防治", "坚持", "减量化", "资源化", ["无害化和损害担责"]⟩
theorem rule_218f6b4eadcd_3 (e : Evidence) :
    review check_218f6b4eadcd_3 e = .met ↔ confirmed check_218f6b4eadcd_3 e :=
  met_iff check_218f6b4eadcd_3 e
example : tests check_218f6b4eadcd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第三条（节选）　耕地质量保护遵循科学规划、严格保护、综合治理、永续利用的原则。
多项原则分项复核
-/
def check_bfd734c6c040_3 : Rule :=
  ⟨"耕地质量保护", "遵循", "科学规划", "严格保护", ["综合治理", "永续利用"]⟩
theorem rule_bfd734c6c040_3 (e : Evidence) :
    review check_bfd734c6c040_3 e = .met ↔ confirmed check_bfd734c6c040_3 e :=
  met_iff check_bfd734c6c040_3 e
example : tests check_bfd734c6c040_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第三条（节选）　节约用水工作坚持节水优先、统筹规划、总量控制、高效利用的原则，
多项原则分项复核
-/
def check_bc94d2a8ca32_3 : Rule :=
  ⟨"节约用水工作", "坚持", "节水优先", "统筹规划", ["总量控制", "高效利用"]⟩
theorem rule_bc94d2a8ca32_3 (e : Evidence) :
    review check_bc94d2a8ca32_3 e = .met ↔ confirmed check_bc94d2a8ca32_3 e :=
  met_iff check_bc94d2a8ca32_3 e
example : tests check_bc94d2a8ca32_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第九条（节选）　各部门及其所属单位应当按照科学规范、厉行节约、绿色环保的原则，
多项原则分项复核
-/
def check_c95021a4b8fc_9 : Rule :=
  ⟨"各部门及其所属单位应当", "按照", "科学规范", "厉行节约", ["绿色环保"]⟩
theorem rule_c95021a4b8fc_9 (e : Evidence) :
    review check_c95021a4b8fc_9 e = .met ↔ confirmed check_c95021a4b8fc_9 e :=
  met_iff check_c95021a4b8fc_9 e
example : tests check_c95021a4b8fc_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第五条（节选）　行政执法应当严格依照法定权限和程序，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_5c25e84629db_5 : Rule :=
  ⟨"行政执法应当严格依照法定权限和程序，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_5c25e84629db_5 (e : Evidence) :
    review check_5c25e84629db_5 e = .met ↔ confirmed check_5c25e84629db_5 e :=
  met_iff check_5c25e84629db_5 e
example : tests check_5c25e84629db_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三条（节选）　船舶污染防治应当坚持预防为主、防治结合、统筹协调、综合治理的原则，
多项原则分项复核
-/
def check_5dcb054b2bcb_3 : Rule :=
  ⟨"船舶污染防治应当", "坚持", "预防为主", "防治结合", ["统筹协调", "综合治理"]⟩
theorem rule_5dcb054b2bcb_3 (e : Evidence) :
    review check_5dcb054b2bcb_3 e = .met ↔ confirmed check_5dcb054b2bcb_3 e :=
  met_iff check_5dcb054b2bcb_3 e
example : tests check_5dcb054b2bcb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第四条（节选）　防雷工作坚持安全第一、预防为主、防治结合原则。
多项原则分项复核
-/
def check_0be4e1b69f9a_4 : Rule :=
  ⟨"防雷工作", "坚持", "安全第一", "预防为主", ["防治结合"]⟩
theorem rule_0be4e1b69f9a_4 (e : Evidence) :
    review check_0be4e1b69f9a_4 e = .met ↔ confirmed check_0be4e1b69f9a_4 e :=
  met_iff check_0be4e1b69f9a_4 e
example : tests check_0be4e1b69f9a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十四条（节选）　乡镇人民政府、街道办事处应当根据国土空间规划要求，按照方便群众、合理布局、保障安全的原则，
多项原则分项复核
-/
def check_73230c315ebb_44 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当根据国土空间规划要求，", "按照", "方便群众", "合理布局", ["保障安全"]⟩
theorem rule_73230c315ebb_44 (e : Evidence) :
    review check_73230c315ebb_44 e = .met ↔ confirmed check_73230c315ebb_44 e :=
  met_iff check_73230c315ebb_44 e
example : tests check_73230c315ebb_44 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
