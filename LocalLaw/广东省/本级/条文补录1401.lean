import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三条（节选）　专利工作应当遵循激励创造、有效应用、依法保护、科学管理的原则。
并列原则核对
-/
def check_507b1c70ffe5_3 : Rule := ⟨.principles, "专利工作", "遵循", "激励创造", ["有效应用", "依法保护", "科学管理"]⟩
theorem rule_507b1c70ffe5_3 (e : Evidence) :
    review check_507b1c70ffe5_3 e = .unmet ↔ gap check_507b1c70ffe5_3 e :=
  gap_iff check_507b1c70ffe5_3 e
example : tests check_507b1c70ffe5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十一条（节选）　建设水工程，应当符合相关流域的综合规划，
规划方案核对
-/
def check_7ddfa9096da2_11 : Rule := ⟨.planning, "建设水工程，", "符合", "相关流域的综合规划", []⟩
theorem rule_7ddfa9096da2_11 (e : Evidence) :
    review check_7ddfa9096da2_11 e = .unmet ↔ gap check_7ddfa9096da2_11 e :=
  gap_iff check_7ddfa9096da2_11 e
example : tests check_7ddfa9096da2_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十二条（节选）　制定流域水量分配方案，应当遵循公平公正、可持续利用和节约保护、水质水量双控制的原则，
并列原则核对
-/
def check_7ddfa9096da2_12 : Rule := ⟨.principles, "制定流域水量分配方案，", "遵循", "公平公正", ["可持续利用和节约保护", "水质水量双控制"]⟩
theorem rule_7ddfa9096da2_12 (e : Evidence) :
    review check_7ddfa9096da2_12 e = .unmet ↔ gap check_7ddfa9096da2_12 e :=
  gap_iff check_7ddfa9096da2_12 e
example : tests check_7ddfa9096da2_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十九条（节选）　流域内的水库、水电站、闸坝和取水工程等管理单位，应当执行年度水量调度计划和有关运行管理规程，
标准规范核对
-/
def check_7ddfa9096da2_19 : Rule := ⟨.technical, "流域内的水库、水电站、闸坝和取水工程等管理单位，", "执行", "年度水量调度计划和有关运行管理规程", []⟩
theorem rule_7ddfa9096da2_19 (e : Evidence) :
    review check_7ddfa9096da2_19 e = .unmet ↔ gap check_7ddfa9096da2_19 e :=
  gap_iff check_7ddfa9096da2_19 e
example : tests check_7ddfa9096da2_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三条（节选）　人才工作应当坚持党管人才、服务发展大局、突出市场导向、体现分类施策、扩大人才开放的原则。
并列原则核对
-/
def check_e065a9c9c60c_3 : Rule := ⟨.principles, "人才工作", "坚持", "党管人才", ["服务发展大局", "突出市场导向", "体现分类施策", "扩大人才开放"]⟩
theorem rule_e065a9c9c60c_3 (e : Evidence) :
    review check_e065a9c9c60c_3 e = .unmet ↔ gap check_e065a9c9c60c_3 e :=
  gap_iff check_e065a9c9c60c_3 e
example : tests check_e065a9c9c60c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四条（节选）　开展集体协商、订立集体合同，应当遵循合法、公平、平等自愿、协商一致、诚实信用的原则，
并列原则核对
-/
def check_bc12a371715c_4 : Rule := ⟨.principles, "开展集体协商、订立集体合同，", "遵循", "合法", ["公平", "平等自愿", "协商一致", "诚实信用"]⟩
theorem rule_bc12a371715c_4 (e : Evidence) :
    review check_bc12a371715c_4 e = .unmet ↔ gap check_bc12a371715c_4 e :=
  gap_iff check_bc12a371715c_4 e
example : tests check_bc12a371715c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第六条（节选）　新建、改建、扩建体育场（馆）必须符合城市总体规划和体育设施发展规划，
规划方案核对
-/
def check_0000635c91b0_6 : Rule := ⟨.planning, "新建、改建、扩建体育场（馆）", "符合", "城市总体规划和体育设施发展规划", []⟩
theorem rule_0000635c91b0_6 (e : Evidence) :
    review check_0000635c91b0_6 e = .unmet ↔ gap check_0000635c91b0_6 e :=
  gap_iff check_0000635c91b0_6 e
example : tests check_0000635c91b0_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第三条（节选）　供用电应当遵循安全可靠、高效有序、保障民生、节能减排的原则，
并列原则核对
-/
def check_ee428110763c_3 : Rule := ⟨.principles, "供用电", "遵循", "安全可靠", ["高效有序", "保障民生", "节能减排"]⟩
theorem rule_ee428110763c_3 (e : Evidence) :
    review check_ee428110763c_3 e = .unmet ↔ gap check_ee428110763c_3 e :=
  gap_iff check_ee428110763c_3 e
example : tests check_ee428110763c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第三条（节选）　促进海洋经济高质量发展，应当遵循陆海统筹、创新引领、绿色发展、开放合作的原则。
并列原则核对
-/
def check_16d08a6506ba_3 : Rule := ⟨.principles, "促进海洋经济高质量发展，", "遵循", "陆海统筹", ["创新引领", "绿色发展", "开放合作"]⟩
theorem rule_16d08a6506ba_3 (e : Evidence) :
    review check_16d08a6506ba_3 e = .unmet ↔ gap check_16d08a6506ba_3 e :=
  gap_iff check_16d08a6506ba_3 e
example : tests check_16d08a6506ba_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第八条（节选）　编制本省轨道交通相关规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_aa3c24ee55fb_8 : Rule := ⟨.planning, "编制本省轨道交通相关规划", "遵循", "国土空间总体规划", []⟩
theorem rule_aa3c24ee55fb_8 (e : Evidence) :
    review check_aa3c24ee55fb_8 e = .unmet ↔ gap check_aa3c24ee55fb_8 e :=
  gap_iff check_aa3c24ee55fb_8 e
example : tests check_aa3c24ee55fb_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第三条（节选）　促进革命老区发展应当坚持统筹兼顾、分类指导、突出重点、倾斜支持的原则，
并列原则核对
-/
def check_559d4d0ca74f_3 : Rule := ⟨.principles, "促进革命老区发展", "坚持", "统筹兼顾", ["分类指导", "突出重点", "倾斜支持"]⟩
theorem rule_559d4d0ca74f_3 (e : Evidence) :
    review check_559d4d0ca74f_3 e = .unmet ↔ gap check_559d4d0ca74f_3 e :=
  gap_iff check_559d4d0ca74f_3 e
example : tests check_559d4d0ca74f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十四条（节选）　公共体育设施的建设选址，应当符合公共体育设施建设规划，
规划方案核对
-/
def check_38b348623363_24 : Rule := ⟨.planning, "公共体育设施的建设选址，", "符合", "公共体育设施建设规划", []⟩
theorem rule_38b348623363_24 (e : Evidence) :
    review check_38b348623363_24 e = .unmet ↔ gap check_38b348623363_24 e :=
  gap_iff check_38b348623363_24 e
