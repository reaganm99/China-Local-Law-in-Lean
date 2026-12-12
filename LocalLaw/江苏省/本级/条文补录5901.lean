import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二条（节选）　昆山深化两岸产业合作试验区（以下简称试验区）坚持改革创新、开放合作、先行先试、互利共赢的原则，
多项原则分项复核
-/
def check_7fc69fc23cde_2 : Rule :=
  ⟨"昆山深化两岸产业合作试验区（以下简称试验区）", "坚持", "改革创新", "开放合作", ["先行先试", "互利共赢"]⟩
theorem rule_7fc69fc23cde_2 (e : Evidence) :
    review check_7fc69fc23cde_2 e = .met ↔ confirmed check_7fc69fc23cde_2 e :=
  met_iff check_7fc69fc23cde_2 e
example : tests check_7fc69fc23cde_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第十一条（节选）　县（市、区）人民政府和乡镇人民政府应当优化本行政区域内乡村发展布局，引导发展优势特色产业，坚持尊重农民意愿、方便群众生产生活、完善乡村功能、保持乡村特色的原则，
多项原则分项复核
-/
def check_5137605e8517_11 : Rule :=
  ⟨"县（市、区）人民政府和乡镇人民政府应当优化本行政区域内乡村发展布局，引导发展优势特色产业，", "坚持", "尊重农民意愿", "方便群众生产生活", ["完善乡村功能", "保持乡村特色"]⟩
theorem rule_5137605e8517_11 (e : Evidence) :
    review check_5137605e8517_11 e = .met ↔ confirmed check_5137605e8517_11 e :=
  met_iff check_5137605e8517_11 e
example : tests check_5137605e8517_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第四条（节选）　风景区管理坚持科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_e5b45b057b67_4 : Rule :=
  ⟨"风景区管理", "坚持", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_e5b45b057b67_4 (e : Evidence) :
    review check_e5b45b057b67_4 e = .met ↔ confirmed check_e5b45b057b67_4 e :=
  met_iff check_e5b45b057b67_4 e
example : tests check_e5b45b057b67_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第三条（节选）　交通建设工程质量和安全生产监督管理坚持质量为本、安全第一、预防为主、分级负责的原则。
多项原则分项复核
-/
def check_9b3bd28c1598_3 : Rule :=
  ⟨"交通建设工程质量和安全生产监督管理", "坚持", "质量为本", "安全第一", ["预防为主", "分级负责"]⟩
theorem rule_9b3bd28c1598_3 (e : Evidence) :
    review check_9b3bd28c1598_3 e = .met ↔ confirmed check_9b3bd28c1598_3 e :=
  met_iff check_9b3bd28c1598_3 e
example : tests check_9b3bd28c1598_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第四条（节选）　人力资源市场建设应当落实就业优先、人才强国等国家战略，坚持政府引导、市场运作、开放有序、守法诚信的原则，
多项原则分项复核
-/
def check_4ca68e2d3199_4 : Rule :=
  ⟨"人力资源市场建设应当落实就业优先、人才强国等国家战略，", "坚持", "政府引导", "市场运作", ["开放有序", "守法诚信"]⟩
theorem rule_4ca68e2d3199_4 (e : Evidence) :
    review check_4ca68e2d3199_4 e = .met ↔ confirmed check_4ca68e2d3199_4 e :=
  met_iff check_4ca68e2d3199_4 e
example : tests check_4ca68e2d3199_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第三条（节选）　本省鼓励外商投资，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_1c670f310d5c_3 : Rule :=
  ⟨"本省鼓励外商投资，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_1c670f310d5c_3 (e : Evidence) :
    review check_1c670f310d5c_3 e = .met ↔ confirmed check_1c670f310d5c_3 e :=
  met_iff check_1c670f310d5c_3 e
example : tests check_1c670f310d5c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第三条（节选）　政务服务便利化坚持合法、公开、便民、高效的原则。
多项原则分项复核
-/
def check_7f9882335c0b_3 : Rule :=
  ⟨"政务服务便利化", "坚持", "合法", "公开", ["便民", "高效"]⟩
theorem rule_7f9882335c0b_3 (e : Evidence) :
    review check_7f9882335c0b_3 e = .met ↔ confirmed check_7f9882335c0b_3 e :=
  met_iff check_7f9882335c0b_3 e