example : tests check_38b348623363_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十三条（节选）　收费公路的设立应当符合国家和省的有关规定，
规定要求核对
-/
def check_98c9515980b5_33 : Rule := ⟨.provisions, "收费公路的设立", "符合", "国家和省的有关规定", []⟩
theorem rule_98c9515980b5_33 (e : Evidence) :
    review check_98c9515980b5_33 e = .unmet ↔ gap check_98c9515980b5_33 e :=
  gap_iff check_98c9515980b5_33 e
example : tests check_98c9515980b5_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第三十条（节选）　养老机构的设立应当符合国家有关规定，
规定要求核对
-/
def check_5097f06455cc_30 : Rule := ⟨.provisions, "养老机构的设立", "符合", "国家有关规定", []⟩
theorem rule_5097f06455cc_30 (e : Evidence) :
    review check_5097f06455cc_30 e = .unmet ↔ gap check_5097f06455cc_30 e :=
  gap_iff check_5097f06455cc_30 e
example : tests check_5097f06455cc_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第三条（节选）　促进制造业高质量发展，应当遵循市场主导、政府引导、改革引领、开放融合、创新驱动、区域协调的原则，
并列原则核对
-/
def check_6c2d48c4bdde_3 : Rule := ⟨.principles, "促进制造业高质量发展，", "遵循", "市场主导", ["政府引导", "改革引领", "开放融合", "创新驱动", "区域协调"]⟩
theorem rule_6c2d48c4bdde_3 (e : Evidence) :
    review check_6c2d48c4bdde_3 e = .unmet ↔ gap check_6c2d48c4bdde_3 e :=
  gap_iff check_6c2d48c4bdde_3 e
example : tests check_6c2d48c4bdde_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第五条（节选）　化妆品生产经营者从事生产经营活动应当遵守法律法规和有关规范、标准，
标准规范核对
-/
def check_da649505dfcc_5 : Rule := ⟨.technical, "化妆品生产经营者从事生产经营活动", "遵守", "法律法规和有关规范、标准", []⟩
theorem rule_da649505dfcc_5 (e : Evidence) :
    review check_da649505dfcc_5 e = .unmet ↔ gap check_da649505dfcc_5 e :=
  gap_iff check_da649505dfcc_5 e
example : tests check_da649505dfcc_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二十四条（节选）　医疗废物集中处置设施的建设应当符合本省环境保护规划纲要的要求。
规定要求核对
-/
def check_2ea226a6781a_24 : Rule := ⟨.provisions, "医疗废物集中处置设施的建设", "符合", "本省环境保护规划纲要的要求", []⟩
theorem rule_2ea226a6781a_24 (e : Evidence) :
    review check_2ea226a6781a_24 e = .unmet ↔ gap check_2ea226a6781a_24 e :=
  gap_iff check_2ea226a6781a_24 e
example : tests check_2ea226a6781a_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第四条（节选）　实行厂务公开，应当遵循法律法规的规定，
规定要求核对
-/
def check_49e727816ee5_4 : Rule := ⟨.provisions, "实行厂务公开，", "遵循", "法律法规的规定", []⟩
theorem rule_49e727816ee5_4 (e : Evidence) :
    review check_49e727816ee5_4 e = .unmet ↔ gap check_49e727816ee5_4 e :=
  gap_iff check_49e727816ee5_4 e
example : tests check_49e727816ee5_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十一条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护范围内的土地利用和建设活动，应当符合保护规划的要求。
规划方案核对
-/
def check_4d2c208bd80d_21 : Rule := ⟨.planning, "历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护范围内的土地利用和建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_4d2c208bd80d_21 (e : Evidence) :
    review check_4d2c208bd80d_21 e = .unmet ↔ gap check_4d2c208bd80d_21 e :=
  gap_iff check_4d2c208bd80d_21 e
example : tests check_4d2c208bd80d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第五条（节选）　市场管理应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_a240eddbb710_5 : Rule := ⟨.principles, "市场管理", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_a240eddbb710_5 (e : Evidence) :
    review check_a240eddbb710_5 e = .unmet ↔ gap check_a240eddbb710_5 e :=
  gap_iff check_a240eddbb710_5 e
example : tests check_a240eddbb710_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第六条（节选）　市场规划应当符合国土空间规划，
规划方案核对
-/
def check_a240eddbb710_6 : Rule := ⟨.planning, "市场规划", "符合", "国土空间规划", []⟩
theorem rule_a240eddbb710_6 (e : Evidence) :
    review check_a240eddbb710_6 e = .unmet ↔ gap check_a240eddbb710_6 e :=
  gap_iff check_a240eddbb710_6 e
example : tests check_a240eddbb710_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十一条（节选）　地名通名的使用应当符合国家和省的有关规定。
规定要求核对
-/
def check_de589094c9ee_11 : Rule := ⟨.provisions, "地名通名的使用", "符合", "国家和省的有关规定", []⟩
theorem rule_de589094c9ee_11 (e : Evidence) :
    review check_de589094c9ee_11 e = .unmet ↔ gap check_de589094c9ee_11 e :=
  gap_iff check_de589094c9ee_11 e
example : tests check_de589094c9ee_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第二十六条（节选）　地名的书写、译写、拼写应当符合国家有关规定。
规定要求核对
-/
def check_de589094c9ee_26 : Rule := ⟨.provisions, "地名的书写、译写、拼写", "符合", "国家有关规定", []⟩
theorem rule_de589094c9ee_26 (e : Evidence) :
    review check_de589094c9ee_26 e = .unmet ↔ gap check_de589094c9ee_26 e :=
  gap_iff check_de589094c9ee_26 e
example : tests check_de589094c9ee_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第三条（节选）　地方志工作应当坚持依法治志、存真求实、确保质量的原则。
并列原则核对
-/
def check_86e00acbdc40_3 : Rule := ⟨.principles, "地方志工作", "坚持", "依法治志", ["存真求实", "确保质量"]⟩
theorem rule_86e00acbdc40_3 (e : Evidence) :
    review check_86e00acbdc40_3 e = .unmet ↔ gap check_86e00acbdc40_3 e :=
  gap_iff check_86e00acbdc40_3 e
example : tests check_86e00acbdc40_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十三条（节选）　生产者、销售者应当执行国家和省关于限制产品过度包装的标准和要求，
规定要求核对
-/
def check_f58a6e422c0b_13 : Rule := ⟨.provisions, "生产者、销售者", "执行", "国家和省关于限制产品过度包装的标准和要求", []⟩
theorem rule_f58a6e422c0b_13 (e : Evidence) :
    review check_f58a6e422c0b_13 e = .unmet ↔ gap check_f58a6e422c0b_13 e :=
  gap_iff check_f58a6e422c0b_13 e
example : tests check_f58a6e422c0b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第三十七条（节选）　生活垃圾处理设施建设应当符合国家和省的有关技术标准和要求。
规定要求核对
-/
def check_f58a6e422c0b_37 : Rule := ⟨.provisions, "生活垃圾处理设施建设", "符合", "国家和省的有关技术标准和要求", []⟩
theorem rule_f58a6e422c0b_37 (e : Evidence) :
    review check_f58a6e422c0b_37 e = .unmet ↔ gap check_f58a6e422c0b_37 e :=
  gap_iff check_f58a6e422c0b_37 e
example : tests check_f58a6e422c0b_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三条（节选）　各类专项规划，涉及土地利用和空间布局的，应当符合城乡规划。
规划方案核对
-/
def check_af315c3996bd_3 : Rule := ⟨.planning, "各类专项规划，涉及土地利用和空间布局的，", "符合", "城乡规划", []⟩
theorem rule_af315c3996bd_3 (e : Evidence) :
    review check_af315c3996bd_3 e = .unmet ↔ gap check_af315c3996bd_3 e :=
  gap_iff check_af315c3996bd_3 e
example : tests check_af315c3996bd_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十七条（节选）　控制性详细规划的编制，应当符合国家和省的相关技术标准和规范，
规定要求核对
-/
def check_af315c3996bd_17 : Rule := ⟨.provisions, "控制性详细规划的编制，", "符合", "国家和省的相关技术标准和规范", []⟩
theorem rule_af315c3996bd_17 (e : Evidence) :
    review check_af315c3996bd_17 e = .unmet ↔ gap check_af315c3996bd_17 e :=
  gap_iff check_af315c3996bd_17 e
example : tests check_af315c3996bd_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第二十七条（节选）　建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_af315c3996bd_27 : Rule := ⟨.planning, "建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_af315c3996bd_27 (e : Evidence) :
    review check_af315c3996bd_27 e = .unmet ↔ gap check_af315c3996bd_27 e :=
  gap_iff check_af315c3996bd_27 e
example : tests check_af315c3996bd_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第四十二条（节选）　建设工程设计方案应当符合规划条件、相关技术标准和规范，
规定要求核对
-/
def check_af315c3996bd_42 : Rule := ⟨.provisions, "建设工程设计方案", "符合", "规划条件、相关技术标准和规范", []⟩
theorem rule_af315c3996bd_42 (e : Evidence) :
    review check_af315c3996bd_42 e = .unmet ↔ gap check_af315c3996bd_42 e :=
  gap_iff check_af315c3996bd_42 e
example : tests check_af315c3996bd_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第七条（节选）　基本农田保护区划区定界应当遵守国家规定的技术规程，
标准规范核对
-/
def check_7d307a6cf9f1_7 : Rule := ⟨.technical, "基本农田保护区划区定界", "遵守", "国家规定的技术规程", []⟩
theorem rule_7d307a6cf9f1_7 (e : Evidence) :
    review check_7d307a6cf9f1_7 e = .unmet ↔ gap check_7d307a6cf9f1_7 e :=
  gap_iff check_7d307a6cf9f1_7 e
example : tests check_7d307a6cf9f1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第八条（节选）　学生应当遵守法律法规和学校的安全管理制度，
规定要求核对
-/
def check_1f6be3fb7d81_8 : Rule := ⟨.provisions, "学生", "遵守", "法律法规和学校的安全管理制度", []⟩
theorem rule_1f6be3fb7d81_8 (e : Evidence) :
    review check_1f6be3fb7d81_8 e = .unmet ↔ gap check_1f6be3fb7d81_8 e :=
  gap_iff check_1f6be3fb7d81_8 e
example : tests check_1f6be3fb7d81_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第三条（节选）　政府的价格行为，应当遵循合法、公平、公开和效率的原则，
并列原则核对
-/
def check_a286ee24b324_3 : Rule := ⟨.principles, "政府的价格行为，", "遵循", "合法", ["公平", "公开和效率"]⟩
theorem rule_a286ee24b324_3 (e : Evidence) :
    review check_a286ee24b324_3 e = .unmet ↔ gap check_a286ee24b324_3 e :=
  gap_iff check_a286ee24b324_3 e
example : tests check_a286ee24b324_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三十五条（节选）　用人单位应当执行国家和省有关女职工劳动保护的规定，
规定要求核对
-/
def check_085a7ebd5578_35 : Rule := ⟨.provisions, "用人单位", "执行", "国家和省有关女职工劳动保护的规定", []⟩
theorem rule_085a7ebd5578_35 (e : Evidence) :
    review check_085a7ebd5578_35 e = .unmet ↔ gap check_085a7ebd5578_35 e :=
  gap_iff check_085a7ebd5578_35 e
example : tests check_085a7ebd5578_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十条（节选）　设立律师事务所，其申请的名称应当符合国务院司法行政部门有关律师事务所名称管理的规定，
规定要求核对
-/
def check_3f7309f9e04f_10 : Rule := ⟨.provisions, "设立律师事务所，其申请的名称", "符合", "国务院司法行政部门有关律师事务所名称管理的规定", []⟩
theorem rule_3f7309f9e04f_10 (e : Evidence) :
    review check_3f7309f9e04f_10 e = .unmet ↔ gap check_3f7309f9e04f_10 e :=
  gap_iff check_3f7309f9e04f_10 e
example : tests check_3f7309f9e04f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第二十八条（节选）　产品包装应当符合国家有关标准，
标准规范核对
-/
def check_c16cb11b4deb_28 : Rule := ⟨.technical, "产品包装", "符合", "国家有关标准", []⟩
theorem rule_c16cb11b4deb_28 (e : Evidence) :
    review check_c16cb11b4deb_28 e = .unmet ↔ gap check_c16cb11b4deb_28 e :=
  gap_iff check_c16cb11b4deb_28 e
example : tests check_c16cb11b4deb_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第四条（节选）　招标投标活动应当遵循公开、公平、公正、择优和诚实信用的原则。
并列原则核对
-/
def check_5a53884468f0_4 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正", "择优和诚实信用"]⟩
theorem rule_5a53884468f0_4 (e : Evidence) :
    review check_5a53884468f0_4 e = .unmet ↔ gap check_5a53884468f0_4 e :=
  gap_iff check_5a53884468f0_4 e
example : tests check_5a53884468f0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第四条（节选）　文物的所有者必须遵守国家有关文物保护的法律、法规的规定。
规定要求核对
-/
def check_796684305ebc_4 : Rule := ⟨.provisions, "文物的所有者", "遵守", "国家有关文物保护的法律、法规的规定", []⟩
theorem rule_796684305ebc_4 (e : Evidence) :
    review check_796684305ebc_4 e = .unmet ↔ gap check_796684305ebc_4 e :=
  gap_iff check_796684305ebc_4 e
example : tests check_796684305ebc_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第二十四条（节选）　储存可燃物资仓库的管理，必须执行消防技术标准和管理规定，
规定要求核对
-/
def check_376e2d9f083a_24 : Rule := ⟨.provisions, "储存可燃物资仓库的管理，", "执行", "消防技术标准和管理规定", []⟩
theorem rule_376e2d9f083a_24 (e : Evidence) :
    review check_376e2d9f083a_24 e = .unmet ↔ gap check_376e2d9f083a_24 e :=
  gap_iff check_376e2d9f083a_24 e