example : tests check_7f9882335c0b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第四条（节选）　保护和促进港澳投资应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_9387840c209b_4 : Rule :=
  ⟨"保护和促进港澳投资应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_9387840c209b_4 (e : Evidence) :
    review check_9387840c209b_4 e = .met ↔ confirmed check_9387840c209b_4 e :=
  met_iff check_9387840c209b_4 e
example : tests check_9387840c209b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第四条（节选）　公共文化服务应当坚持统筹协调、方便群众的要求，遵循公益性、基本性、均等性、便利性、可持续性原则。
多项原则分项复核
-/
def check_17f09cc88a5e_4 : Rule :=
  ⟨"公共文化服务应当坚持统筹协调、方便群众的要求，", "遵循", "公益性", "基本性", ["均等性", "便利性", "可持续性"]⟩
theorem rule_17f09cc88a5e_4 (e : Evidence) :
    review check_17f09cc88a5e_4 e = .met ↔ confirmed check_17f09cc88a5e_4 e :=
  met_iff check_17f09cc88a5e_4 e
example : tests check_17f09cc88a5e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第三条（节选）　公共法律服务应当坚持党委领导、政府主导、部门协同、社会参与，以覆盖城乡、便捷高效、均等普惠、智能精准为目标，遵循公共性、均等性、便利性、可持续性原则。
多项原则分项复核
-/
def check_0c30386814eb_3 : Rule :=
  ⟨"公共法律服务应当坚持党委领导、政府主导、部门协同、社会参与，以覆盖城乡、便捷高效、均等普惠、智能精准为目标，", "遵循", "公共性", "均等性", ["便利性", "可持续性"]⟩
theorem rule_0c30386814eb_3 (e : Evidence) :
    review check_0c30386814eb_3 e = .met ↔ confirmed check_0c30386814eb_3 e :=
  met_iff check_0c30386814eb_3 e
example : tests check_0c30386814eb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第四条（节选）　公证机构办理公证，应当遵守法律，坚持客观、公正的原则。
并列原则分项复核
-/
def check_0b7b3c3720a4_4 : Rule :=
  ⟨"公证机构办理公证，应当遵守法律，", "坚持", "客观", "公正", []⟩
theorem rule_0b7b3c3720a4_4 (e : Evidence) :
    review check_0b7b3c3720a4_4 e = .met ↔ confirmed check_0b7b3c3720a4_4 e :=
  met_iff check_0b7b3c3720a4_4 e
example : tests check_0b7b3c3720a4_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第三条（节选）　农业机械安全监督管理应当遵循以人为本、预防为主、综合治理、保障安全、促进发展的原则。
多项原则分项复核
-/
def check_911b9463b56c_3 : Rule :=
  ⟨"农业机械安全监督管理应当", "遵循", "以人为本", "预防为主", ["综合治理", "保障安全", "促进发展"]⟩
theorem rule_911b9463b56c_3 (e : Evidence) :
    review check_911b9463b56c_3 e = .met ↔ confirmed check_911b9463b56c_3 e :=
  met_iff check_911b9463b56c_3 e
example : tests check_911b9463b56c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第七十六条（节选）　开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，坚持平等协商、优势互补、合作共赢、务实高效的原则，
多项原则分项复核
-/
def check_b6c8d2f959a6_76 : Rule :=
  ⟨"开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，", "坚持", "平等协商", "优势互补", ["合作共赢", "务实高效"]⟩
theorem rule_b6c8d2f959a6_76 (e : Evidence) :
    review check_b6c8d2f959a6_76 e = .met ↔ confirmed check_b6c8d2f959a6_76 e :=
  met_iff check_b6c8d2f959a6_76 e
example : tests check_b6c8d2f959a6_76 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二十八条（节选）　高新技术产业开发区（园）是高新技术产业发展的基地，应当坚持高新技术产业发展方向，地方各级人民政府应当按照高起点、新机制、管理规范化的原则，
多项原则分项复核
-/
def check_84326c0042c0_28 : Rule :=
  ⟨"高新技术产业开发区（园）是高新技术产业发展的基地，应当坚持高新技术产业发展方向，地方各级人民政府应当", "按照", "高起点", "新机制", ["管理规范化"]⟩
theorem rule_84326c0042c0_28 (e : Evidence) :
    review check_84326c0042c0_28 e = .met ↔ confirmed check_84326c0042c0_28 e :=
  met_iff check_84326c0042c0_28 e
example : tests check_84326c0042c0_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第三条（节选）　地下水管理遵循统筹规划、节水优先、高效利用、系统治理的原则。
多项原则分项复核
-/
def check_3aa230e66e8c_3 : Rule :=
  ⟨"地下水管理", "遵循", "统筹规划", "节水优先", ["高效利用", "系统治理"]⟩
theorem rule_3aa230e66e8c_3 (e : Evidence) :
    review check_3aa230e66e8c_3 e = .met ↔ confirmed check_3aa230e66e8c_3 e :=
  met_iff check_3aa230e66e8c_3 e
example : tests check_3aa230e66e8c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第四条（节选）　地质环境保护坚持保护优先、合理利用、谁开发谁保护、谁破坏谁治理、谁投资谁受益的原则。
多项原则分项复核
-/
def check_e47db444bd04_4 : Rule :=
  ⟨"地质环境保护", "坚持", "保护优先", "合理利用", ["谁开发谁保护", "谁破坏谁治理", "谁投资谁受益"]⟩
theorem rule_e47db444bd04_4 (e : Evidence) :
    review check_e47db444bd04_4 e = .met ↔ confirmed check_e47db444bd04_4 e :=
  met_iff check_e47db444bd04_4 e
example : tests check_e47db444bd04_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第四条（节选）　大气污染防治坚持保护优先、防治结合、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_30fd59594ff7_4 : Rule :=
  ⟨"大气污染防治", "坚持", "保护优先", "防治结合", ["综合治理", "损害担责"]⟩
theorem rule_30fd59594ff7_4 (e : Evidence) :
    review check_30fd59594ff7_4 e = .met ↔ confirmed check_30fd59594ff7_4 e :=
  met_iff check_30fd59594ff7_4 e
example : tests check_30fd59594ff7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第三条（节选）　太湖风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_7cb34833cf75_3 : Rule :=
  ⟨"太湖风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_7cb34833cf75_3 (e : Evidence) :
    review check_7cb34833cf75_3 e = .met ↔ confirmed check_7cb34833cf75_3 e :=
  met_iff check_7cb34833cf75_3 e
example : tests check_7cb34833cf75_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第八条（节选）　太湖风景名胜区总体规划的编制，应当体现人与自然和谐、区域协调发展和经济社会全面进步的要求，坚持保护优先、开发服从保护的原则，
并列原则分项复核
-/
def check_7cb34833cf75_8 : Rule :=
  ⟨"太湖风景名胜区总体规划的编制，应当体现人与自然和谐、区域协调发展和经济社会全面进步的要求，", "坚持", "保护优先", "开发服从保护", []⟩
theorem rule_7cb34833cf75_8 (e : Evidence) :
    review check_7cb34833cf75_8 e = .met ↔ confirmed check_7cb34833cf75_8 e :=
  met_iff check_7cb34833cf75_8 e
example : tests check_7cb34833cf75_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_35d9f85b351c_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_35d9f85b351c_4 (e : Evidence) :
    review check_35d9f85b351c_4 e = .met ↔ confirmed check_35d9f85b351c_4 e :=
  met_iff check_35d9f85b351c_4 e
example : tests check_35d9f85b351c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三条（节选）　林业建设应当尊重自然、顺应自然，坚持生态优先、保护优先、保育结合、可持续发展的原则，
多项原则分项复核
-/
def check_00d744c7fbe9_3 : Rule :=
  ⟨"林业建设应当尊重自然、顺应自然，", "坚持", "生态优先", "保护优先", ["保育结合", "可持续发展"]⟩
theorem rule_00d744c7fbe9_3 (e : Evidence) :
    review check_00d744c7fbe9_3 e = .met ↔ confirmed check_00d744c7fbe9_3 e :=
  met_iff check_00d744c7fbe9_3 e
example : tests check_00d744c7fbe9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第三条（节选）　开发区应当坚持创新、协调、绿色、开放、共享的发展理念，遵循改革创新、规划引领、集聚集约、特色发展的原则，
多项原则分项复核
-/
def check_4b9c0512a750_3 : Rule :=
  ⟨"开发区应当坚持创新、协调、绿色、开放、共享的发展理念，", "遵循", "改革创新", "规划引领", ["集聚集约", "特色发展"]⟩