example : tests check_376e2d9f083a_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三条（节选）　从事计量活动应当遵循科学规范、诚实信用、守法经营的原则。
并列原则核对
-/
def check_ee598fe0c04e_3 : Rule := ⟨.principles, "从事计量活动", "遵循", "科学规范", ["诚实信用", "守法经营"]⟩
theorem rule_ee598fe0c04e_3 (e : Evidence) :
    review check_ee598fe0c04e_3 e = .unmet ↔ gap check_ee598fe0c04e_3 e :=
  gap_iff check_ee598fe0c04e_3 e
example : tests check_ee598fe0c04e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十条（节选）　商品净含量的计量偏差应当符合国家和省的有关规定。
规定要求核对
-/
def check_ee598fe0c04e_30 : Rule := ⟨.provisions, "商品净含量的计量偏差", "符合", "国家和省的有关规定", []⟩
theorem rule_ee598fe0c04e_30 (e : Evidence) :
    review check_ee598fe0c04e_30 e = .unmet ↔ gap check_ee598fe0c04e_30 e :=
  gap_iff check_ee598fe0c04e_30 e
example : tests check_ee598fe0c04e_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十九条（节选）　岭南中药材进行产地初加工应当符合国家中药材生产质量管理规范，
标准规范核对
-/
def check_9a527fc6e3f4_39 : Rule := ⟨.technical, "岭南中药材进行产地初加工", "符合", "国家中药材生产质量管理规范", []⟩
theorem rule_9a527fc6e3f4_39 (e : Evidence) :
    review check_9a527fc6e3f4_39 e = .unmet ↔ gap check_9a527fc6e3f4_39 e :=
  gap_iff check_9a527fc6e3f4_39 e
example : tests check_9a527fc6e3f4_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第三条（节选）　各级人民政府及其监管部门实施市场监管，应当遵循合法适当、公平公正、诚信透明、便民高效、权责一致的原则。
并列原则核对
-/
def check_4dc9ee201108_3 : Rule := ⟨.principles, "各级人民政府及其监管部门实施市场监管，", "遵循", "合法适当", ["公平公正", "诚信透明", "便民高效", "权责一致"]⟩
theorem rule_4dc9ee201108_3 (e : Evidence) :
    review check_4dc9ee201108_3 e = .unmet ↔ gap check_4dc9ee201108_3 e :=
  gap_iff check_4dc9ee201108_3 e
example : tests check_4dc9ee201108_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第四条（节选）　从事建设工程勘察、设计活动，应当坚持先勘察、后设计、再施工的原则。
并列原则核对
-/
def check_7dc95508f848_4 : Rule := ⟨.principles, "从事建设工程勘察、设计活动，", "坚持", "先勘察", ["后设计", "再施工"]⟩
theorem rule_7dc95508f848_4 (e : Evidence) :
    review check_7dc95508f848_4 e = .unmet ↔ gap check_7dc95508f848_4 e :=
  gap_iff check_7dc95508f848_4 e
example : tests check_7dc95508f848_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十四条（节选）　建设工程勘察、设计文件编制应当符合城乡规划、抗震防灾要求，
规定要求核对
-/
def check_7dc95508f848_14 : Rule := ⟨.provisions, "建设工程勘察、设计文件编制", "符合", "城乡规划、抗震防灾要求", []⟩
theorem rule_7dc95508f848_14 (e : Evidence) :
    review check_7dc95508f848_14 e = .unmet ↔ gap check_7dc95508f848_14 e :=
  gap_iff check_7dc95508f848_14 e
example : tests check_7dc95508f848_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三条（节选）　建设工程质量应当符合法律、法规、规章和技术标准的规定，
规定要求核对
-/
def check_fd2496bc8ea2_3 : Rule := ⟨.provisions, "建设工程质量", "符合", "法律、法规、规章和技术标准的规定", []⟩
theorem rule_fd2496bc8ea2_3 (e : Evidence) :
    review check_fd2496bc8ea2_3 e = .unmet ↔ gap check_fd2496bc8ea2_3 e :=
  gap_iff check_fd2496bc8ea2_3 e
example : tests check_fd2496bc8ea2_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第二十六条（节选）　捐赠、资助财产的使用应当符合法律法规的规定和志愿服务组织的章程，
规定要求核对
-/
def check_2965f1952397_26 : Rule := ⟨.provisions, "捐赠、资助财产的使用", "符合", "法律法规的规定和志愿服务组织的章程", []⟩
theorem rule_2965f1952397_26 (e : Evidence) :
    review check_2965f1952397_26 e = .unmet ↔ gap check_2965f1952397_26 e :=
  gap_iff check_2965f1952397_26 e
example : tests check_2965f1952397_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十六条（节选）　快递包装应当符合强制性国家标准；
标准规范核对
-/
def check_cddbaa8c4725_36 : Rule := ⟨.technical, "快递包装", "符合", "强制性国家标准", []⟩
theorem rule_cddbaa8c4725_36 (e : Evidence) :
    review check_cddbaa8c4725_36 e = .unmet ↔ gap check_cddbaa8c4725_36 e :=
  gap_iff check_cddbaa8c4725_36 e
example : tests check_cddbaa8c4725_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第十二条（节选）　新建、迁建、扩建、重建、改建成品油零售网点，应当符合成品油零售网点发展规划，
规划方案核对
-/
def check_c1cb9277218b_12 : Rule := ⟨.planning, "新建、迁建、扩建、重建、改建成品油零售网点，", "符合", "成品油零售网点发展规划", []⟩
theorem rule_c1cb9277218b_12 (e : Evidence) :
    review check_c1cb9277218b_12 e = .unmet ↔ gap check_c1cb9277218b_12 e :=
  gap_iff check_c1cb9277218b_12 e
example : tests check_c1cb9277218b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第三条（节选）　政务服务数字化应当坚持整体协同、公平普惠、数据赋能、高效便民、安全发展的原则。
并列原则核对
-/
def check_dfc53b17879f_3 : Rule := ⟨.principles, "政务服务数字化", "坚持", "整体协同", ["公平普惠", "数据赋能", "高效便民", "安全发展"]⟩
theorem rule_dfc53b17879f_3 (e : Evidence) :
    review check_dfc53b17879f_3 e = .unmet ↔ gap check_dfc53b17879f_3 e :=
  gap_iff check_dfc53b17879f_3 e
example : tests check_dfc53b17879f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第三条（节选）　数字经济发展应当遵循创新引领、数据驱动、融合赋能、包容审慎、安全发展的原则。
并列原则核对
-/
def check_d52d99da2583_3 : Rule := ⟨.principles, "数字经济发展", "遵循", "创新引领", ["数据驱动", "融合赋能", "包容审慎", "安全发展"]⟩
theorem rule_d52d99da2583_3 (e : Evidence) :
    review check_d52d99da2583_3 e = .unmet ↔ gap check_d52d99da2583_3 e :=
  gap_iff check_d52d99da2583_3 e
example : tests check_d52d99da2583_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十三条（节选）　易地重建应当符合规划的要求，
规划方案核对
-/
def check_296539ecca20_13 : Rule := ⟨.planning, "易地重建", "符合", "规划的要求", []⟩
theorem rule_296539ecca20_13 (e : Evidence) :
    review check_296539ecca20_13 e = .unmet ↔ gap check_296539ecca20_13 e :=
  gap_iff check_296539ecca20_13 e
example : tests check_296539ecca20_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十四条（节选）　无线电站址资源规划应当符合资源共享的管理要求。
规定要求核对
-/
def check_ef99b9ac4dbb_14 : Rule := ⟨.provisions, "无线电站址资源规划", "符合", "资源共享的管理要求", []⟩
theorem rule_ef99b9ac4dbb_14 (e : Evidence) :
    review check_ef99b9ac4dbb_14 e = .unmet ↔ gap check_ef99b9ac4dbb_14 e :=
  gap_iff check_ef99b9ac4dbb_14 e
example : tests check_ef99b9ac4dbb_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十条（节选）　工业、科学、医疗设备、电气化运输系统、高压电力线、信息技术设备、机动车（船）点火装置以及其他电器装置产生的无线电波辐射，应当符合国家强制性标准和国家无线电管理规定，
规定要求核对
-/
def check_ef99b9ac4dbb_20 : Rule := ⟨.provisions, "工业、科学、医疗设备、电气化运输系统、高压电力线、信息技术设备、机动车（船）点火装置以及其他电器装置产生的无线电波辐射，", "符合", "国家强制性标准和国家无线电管理规定", []⟩
theorem rule_ef99b9ac4dbb_20 (e : Evidence) :
    review check_ef99b9ac4dbb_20 e = .unmet ↔ gap check_ef99b9ac4dbb_20 e :=
  gap_iff check_ef99b9ac4dbb_20 e
example : tests check_ef99b9ac4dbb_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三十条（节选）　向未成年人开放的活动场所应当符合国家和行业安全标准。
标准规范核对
-/
def check_a2efe1393b67_30 : Rule := ⟨.technical, "向未成年人开放的活动场所", "符合", "国家和行业安全标准", []⟩
theorem rule_a2efe1393b67_30 (e : Evidence) :
    review check_a2efe1393b67_30 e = .unmet ↔ gap check_a2efe1393b67_30 e :=
  gap_iff check_a2efe1393b67_30 e
example : tests check_a2efe1393b67_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第二十七条（节选）　票箱应当符合安全、保密的要求。
规定要求核对
-/
def check_d7af62f10d57_27 : Rule := ⟨.provisions, "票箱", "符合", "安全、保密的要求", []⟩
theorem rule_d7af62f10d57_27 (e : Evidence) :
    review check_d7af62f10d57_27 e = .unmet ↔ gap check_d7af62f10d57_27 e :=
  gap_iff check_d7af62f10d57_27 e
example : tests check_d7af62f10d57_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第二十二条（节选）　制定团体标准应当遵循开放、透明、公平的原则，
并列原则核对
-/
def check_847b7b9ab5dc_22 : Rule := ⟨.principles, "制定团体标准", "遵循", "开放", ["透明", "公平"]⟩
theorem rule_847b7b9ab5dc_22 (e : Evidence) :
    review check_847b7b9ab5dc_22 e = .unmet ↔ gap check_847b7b9ab5dc_22 e :=
  gap_iff check_847b7b9ab5dc_22 e
example : tests check_847b7b9ab5dc_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十九条（节选）　赠送、交换、出售非国家所有的档案，应当遵守国家保密规定，
规定要求核对
-/
def check_a0809deadbb0_29 : Rule := ⟨.provisions, "赠送、交换、出售非国家所有的档案，", "遵守", "国家保密规定", []⟩
theorem rule_a0809deadbb0_29 (e : Evidence) :
    review check_a0809deadbb0_29 e = .unmet ↔ gap check_a0809deadbb0_29 e :=
  gap_iff check_a0809deadbb0_29 e
example : tests check_a0809deadbb0_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第二十三条（节选）　植树造林应当遵守造林技术规程，
标准规范核对
-/
def check_3dc273cf44ae_23 : Rule := ⟨.technical, "植树造林", "遵守", "造林技术规程", []⟩
theorem rule_3dc273cf44ae_23 (e : Evidence) :
    review check_3dc273cf44ae_23 e = .unmet ↔ gap check_3dc273cf44ae_23 e :=
  gap_iff check_3dc273cf44ae_23 e
example : tests check_3dc273cf44ae_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三十五条（节选）　开展林下种养应当遵守国家和省的有关规定，
规定要求核对
-/
def check_3dc273cf44ae_35 : Rule := ⟨.provisions, "开展林下种养", "遵守", "国家和省的有关规定", []⟩
theorem rule_3dc273cf44ae_35 (e : Evidence) :
    review check_3dc273cf44ae_35 e = .unmet ↔ gap check_3dc273cf44ae_35 e :=
  gap_iff check_3dc273cf44ae_35 e
example : tests check_3dc273cf44ae_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十二条（节选）　国有公益林的采伐还应当符合森林经营方案的规划。
规划方案核对
-/
def check_3dc273cf44ae_42 : Rule := ⟨.planning, "国有公益林的采伐还", "符合", "森林经营方案的规划", []⟩
theorem rule_3dc273cf44ae_42 (e : Evidence) :
    review check_3dc273cf44ae_42 e = .unmet ↔ gap check_3dc273cf44ae_42 e :=
  gap_iff check_3dc273cf44ae_42 e
example : tests check_3dc273cf44ae_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第十二条（节选）　气候资源探测应当执行国家规定的气候资源探测方法、标准和规范，
规定要求核对
-/
def check_c97c41010556_12 : Rule := ⟨.provisions, "气候资源探测", "执行", "国家规定的气候资源探测方法、标准和规范", []⟩
theorem rule_c97c41010556_12 (e : Evidence) :
    review check_c97c41010556_12 e = .unmet ↔ gap check_c97c41010556_12 e :=
  gap_iff check_c97c41010556_12 e
example : tests check_c97c41010556_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第十三条（节选）　气候资源探测资料的收集、处理、存储、传输、发布、共享等，应当符合国家有关标准、技术规范和保密规定。
规定要求核对
-/
def check_c97c41010556_13 : Rule := ⟨.provisions, "气候资源探测资料的收集、处理、存储、传输、发布、共享等，", "符合", "国家有关标准、技术规范和保密规定", []⟩
theorem rule_c97c41010556_13 (e : Evidence) :
    review check_c97c41010556_13 e = .unmet ↔ gap check_c97c41010556_13 e :=
  gap_iff check_c97c41010556_13 e
example : tests check_c97c41010556_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第九条（节选）　从事气瓶充装、检验和瓶装气体运输、经营活动的单位和个人，应当遵守有关法律、法规、安全技术规范和标准的规定。
规定要求核对
-/
def check_77abbe477540_9 : Rule := ⟨.provisions, "从事气瓶充装、检验和瓶装气体运输、经营活动的单位和个人，", "遵守", "有关法律、法规、安全技术规范和标准的规定", []⟩
theorem rule_77abbe477540_9 (e : Evidence) :
    review check_77abbe477540_9 e = .unmet ↔ gap check_77abbe477540_9 e :=
  gap_iff check_77abbe477540_9 e