theorem rule_4b9c0512a750_3 (e : Evidence) :
    review check_4b9c0512a750_3 e = .met ↔ confirmed check_4b9c0512a750_3 e :=
  met_iff check_4b9c0512a750_3 e
example : tests check_4b9c0512a750_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第四条（节选）　长三角一卡通服务管理遵循协商协作、互认互通、便民利民、安全高效的基本原则。
多项原则分项复核
-/
def check_a0f37e75dc86_4 : Rule :=
  ⟨"长三角一卡通服务管理", "遵循", "协商协作", "互认互通", ["便民利民", "安全高效的基本"]⟩
theorem rule_a0f37e75dc86_4 (e : Evidence) :
    review check_a0f37e75dc86_4 e = .met ↔ confirmed check_a0f37e75dc86_4 e :=
  met_iff check_a0f37e75dc86_4 e
example : tests check_a0f37e75dc86_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三条（节选）　机动车和非道路移动机械排气污染防治坚持源头防范、标本兼治、突出重点、综合治理、区域协同、整体推进的原则。
多项原则分项复核
-/
def check_8efdf5b0b9d4_3 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治", "坚持", "源头防范", "标本兼治", ["突出重点", "综合治理", "区域协同", "整体推进"]⟩
theorem rule_8efdf5b0b9d4_3 (e : Evidence) :
    review check_8efdf5b0b9d4_3 e = .met ↔ confirmed check_8efdf5b0b9d4_3 e :=
  met_iff check_8efdf5b0b9d4_3 e
example : tests check_8efdf5b0b9d4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第二条（节选）　村民委员会选举工作应当体现民主、平等的要求，坚持公开、公平、公正的原则。
多项原则分项复核
-/
def check_64d5cea611c1_2 : Rule :=
  ⟨"村民委员会选举工作应当体现民主、平等的要求，", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_64d5cea611c1_2 (e : Evidence) :
    review check_64d5cea611c1_2 e = .met ↔ confirmed check_64d5cea611c1_2 e :=
  met_iff check_64d5cea611c1_2 e
example : tests check_64d5cea611c1_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第三条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_65364a9ef3d4_3 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_65364a9ef3d4_3 (e : Evidence) :
    review check_65364a9ef3d4_3 e = .met ↔ confirmed check_65364a9ef3d4_3 e :=
  met_iff check_65364a9ef3d4_3 e
example : tests check_65364a9ef3d4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三条（节选）　民用航空发展遵循以人为本、安全规范、统筹协调、适度超前的原则，
多项原则分项复核
-/
def check_7995fee0d640_3 : Rule :=
  ⟨"民用航空发展", "遵循", "以人为本", "安全规范", ["统筹协调", "适度超前"]⟩
theorem rule_7995fee0d640_3 (e : Evidence) :
    review check_7995fee0d640_3 e = .met ↔ confirmed check_7995fee0d640_3 e :=
  met_iff check_7995fee0d640_3 e
example : tests check_7995fee0d640_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_4db926376db4_3 : Rule :=
  ⟨"促进民营经济发展工作坚持中国共产党的领导，", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_4db926376db4_3 (e : Evidence) :
    review check_4db926376db4_3 e = .met ↔ confirmed check_4db926376db4_3 e :=
  met_iff check_4db926376db4_3 e
example : tests check_4db926376db4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第四条（节选）　水上搜寻救助实行统一领导、综合协调、分级负责、属地管理为主的体制，坚持预防与搜寻救助相结合、专业搜寻救助与社会搜寻救助相结合，遵循统一指挥、就近快速的原则。
并列原则分项复核
-/
def check_87c1b1e47fd8_4 : Rule :=
  ⟨"水上搜寻救助实行统一领导、综合协调、分级负责、属地管理为主的体制，坚持预防与搜寻救助相结合、专业搜寻救助与社会搜寻救助相结合，", "遵循", "统一指挥", "就近快速", []⟩
theorem rule_87c1b1e47fd8_4 (e : Evidence) :
    review check_87c1b1e47fd8_4 e = .met ↔ confirmed check_87c1b1e47fd8_4 e :=
  met_iff check_87c1b1e47fd8_4 e