example : tests check_77abbe477540_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第三十二条（节选）　水土保持监测活动应当遵守国家有关技术标准、规范和规程，
标准规范核对
-/
def check_ffbf3ebc24fb_32 : Rule := ⟨.technical, "水土保持监测活动", "遵守", "国家有关技术标准、规范和规程", []⟩
theorem rule_ffbf3ebc24fb_32 (e : Evidence) :
    review check_ffbf3ebc24fb_32 e = .unmet ↔ gap check_ffbf3ebc24fb_32 e :=
  gap_iff check_ffbf3ebc24fb_32 e
example : tests check_ffbf3ebc24fb_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第六条（节选）　水利、海事、国土资源、环境保护、交通运输、海洋与渔业等部门设立的水文测站应当符合水文事业发展规划。
规划方案核对
-/
def check_a1b48d54ba55_6 : Rule := ⟨.planning, "水利、海事、国土资源、环境保护、交通运输、海洋与渔业等部门设立的水文测站", "符合", "水文事业发展规划", []⟩
theorem rule_a1b48d54ba55_6 (e : Evidence) :
    review check_a1b48d54ba55_6 e = .unmet ↔ gap check_a1b48d54ba55_6 e :=
  gap_iff check_a1b48d54ba55_6 e
example : tests check_a1b48d54ba55_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第十七条（节选）　水文监测所使用的技术装备应当符合国家规定的技术要求。
标准规范核对
-/
def check_a1b48d54ba55_17 : Rule := ⟨.technical, "水文监测所使用的技术装备", "符合", "国家规定的技术要求", []⟩
theorem rule_a1b48d54ba55_17 (e : Evidence) :
    review check_a1b48d54ba55_17 e = .unmet ↔ gap check_a1b48d54ba55_17 e :=
  gap_iff check_a1b48d54ba55_17 e
example : tests check_a1b48d54ba55_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第二十九条（节选）　污水集中处理设施的排污口位置设置应当符合水功能区划、水资源保护规划和防洪规划的要求。
规划方案核对
-/
def check_fa0ffd2b5a0f_29 : Rule := ⟨.planning, "污水集中处理设施的排污口位置设置", "符合", "水功能区划、水资源保护规划和防洪规划的要求", []⟩
theorem rule_fa0ffd2b5a0f_29 (e : Evidence) :
    review check_fa0ffd2b5a0f_29 e = .unmet ↔ gap check_fa0ffd2b5a0f_29 e :=
  gap_iff check_fa0ffd2b5a0f_29 e
example : tests check_fa0ffd2b5a0f_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第十五条（节选）　开展绿色水经济活动应当符合相关规划，
规划方案核对
-/
def check_acca8ae37184_15 : Rule := ⟨.planning, "开展绿色水经济活动", "符合", "相关规划", []⟩
theorem rule_acca8ae37184_15 (e : Evidence) :
    review check_acca8ae37184_15 e = .unmet ↔ gap check_acca8ae37184_15 e :=
  gap_iff check_acca8ae37184_15 e
example : tests check_acca8ae37184_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十一条（节选）　河道治理和利用应当符合有关区划、规划、防洪标准、通航标准和其他有关技术要求，
标准规范核对
-/
def check_0a4d2fb00dff_31 : Rule := ⟨.technical, "河道治理和利用", "符合", "有关区划、规划、防洪标准、通航标准和其他有关技术要求", []⟩
theorem rule_0a4d2fb00dff_31 (e : Evidence) :
    review check_0a4d2fb00dff_31 e = .unmet ↔ gap check_0a4d2fb00dff_31 e :=
  gap_iff check_0a4d2fb00dff_31 e
example : tests check_0a4d2fb00dff_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三条（节选）　合作区应当坚持先行先试、政府主导、市场运作、社会协同、共享发展的原则，
并列原则核对
-/
def check_4b047e1ff6a9_3 : Rule := ⟨.principles, "合作区", "坚持", "先行先试", ["政府主导", "市场运作", "社会协同", "共享发展"]⟩
theorem rule_4b047e1ff6a9_3 (e : Evidence) :
    review check_4b047e1ff6a9_3 e = .unmet ↔ gap check_4b047e1ff6a9_3 e :=
  gap_iff check_4b047e1ff6a9_3 e
example : tests check_4b047e1ff6a9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十条（节选）　港口建设应当符合港口规划，
规划方案核对
-/
def check_5cb5fa1f73a2_10 : Rule := ⟨.planning, "港口建设", "符合", "港口规划", []⟩
theorem rule_5cb5fa1f73a2_10 (e : Evidence) :
    review check_5cb5fa1f73a2_10 e = .unmet ↔ gap check_5cb5fa1f73a2_10 e :=
  gap_iff check_5cb5fa1f73a2_10 e
example : tests check_5cb5fa1f73a2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十四条（节选）　港口行政管理部门实施港口经营许可，应当遵循公开、公正、公平的原则。
并列原则核对
-/
def check_5cb5fa1f73a2_14 : Rule := ⟨.principles, "港口行政管理部门实施港口经营许可，", "遵循", "公开", ["公正", "公平"]⟩
theorem rule_5cb5fa1f73a2_14 (e : Evidence) :
    review check_5cb5fa1f73a2_14 e = .unmet ↔ gap check_5cb5fa1f73a2_14 e :=
  gap_iff check_5cb5fa1f73a2_14 e
example : tests check_5cb5fa1f73a2_14 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第二十一条（节选）　进出港口的船舶应当遵守国家有关环境保护的规定，
规定要求核对
-/
def check_5cb5fa1f73a2_21 : Rule := ⟨.provisions, "进出港口的船舶", "遵守", "国家有关环境保护的规定", []⟩
theorem rule_5cb5fa1f73a2_21 (e : Evidence) :
    review check_5cb5fa1f73a2_21 e = .unmet ↔ gap check_5cb5fa1f73a2_21 e :=
  gap_iff check_5cb5fa1f73a2_21 e
example : tests check_5cb5fa1f73a2_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三十六条（节选）　在红树林湿地从事生产经营、生态旅游、科学研究等活动，应当符合保护规划和相关法律法规规定；
规定要求核对
-/
def check_282842e0aa2d_36 : Rule := ⟨.provisions, "在红树林湿地从事生产经营、生态旅游、科学研究等活动，", "符合", "保护规划和相关法律法规规定", []⟩
theorem rule_282842e0aa2d_36 (e : Evidence) :
    review check_282842e0aa2d_36 e = .unmet ↔ gap check_282842e0aa2d_36 e :=
  gap_iff check_282842e0aa2d_36 e
example : tests check_282842e0aa2d_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第十三条（节选）　燃气设施建设应当符合燃气发展规划。
规划方案核对
-/
def check_73217265eb57_13 : Rule := ⟨.planning, "燃气设施建设", "符合", "燃气发展规划", []⟩
theorem rule_73217265eb57_13 (e : Evidence) :
    review check_73217265eb57_13 e = .unmet ↔ gap check_73217265eb57_13 e :=
  gap_iff check_73217265eb57_13 e