example : tests check_87c1b1e47fd8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第三条（节选）　水土保持工作坚持预防为主、保护优先、因地制宜、综合治理的原则。
多项原则分项复核
-/
def check_b711265250c9_3 : Rule :=
  ⟨"水土保持工作", "坚持", "预防为主", "保护优先", ["因地制宜", "综合治理"]⟩
theorem rule_b711265250c9_3 (e : Evidence) :
    review check_b711265250c9_3 e = .met ↔ confirmed check_b711265250c9_3 e :=
  met_iff check_b711265250c9_3 e
example : tests check_b711265250c9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_68c7c935e7ba_3 : Rule :=
  ⟨"水污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_68c7c935e7ba_3 (e : Evidence) :
    review check_68c7c935e7ba_3 e = .met ↔ confirmed check_68c7c935e7ba_3 e :=
  met_iff check_68c7c935e7ba_3 e
example : tests check_68c7c935e7ba_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三条（节选）　河道管理实行全面规划、统筹兼顾、保护优先、综合治理、合理利用的原则，
多项原则分项复核
-/
def check_8acff79b0580_3 : Rule :=
  ⟨"河道管理", "实行", "全面规划", "统筹兼顾", ["保护优先", "综合治理", "合理利用"]⟩
theorem rule_8acff79b0580_3 (e : Evidence) :
    review check_8acff79b0580_3 e = .met ↔ confirmed check_8acff79b0580_3 e :=
  met_iff check_8acff79b0580_3 e
example : tests check_8acff79b0580_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第三条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_32614bfcebe5_3 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_32614bfcebe5_3 (e : Evidence) :
    review check_32614bfcebe5_3 e = .met ↔ confirmed check_32614bfcebe5_3 e :=
  met_iff check_32614bfcebe5_3 e
example : tests check_32614bfcebe5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三条（节选）　洪泽湖保护应当坚持生态优先、绿色发展，遵循科学规划、系统治理、统筹兼顾、协同共治的原则。
多项原则分项复核
-/
def check_5e510dac9013_3 : Rule :=
  ⟨"洪泽湖保护应当坚持生态优先、绿色发展，", "遵循", "科学规划", "系统治理", ["统筹兼顾", "协同共治"]⟩
theorem rule_5e510dac9013_3 (e : Evidence) :
    review check_5e510dac9013_3 e = .met ↔ confirmed check_5e510dac9013_3 e :=
  met_iff check_5e510dac9013_3 e
example : tests check_5e510dac9013_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十八条（节选）　使用测绘成果，实行统一标准、共建共享、保障安全的原则。
多项原则分项复核
-/
def check_c6c452e0011e_18 : Rule :=
  ⟨"使用测绘成果，", "实行", "统一标准", "共建共享", ["保障安全"]⟩
theorem rule_c6c452e0011e_18 (e : Evidence) :
    review check_c6c452e0011e_18 e = .met ↔ confirmed check_c6c452e0011e_18 e :=
  met_iff check_c6c452e0011e_18 e
example : tests check_c6c452e0011e_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第四条（节选）　发展海洋经济，坚持统筹协调、创新驱动、生态优先、开放合作的原则，
多项原则分项复核
-/
def check_0a7fe08d0cdf_4 : Rule :=
  ⟨"发展海洋经济，", "坚持", "统筹协调", "创新驱动", ["生态优先", "开放合作"]⟩
theorem rule_0a7fe08d0cdf_4 (e : Evidence) :
    review check_0a7fe08d0cdf_4 e = .met ↔ confirmed check_0a7fe08d0cdf_4 e :=
  met_iff check_0a7fe08d0cdf_4 e
example : tests check_0a7fe08d0cdf_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第四十五条（节选）　鼓励金融机构遵循风险可控、商业可持续原则，
并列原则分项复核
-/
def check_0a7fe08d0cdf_45 : Rule :=
  ⟨"鼓励金融机构", "遵循", "风险可控", "商业可持续", []⟩
theorem rule_0a7fe08d0cdf_45 (e : Evidence) :
    review check_0a7fe08d0cdf_45 e = .met ↔ confirmed check_0a7fe08d0cdf_45 e :=
  met_iff check_0a7fe08d0cdf_45 e
example : tests check_0a7fe08d0cdf_45 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第三条（节选）　生活饮用水卫生监督管理工作坚持预防为主、分类管理的原则，
并列原则分项复核
-/
def check_9ee561c83228_3 : Rule :=
  ⟨"生活饮用水卫生监督管理工作", "坚持", "预防为主", "分类管理", []⟩
theorem rule_9ee561c83228_3 (e : Evidence) :
    review check_9ee561c83228_3 e = .met ↔ confirmed check_9ee561c83228_3 e :=
  met_iff check_9ee561c83228_3 e
example : tests check_9ee561c83228_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第十四条（节选）　电力建设应当贯彻保护耕地、节约利用土地的原则，
并列原则分项复核
-/
def check_f19cabe5c762_14 : Rule :=
  ⟨"电力建设应当", "贯彻", "保护耕地", "节约利用土地", []⟩
theorem rule_f19cabe5c762_14 (e : Evidence) :
    review check_f19cabe5c762_14 e = .met ↔ confirmed check_f19cabe5c762_14 e :=
  met_iff check_f19cabe5c762_14 e
example : tests check_f19cabe5c762_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十四条（节选）　实施守信激励应当遵循合法、公开、公平原则。
多项原则分项复核
-/
def check_1e7b9c7ee0a1_44 : Rule :=
  ⟨"实施守信激励应当", "遵循", "合法", "公开", ["公平"]⟩
theorem rule_1e7b9c7ee0a1_44 (e : Evidence) :
    review check_1e7b9c7ee0a1_44 e = .met ↔ confirmed check_1e7b9c7ee0a1_44 e :=
  met_iff check_1e7b9c7ee0a1_44 e
example : tests check_1e7b9c7ee0a1_44 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第四条（节选）　红色资源保护利用坚持中国共产党的领导，坚持尊重史实、科学规划、严格保护、有效利用、永续传承的原则，
多项原则分项复核
-/
def check_0b778cd6cc46_4 : Rule :=
  ⟨"红色资源保护利用坚持中国共产党的领导，", "坚持", "尊重史实", "科学规划", ["严格保护", "有效利用", "永续传承"]⟩
theorem rule_0b778cd6cc46_4 (e : Evidence) :
    review check_0b778cd6cc46_4 e = .met ↔ confirmed check_0b778cd6cc46_4 e :=
  met_iff check_0b778cd6cc46_4 e
example : tests check_0b778cd6cc46_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第三条（节选）　耕地质量建设与保护坚持科学规划、合理利用、用养结合、综合治理的原则。
多项原则分项复核
-/
def check_997d26a5c758_3 : Rule :=
  ⟨"耕地质量建设与保护", "坚持", "科学规划", "合理利用", ["用养结合", "综合治理"]⟩
theorem rule_997d26a5c758_3 (e : Evidence) :
    review check_997d26a5c758_3 e = .met ↔ confirmed check_997d26a5c758_3 e :=
  met_iff check_997d26a5c758_3 e
example : tests check_997d26a5c758_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第三条（节选）　节约用水工作坚持统一规划、合理配置、总量控制、集约利用、提高效率的原则，
多项原则分项复核
-/
def check_9398348b5efe_3 : Rule :=
  ⟨"节约用水工作", "坚持", "统一规划", "合理配置", ["总量控制", "集约利用", "提高效率"]⟩
theorem rule_9398348b5efe_3 (e : Evidence) :
    review check_9398348b5efe_3 e = .met ↔ confirmed check_9398348b5efe_3 e :=
  met_iff check_9398348b5efe_3 e
example : tests check_9398348b5efe_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第三条（节选）　财会监督工作应当坚持中国共产党的领导，遵循依法、规范、客观、公正的原则，
多项原则分项复核
-/
def check_4f7a9ca15ba2_3 : Rule :=
  ⟨"财会监督工作应当坚持中国共产党的领导，", "遵循", "依法", "规范", ["客观", "公正"]⟩
theorem rule_4f7a9ca15ba2_3 (e : Evidence) :
    review check_4f7a9ca15ba2_3 e = .met ↔ confirmed check_4f7a9ca15ba2_3 e :=
  met_iff check_4f7a9ca15ba2_3 e