example : tests check_73217265eb57_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第十四条（节选）　禽畜饲养场、屠宰场、肉类加工厂以及其他可能对周围环境卫生产生污染和其他公害的各类生产、经营企业及设施，其选址、建设和管理应当符合有关法律法规的规定。
规定要求核对
-/
def check_27e71cb82a11_14 : Rule := ⟨.provisions, "禽畜饲养场、屠宰场、肉类加工厂以及其他可能对周围环境卫生产生污染和其他公害的各类生产、经营企业及设施，其选址、建设和管理", "符合", "有关法律法规的规定", []⟩
theorem rule_27e71cb82a11_14 (e : Evidence) :
    review check_27e71cb82a11_14 e = .unmet ↔ gap check_27e71cb82a11_14 e :=
  gap_iff check_27e71cb82a11_14 e
example : tests check_27e71cb82a11_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第十五条（节选）　景区、景点内的单位、居民和游客应当遵守景区、景点卫生管理制度。
规定要求核对
-/
def check_27e71cb82a11_15 : Rule := ⟨.provisions, "景区、景点内的单位、居民和游客", "遵守", "景区、景点卫生管理制度", []⟩
theorem rule_27e71cb82a11_15 (e : Evidence) :
    review check_27e71cb82a11_15 e = .unmet ↔ gap check_27e71cb82a11_15 e :=
  gap_iff check_27e71cb82a11_15 e
example : tests check_27e71cb82a11_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五十二条（节选）　个人应当遵守法律法规规定，
规定要求核对
-/
def check_27e71cb82a11_52 : Rule := ⟨.provisions, "个人", "遵守", "法律法规规定", []⟩
theorem rule_27e71cb82a11_52 (e : Evidence) :
    review check_27e71cb82a11_52 e = .unmet ↔ gap check_27e71cb82a11_52 e :=
  gap_iff check_27e71cb82a11_52 e
example : tests check_27e71cb82a11_52 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第九条（节选）　从事特种设备活动的单位和个人，应当遵守特种设备有关法律法规、安全技术规范和标准，
标准规范核对
-/
def check_ecbb29321be5_9 : Rule := ⟨.technical, "从事特种设备活动的单位和个人，", "遵守", "特种设备有关法律法规、安全技术规范和标准", []⟩
theorem rule_ecbb29321be5_9 (e : Evidence) :
    review check_ecbb29321be5_9 e = .unmet ↔ gap check_ecbb29321be5_9 e :=
  gap_iff check_ecbb29321be5_9 e
example : tests check_ecbb29321be5_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第六条（节选）　受委托单位应当遵守生态环境法律、法规和相关技术规范的要求。
规定要求核对
-/
def check_64dad8361302_6 : Rule := ⟨.provisions, "受委托单位", "遵守", "生态环境法律、法规和相关技术规范的要求", []⟩
theorem rule_64dad8361302_6 (e : Evidence) :
    review check_64dad8361302_6 e = .unmet ↔ gap check_64dad8361302_6 e :=
  gap_iff check_64dad8361302_6 e
example : tests check_64dad8361302_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第三条（节选）　生态环境教育是全社会的共同责任，应当遵循政府主导、统筹规划、分类实施、全民行动的原则，
并列原则核对
-/
def check_0e0f04755d60_3 : Rule := ⟨.principles, "生态环境教育是全社会的共同责任，", "遵循", "政府主导", ["统筹规划", "分类实施", "全民行动"]⟩
theorem rule_0e0f04755d60_3 (e : Evidence) :
    review check_0e0f04755d60_3 e = .unmet ↔ gap check_0e0f04755d60_3 e :=
  gap_iff check_0e0f04755d60_3 e
example : tests check_0e0f04755d60_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第七条（节选）　电梯井道工程设计、电梯的选型和配置，应当符合法律法规、安全技术规范以及标准的规定，
规定要求核对
-/
def check_14da31b3fd67_7 : Rule := ⟨.provisions, "电梯井道工程设计、电梯的选型和配置，", "符合", "法律法规、安全技术规范以及标准的规定", []⟩
theorem rule_14da31b3fd67_7 (e : Evidence) :
    review check_14da31b3fd67_7 e = .unmet ↔ gap check_14da31b3fd67_7 e :=
  gap_iff check_14da31b3fd67_7 e
example : tests check_14da31b3fd67_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十三条（节选）　碘盐必须符合国家质量和卫生标准，
标准规范核对
-/
def check_c7a0b5ac66f3_13 : Rule := ⟨.technical, "碘盐", "符合", "国家质量和卫生标准", []⟩
theorem rule_c7a0b5ac66f3_13 (e : Evidence) :
    review check_c7a0b5ac66f3_13 e = .unmet ↔ gap check_c7a0b5ac66f3_13 e :=
  gap_iff check_c7a0b5ac66f3_13 e
example : tests check_c7a0b5ac66f3_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第四条（节选）　社会保险基金监督应当遵循客观、公正、合法、效率的原则，
并列原则核对
-/
def check_1f31acfacfe0_4 : Rule := ⟨.principles, "社会保险基金监督", "遵循", "客观", ["公正", "合法", "效率"]⟩
theorem rule_1f31acfacfe0_4 (e : Evidence) :
    review check_1f31acfacfe0_4 e = .unmet ↔ gap check_1f31acfacfe0_4 e :=
  gap_iff check_1f31acfacfe0_4 e
example : tests check_1f31acfacfe0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第八条（节选）　社会信用信息系统应当符合国家计算机信息系统安全等级保护要求，
规定要求核对
-/
def check_f33edbcd2fa9_8 : Rule := ⟨.provisions, "社会信用信息系统", "符合", "国家计算机信息系统安全等级保护要求", []⟩
theorem rule_f33edbcd2fa9_8 (e : Evidence) :
    review check_f33edbcd2fa9_8 e = .unmet ↔ gap check_f33edbcd2fa9_8 e :=
  gap_iff check_f33edbcd2fa9_8 e
example : tests check_f33edbcd2fa9_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第二十七条（节选）　供养服务机构的建设和服务应当符合国家有关标准和要求。
规定要求核对
-/
def check_8df9b92c80c1_27 : Rule := ⟨.provisions, "供养服务机构的建设和服务", "符合", "国家有关标准和要求", []⟩
theorem rule_8df9b92c80c1_27 (e : Evidence) :
    review check_8df9b92c80c1_27 e = .unmet ↔ gap check_8df9b92c80c1_27 e :=
  gap_iff check_8df9b92c80c1_27 e
example : tests check_8df9b92c80c1_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第十四条（节选）　租赁房屋及其附属设施应当符合法律、法规、规章关于房屋安全的规定条件和相关强制性标准，
标准规范核对
-/
def check_d6857baa7519_14 : Rule := ⟨.technical, "租赁房屋及其附属设施", "符合", "法律、法规、规章关于房屋安全的规定条件和相关强制性标准", []⟩
theorem rule_d6857baa7519_14 (e : Evidence) :
    review check_d6857baa7519_14 e = .unmet ↔ gap check_d6857baa7519_14 e :=
  gap_iff check_d6857baa7519_14 e
example : tests check_d6857baa7519_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第八条（节选）　开发利用内河、出海口门及沿海航道的滩涂，必须符合航道发展规划和航道技术等级的要求，
规定要求核对
-/
def check_07285a1726b2_8 : Rule := ⟨.provisions, "开发利用内河、出海口门及沿海航道的滩涂，", "符合", "航道发展规划和航道技术等级的要求", []⟩
theorem rule_07285a1726b2_8 (e : Evidence) :
    review check_07285a1726b2_8 e = .unmet ↔ gap check_07285a1726b2_8 e :=
  gap_iff check_07285a1726b2_8 e
example : tests check_07285a1726b2_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第二十七条（节选）　新建、改建、扩建建筑工程，其建设、设计、审图、施工、监理等单位应当遵守国家、行业和地方的建筑节能标准，
标准规范核对
-/
def check_50409fafc431_27 : Rule := ⟨.technical, "新建、改建、扩建建筑工程，其建设、设计、审图、施工、监理等单位", "遵守", "国家、行业和地方的建筑节能标准", []⟩
theorem rule_50409fafc431_27 (e : Evidence) :
    review check_50409fafc431_27 e = .unmet ↔ gap check_50409fafc431_27 e :=
  gap_iff check_50409fafc431_27 e
example : tests check_50409fafc431_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十五条（节选）　荔枝贮藏、运输、加工应当符合国家和本省标准和规范，
规定要求核对
-/
def check_d7155a6f3d66_25 : Rule := ⟨.provisions, "荔枝贮藏、运输、加工", "符合", "国家和本省标准和规范", []⟩
theorem rule_d7155a6f3d66_25 (e : Evidence) :
    review check_d7155a6f3d66_25 e = .unmet ↔ gap check_d7155a6f3d66_25 e :=
  gap_iff check_d7155a6f3d66_25 e
example : tests check_d7155a6f3d66_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第三条（节选）　行政执法监督应当遵循合法、公正、公开的原则，
并列原则核对
-/
def check_c63a87e21e80_3 : Rule := ⟨.principles, "行政执法监督", "遵循", "合法", ["公正", "公开"]⟩
theorem rule_c63a87e21e80_3 (e : Evidence) :
    review check_c63a87e21e80_3 e = .unmet ↔ gap check_c63a87e21e80_3 e :=
  gap_iff check_c63a87e21e80_3 e
example : tests check_c63a87e21e80_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第五条（节选）　建立行政执法责任制应当遵循职权法定、权责明确、公开公正、奖惩分明的原则。
并列原则核对
-/
def check_42a641fe546f_5 : Rule := ⟨.principles, "建立行政执法责任制", "遵循", "职权法定", ["权责明确", "公开公正", "奖惩分明"]⟩
theorem rule_42a641fe546f_5 (e : Evidence) :
    review check_42a641fe546f_5 e = .unmet ↔ gap check_42a641fe546f_5 e :=
  gap_iff check_42a641fe546f_5 e
example : tests check_42a641fe546f_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三条（节选）　行政许可的监督管理活动应当遵循合法、公开、公平、公正和权责相当的原则。
并列原则核对
-/
def check_dcb392ab084b_3 : Rule := ⟨.principles, "行政许可的监督管理活动", "遵循", "合法", ["公开", "公平", "公正和权责相当"]⟩
theorem rule_dcb392ab084b_3 (e : Evidence) :
    review check_dcb392ab084b_3 e = .unmet ↔ gap check_dcb392ab084b_3 e :=
  gap_iff check_dcb392ab084b_3 e
example : tests check_dcb392ab084b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十二条（节选）　铁路客运车站的规划和建设应当符合城市总体规划，
规划方案核对
-/
def check_e0da50bc38ba_32 : Rule := ⟨.planning, "铁路客运车站的规划和建设", "符合", "城市总体规划", []⟩
theorem rule_e0da50bc38ba_32 (e : Evidence) :
    review check_e0da50bc38ba_32 e = .unmet ↔ gap check_e0da50bc38ba_32 e :=
  gap_iff check_e0da50bc38ba_32 e
example : tests check_e0da50bc38ba_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十三条（节选）　旅客及其他进站人员应当遵守有关安全管理规定，
规定要求核对
-/
def check_e0da50bc38ba_33 : Rule := ⟨.provisions, "旅客及其他进站人员", "遵守", "有关安全管理规定", []⟩
theorem rule_e0da50bc38ba_33 (e : Evidence) :
    review check_e0da50bc38ba_33 e = .unmet ↔ gap check_e0da50bc38ba_33 e :=
  gap_iff check_e0da50bc38ba_33 e
example : tests check_e0da50bc38ba_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第四条（节选）　县级以上人民政府的防震减灾规划应当符合本级国民经济和社会发展规划的要求，
规划方案核对
-/
def check_eb38f7e91d65_4 : Rule := ⟨.planning, "县级以上人民政府的防震减灾规划", "符合", "本级国民经济和社会发展规划的要求", []⟩
theorem rule_eb38f7e91d65_4 (e : Evidence) :
    review check_eb38f7e91d65_4 e = .unmet ↔ gap check_eb38f7e91d65_4 e :=
  gap_iff check_eb38f7e91d65_4 e
example : tests check_eb38f7e91d65_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第十六条（节选）　评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_f545c813c3d9_16 : Rule := ⟨.principles, "评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_f545c813c3d9_16 (e : Evidence) :
    review check_f545c813c3d9_16 e = .unmet ↔ gap check_f545c813c3d9_16 e :=
  gap_iff check_f545c813c3d9_16 e
example : tests check_f545c813c3d9_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第四条（节选）　革命遗址保护应当遵循统筹协调、分类管理、有效保护、合理利用的原则，
并列原则核对
-/
def check_7bb08f1a1c01_4 : Rule := ⟨.principles, "革命遗址保护", "遵循", "统筹协调", ["分类管理", "有效保护", "合理利用"]⟩
theorem rule_7bb08f1a1c01_4 (e : Evidence) :
    review check_7bb08f1a1c01_4 e = .unmet ↔ gap check_7bb08f1a1c01_4 e :=
  gap_iff check_7bb08f1a1c01_4 e
example : tests check_7bb08f1a1c01_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第三条（节选）　食品小作坊和食品摊贩对其生产经营的食品安全负责，生产的食品应当符合相关食品安全标准，
标准规范核对
-/
def check_3a2b557dc59b_3 : Rule := ⟨.technical, "食品小作坊和食品摊贩对其生产经营的食品安全负责，生产的食品", "符合", "相关食品安全标准", []⟩
theorem rule_3a2b557dc59b_3 (e : Evidence) :
    review check_3a2b557dc59b_3 e = .unmet ↔ gap check_3a2b557dc59b_3 e :=
  gap_iff check_3a2b557dc59b_3 e
example : tests check_3a2b557dc59b_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