example : tests check_4f7a9ca15ba2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三条（节选）　本省将促进软件产业发展作为长期发展战略，坚持创新驱动、应用牵引、安全有序、融合发展、因地制宜、协同联动的原则，
多项原则分项复核
-/
def check_07f71b14e6f5_3 : Rule :=
  ⟨"本省将促进软件产业发展作为长期发展战略，", "坚持", "创新驱动", "应用牵引", ["安全有序", "融合发展", "因地制宜", "协同联动"]⟩
theorem rule_07f71b14e6f5_3 (e : Evidence) :
    review check_07f71b14e6f5_3 e = .met ↔ confirmed check_07f71b14e6f5_3 e :=
  met_iff check_07f71b14e6f5_3 e
example : tests check_07f71b14e6f5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第二十三条（节选）　省人民政府、沿线地区县级以上地方人民政府应当按照公平、合理、合法原则，
多项原则分项复核
-/
def check_0da37261e464_23 : Rule :=
  ⟨"省人民政府、沿线地区县级以上地方人民政府应当", "按照", "公平", "合理", ["合法"]⟩
theorem rule_0da37261e464_23 (e : Evidence) :
    review check_0da37261e464_23 e = .met ↔ confirmed check_0da37261e464_23 e :=
  met_iff check_0da37261e464_23 e
example : tests check_0da37261e464_23 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第二十四条（节选）　沿线地区按照谁超标谁补偿、谁达标谁受益的原则，
并列原则分项复核
-/
def check_0da37261e464_24 : Rule :=
  ⟨"沿线地区", "按照", "谁超标谁补偿", "谁达标谁受益", []⟩
theorem rule_0da37261e464_24 (e : Evidence) :
    review check_0da37261e464_24 e = .met ↔ confirmed check_0da37261e464_24 e :=
  met_iff check_0da37261e464_24 e
example : tests check_0da37261e464_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第三条（节选）　道路交通安全工作应当坚持人民至上、生命至上，遵循源头预防、协同共治、方便群众、依法管理的原则，
多项原则分项复核
-/
def check_ea992f929534_3 : Rule :=
  ⟨"道路交通安全工作应当坚持人民至上、生命至上，", "遵循", "源头预防", "协同共治", ["方便群众", "依法管理"]⟩
theorem rule_ea992f929534_3 (e : Evidence) :
    review check_ea992f929534_3 e = .met ↔ confirmed check_ea992f929534_3 e :=
  met_iff check_ea992f929534_3 e
example : tests check_ea992f929534_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十二条（节选）　防汛物资实行分级负担、分级储备、分级使用、分级管理、统筹调度的原则。
多项原则分项复核
-/
def check_3744af96fb70_32 : Rule :=
  ⟨"防汛物资", "实行", "分级负担", "分级储备", ["分级使用", "分级管理", "统筹调度"]⟩
theorem rule_3744af96fb70_32 (e : Evidence) :
    review check_3744af96fb70_32 e = .met ↔ confirmed check_3744af96fb70_32 e :=
  met_iff check_3744af96fb70_32 e
example : tests check_3744af96fb70_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三十八条（节选）　设区的市、县（市）人民政府应当遵循统筹规划、平灾结合、综合利用、分期实施的原则，
多项原则分项复核
-/
def check_63d1cbdae674_38 : Rule :=
  ⟨"设区的市、县（市）人民政府应当", "遵循", "统筹规划", "平灾结合", ["综合利用", "分期实施"]⟩
theorem rule_63d1cbdae674_38 (e : Evidence) :
    review check_63d1cbdae674_38 e = .met ↔ confirmed check_63d1cbdae674_38 e :=
  met_iff check_63d1cbdae674_38 e
example : tests check_63d1cbdae674_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第三条（节选）　高速公路灭火与应急救援工作应当坚持人民至上、生命至上，把保护人民生命安全摆在首位，遵循统一领导、协调联动、快速反应、科学处置的原则。
多项原则分项复核
-/
def check_aef4f1b806b2_3 : Rule :=
  ⟨"高速公路灭火与应急救援工作应当坚持人民至上、生命至上，把保护人民生命安全摆在首位，", "遵循", "统一领导", "协调联动", ["快速反应", "科学处置"]⟩
theorem rule_aef4f1b806b2_3 (e : Evidence) :
    review check_aef4f1b806b2_3 e = .met ↔ confirmed check_aef4f1b806b2_3 e :=
  met_iff check_aef4f1b806b2_3 e
example : tests check_aef4f1b806b2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
