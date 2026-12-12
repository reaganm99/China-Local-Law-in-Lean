import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第四条（节选）　大连区域性金融中心建设应当遵循科学统筹规划，
规划方案核对
-/
def check_69e62f032dd4_4 : Rule := ⟨.planning, "大连区域性金融中心建设", "遵循", "科学统筹规划", []⟩
theorem rule_69e62f032dd4_4 (e : Evidence) :
    review check_69e62f032dd4_4 e = .unmet ↔ gap check_69e62f032dd4_4 e :=
  gap_iff check_69e62f032dd4_4 e
example : tests check_69e62f032dd4_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第七条（节选）　新建、改建、扩建供热工程，应当符合供热专项规划。
规划方案核对
-/
def check_374104cb7bb5_7 : Rule := ⟨.planning, "新建、改建、扩建供热工程，", "符合", "供热专项规划", []⟩
theorem rule_374104cb7bb5_7 (e : Evidence) :
    review check_374104cb7bb5_7 e = .unmet ↔ gap check_374104cb7bb5_7 e :=
  gap_iff check_374104cb7bb5_7 e
example : tests check_374104cb7bb5_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第九条（节选）　使用的设备、材料、计量器具（热量表）等，应当符合设计要求和国家规定的产品质量标准。
标准规范核对
-/
def check_374104cb7bb5_9 : Rule := ⟨.technical, "使用的设备、材料、计量器具（热量表）等，", "符合", "设计要求和国家规定的产品质量标准", []⟩
theorem rule_374104cb7bb5_9 (e : Evidence) :
    review check_374104cb7bb5_9 e = .unmet ↔ gap check_374104cb7bb5_9 e :=
  gap_iff check_374104cb7bb5_9 e
example : tests check_374104cb7bb5_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第四条（节选）　医疗卫生设施的规划和建设应当遵循统筹安排、协调发展、合理布局、配套建设、方便群众的原则。
并列原则核对
-/
def check_4aac768808f1_4 : Rule := ⟨.principles, "医疗卫生设施的规划和建设", "遵循", "统筹安排", ["协调发展", "合理布局", "配套建设", "方便群众"]⟩
theorem rule_4aac768808f1_4 (e : Evidence) :
    review check_4aac768808f1_4 e = .unmet ↔ gap check_4aac768808f1_4 e :=
  gap_iff check_4aac768808f1_4 e
example : tests check_4aac768808f1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第二十一条（节选）　医疗卫生设施的建设应当符合国家规定的设计规范和建设标准。
标准规范核对
-/
def check_4aac768808f1_21 : Rule := ⟨.technical, "医疗卫生设施的建设", "符合", "国家规定的设计规范和建设标准", []⟩
theorem rule_4aac768808f1_21 (e : Evidence) :
    review check_4aac768808f1_21 e = .unmet ↔ gap check_4aac768808f1_21 e :=
  gap_iff check_4aac768808f1_21 e
example : tests check_4aac768808f1_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第八条（节选）　新闻媒体应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_f52d7f10f5c5_8 : Rule := ⟨.provisions, "新闻媒体", "遵守", "有关法律、法规的规定", []⟩
theorem rule_f52d7f10f5c5_8 (e : Evidence) :
    review check_f52d7f10f5c5_8 e = .unmet ↔ gap check_f52d7f10f5c5_8 e :=
  gap_iff check_f52d7f10f5c5_8 e
example : tests check_f52d7f10f5c5_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第六条（节选）　市场监督管理应当遵循依法、公开、公正、公平的原则。
并列原则核对
-/
def check_ba7d9dd75abb_6 : Rule := ⟨.principles, "市场监督管理", "遵循", "依法", ["公开", "公正", "公平"]⟩
theorem rule_ba7d9dd75abb_6 (e : Evidence) :
    review check_ba7d9dd75abb_6 e = .unmet ↔ gap check_ba7d9dd75abb_6 e :=
  gap_iff check_ba7d9dd75abb_6 e
example : tests check_ba7d9dd75abb_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第八条（节选）　市场设立应当符合城乡建设总体规划，
规划方案核对
-/
def check_ba7d9dd75abb_8 : Rule := ⟨.planning, "市场设立", "符合", "城乡建设总体规划", []⟩
theorem rule_ba7d9dd75abb_8 (e : Evidence) :
    review check_ba7d9dd75abb_8 e = .unmet ↔ gap check_ba7d9dd75abb_8 e :=
  gap_iff check_ba7d9dd75abb_8 e
example : tests check_ba7d9dd75abb_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第九条（节选）　设立市场，所用商业用房和基础配套设施必须符合本市制定的基本标准。
标准规范核对
-/
def check_ba7d9dd75abb_9 : Rule := ⟨.technical, "设立市场，所用商业用房和基础配套设施", "符合", "本市制定的基本标准", []⟩
theorem rule_ba7d9dd75abb_9 (e : Evidence) :
    review check_ba7d9dd75abb_9 e = .unmet ↔ gap check_ba7d9dd75abb_9 e :=
  gap_iff check_ba7d9dd75abb_9 e
example : tests check_ba7d9dd75abb_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十二条（节选）　编制国土空间规划应当遵守法律、法规以及国家和省有关规定，
规定要求核对
-/
def check_a10de80f26eb_12 : Rule := ⟨.provisions, "编制国土空间规划", "遵守", "法律、法规以及国家和省有关规定", []⟩
theorem rule_a10de80f26eb_12 (e : Evidence) :
    review check_a10de80f26eb_12 e = .unmet ↔ gap check_a10de80f26eb_12 e :=
  gap_iff check_a10de80f26eb_12 e
example : tests check_a10de80f26eb_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第三十七条（节选）　开发利用城市公共绿地地下空间的，应当符合建设规范，
标准规范核对
-/
def check_a10de80f26eb_37 : Rule := ⟨.technical, "开发利用城市公共绿地地下空间的，", "符合", "建设规范", []⟩
theorem rule_a10de80f26eb_37 (e : Evidence) :
    review check_a10de80f26eb_37 e = .unmet ↔ gap check_a10de80f26eb_37 e :=
  gap_iff check_a10de80f26eb_37 e
example : tests check_a10de80f26eb_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十八条（节选）　农村村民建住宅，应当符合乡（镇）国土空间规划、村庄规划，
规划方案核对
-/
def check_a10de80f26eb_58 : Rule := ⟨.planning, "农村村民建住宅，", "符合", "乡（镇）国土空间规划、村庄规划", []⟩
theorem rule_a10de80f26eb_58 (e : Evidence) :
    review check_a10de80f26eb_58 e = .unmet ↔ gap check_a10de80f26eb_58 e :=
  gap_iff check_a10de80f26eb_58 e
example : tests check_a10de80f26eb_58 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第十二条（节选）　城市住宅小区的开发建设单位建设配套道路、排水、照明设施，应当符合城市市政设施建设技术规范，
标准规范核对
-/
def check_ab2ca66d99b5_12 : Rule := ⟨.technical, "城市住宅小区的开发建设单位建设配套道路、排水、照明设施，", "符合", "城市市政设施建设技术规范", []⟩
theorem rule_ab2ca66d99b5_12 (e : Evidence) :
    review check_ab2ca66d99b5_12 e = .unmet ↔ gap check_ab2ca66d99b5_12 e :=
  gap_iff check_ab2ca66d99b5_12 e
example : tests check_ab2ca66d99b5_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第三条（节选）　燃气工作应当坚持安全第一、统筹规划、保障供应、规范服务、节能高效的原则。
并列原则核对
-/
def check_5f04f24adbbb_3 : Rule := ⟨.principles, "燃气工作", "坚持", "安全第一", ["统筹规划", "保障供应", "规范服务", "节能高效"]⟩
theorem rule_5f04f24adbbb_3 (e : Evidence) :
    review check_5f04f24adbbb_3 e = .unmet ↔ gap check_5f04f24adbbb_3 e :=
  gap_iff check_5f04f24adbbb_3 e
example : tests check_5f04f24adbbb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第七条（节选）　客运出租汽车管理应当遵循公平、公正、公开和便民的原则。
并列原则核对
-/
def check_968474dd1085_7 : Rule := ⟨.principles, "客运出租汽车管理", "遵循", "公平", ["公正", "公开和便民"]⟩
theorem rule_968474dd1085_7 (e : Evidence) :
    review check_968474dd1085_7 e = .unmet ↔ gap check_968474dd1085_7 e :=
  gap_iff check_968474dd1085_7 e
example : tests check_968474dd1085_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第十二条（节选）　从事技术交易服务活动应当遵循公正、公开、公平和客观、真实、科学的原则。
并列原则核对
-/
def check_24e467591258_12 : Rule := ⟨.principles, "从事技术交易服务活动", "遵循", "公正", ["公开", "公平和客观", "真实", "科学"]⟩
theorem rule_24e467591258_12 (e : Evidence) :
    review check_24e467591258_12 e = .unmet ↔ gap check_24e467591258_12 e :=
  gap_iff check_24e467591258_12 e
example : tests check_24e467591258_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第三条（节选）　控制吸烟工作应当遵循政府主导、单位负责、个人自律、社会监督的原则。
并列原则核对
-/
def check_5201e509f8de_3 : Rule := ⟨.principles, "控制吸烟工作", "遵循", "政府主导", ["单位负责", "个人自律", "社会监督"]⟩
theorem rule_5201e509f8de_3 (e : Evidence) :
    review check_5201e509f8de_3 e = .unmet ↔ gap check_5201e509f8de_3 e :=
  gap_iff check_5201e509f8de_3 e
example : tests check_5201e509f8de_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第十条（节选）　遗体火化和遗物焚烧设施的废气排放，应当符合国家大气污染物排放标准。
标准规范核对
-/
def check_e2dbbb55ca39_10 : Rule := ⟨.technical, "遗体火化和遗物焚烧设施的废气排放，", "符合", "国家大气污染物排放标准", []⟩
theorem rule_e2dbbb55ca39_10 (e : Evidence) :
    review check_e2dbbb55ca39_10 e = .unmet ↔ gap check_e2dbbb55ca39_10 e :=
  gap_iff check_e2dbbb55ca39_10 e
example : tests check_e2dbbb55ca39_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第十四条（节选）　水土保持总体规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_fe93f5db987d_14 : Rule := ⟨.planning, "水土保持总体规划", "遵循", "国土空间总体规划", []⟩
theorem rule_fe93f5db987d_14 (e : Evidence) :
    review check_fe93f5db987d_14 e = .unmet ↔ gap check_fe93f5db987d_14 e :=
  gap_iff check_fe93f5db987d_14 e
example : tests check_fe93f5db987d_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四十三条（节选）　船舶在本市海域向海洋排放的船舶垃圾、生活污水、含油污水、含有毒有害物质污水、废气等污染物以及压载水，应当符合法律、法规以及其他有关规定、排放标准的要求。
规定要求核对
-/
def check_5dad91f0e2d5_43 : Rule := ⟨.provisions, "船舶在本市海域向海洋排放的船舶垃圾、生活污水、含油污水、含有毒有害物质污水、废气等污染物以及压载水，", "符合", "法律、法规以及其他有关规定、排放标准的要求", []⟩
theorem rule_5dad91f0e2d5_43 (e : Evidence) :
    review check_5dad91f0e2d5_43 e = .unmet ↔ gap check_5dad91f0e2d5_43 e :=
  gap_iff check_5dad91f0e2d5_43 e
example : tests check_5dad91f0e2d5_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第三条（节选）　本市湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用和可持续发展的原则。
并列原则核对
-/
def check_417873be954a_3 : Rule := ⟨.principles, "本市湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用和可持续发展"]⟩
theorem rule_417873be954a_3 (e : Evidence) :
    review check_417873be954a_3 e = .unmet ↔ gap check_417873be954a_3 e :=
  gap_iff check_417873be954a_3 e
example : tests check_417873be954a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第十条（节选）　物业管理区域划分、调整和备案应当符合国家、省有关规定，
规定要求核对
-/
def check_588eaf6617b7_10 : Rule := ⟨.provisions, "物业管理区域划分、调整和备案", "符合", "国家、省有关规定", []⟩
theorem rule_588eaf6617b7_10 (e : Evidence) :
    review check_588eaf6617b7_10 e = .unmet ↔ gap check_588eaf6617b7_10 e :=
  gap_iff check_588eaf6617b7_10 e
example : tests check_588eaf6617b7_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第五十八条（节选）　住宅专项维修资金的管理，应当遵循业主所有、统一交存、专户存储、业主决策、专款专用、政府监管的原则，
并列原则核对
-/
def check_588eaf6617b7_58 : Rule := ⟨.principles, "住宅专项维修资金的管理，", "遵循", "业主所有", ["统一交存", "专户存储", "业主决策", "专款专用", "政府监管"]⟩
theorem rule_588eaf6617b7_58 (e : Evidence) :
    review check_588eaf6617b7_58 e = .unmet ↔ gap check_588eaf6617b7_58 e :=
  gap_iff check_588eaf6617b7_58 e
example : tests check_588eaf6617b7_58 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二十三条（节选）　粪肥还田利用应当符合畜禽粪便无害化处理和还田技术要求，
标准规范核对
-/
def check_2ee7efad73e6_23 : Rule := ⟨.technical, "粪肥还田利用", "符合", "畜禽粪便无害化处理和还田技术要求", []⟩
theorem rule_2ee7efad73e6_23 (e : Evidence) :
    review check_2ee7efad73e6_23 e = .unmet ↔ gap check_2ee7efad73e6_23 e :=
  gap_iff check_2ee7efad73e6_23 e
example : tests check_2ee7efad73e6_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第三条（节选）　知识产权保护与促进应当遵循激励创新、高效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_7c7a67370032_3 : Rule := ⟨.principles, "知识产权保护与促进", "遵循", "激励创新", ["高效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_7c7a67370032_3 (e : Evidence) :
    review check_7c7a67370032_3 e = .unmet ↔ gap check_7c7a67370032_3 e :=
  gap_iff check_7c7a67370032_3 e
example : tests check_7c7a67370032_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第五十条（节选）　信用服务机构提供信用产品和服务，应当遵循合法、客观、公正、审慎的原则，
并列原则核对
-/
def check_d15e3820234d_50 : Rule := ⟨.principles, "信用服务机构提供信用产品和服务，", "遵循", "合法", ["客观", "公正", "审慎"]⟩
theorem rule_d15e3820234d_50 (e : Evidence) :
    review check_d15e3820234d_50 e = .unmet ↔ gap check_d15e3820234d_50 e :=
  gap_iff check_d15e3820234d_50 e
example : tests check_d15e3820234d_50 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第三条（节选）　经营主体服务应当遵循依法规范、公开透明、公平公正、诚实守信、便捷高效的原则，
并列原则核对
-/
def check_7ac28435bc4a_3 : Rule := ⟨.principles, "经营主体服务", "遵循", "依法规范", ["公开透明", "公平公正", "诚实守信", "便捷高效"]⟩
theorem rule_7ac28435bc4a_3 (e : Evidence) :
    review check_7ac28435bc4a_3 e = .unmet ↔ gap check_7ac28435bc4a_3 e :=
  gap_iff check_7ac28435bc4a_3 e
example : tests check_7ac28435bc4a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四条（节选）　轨道交通应当遵循政府主导、统一规划、多元投资、规范服务、安全运营的原则。
并列原则核对
-/
def check_146540e08c10_4 : Rule := ⟨.principles, "轨道交通", "遵循", "政府主导", ["统一规划", "多元投资", "规范服务", "安全运营"]⟩
theorem rule_146540e08c10_4 (e : Evidence) :
    review check_146540e08c10_4 e = .unmet ↔ gap check_146540e08c10_4 e :=
  gap_iff check_146540e08c10_4 e
example : tests check_146540e08c10_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第八条（节选）　轨道交通规划应当符合国民经济和社会发展规划、土地利用总体规划，
规划方案核对
-/
def check_146540e08c10_8 : Rule := ⟨.planning, "轨道交通规划", "符合", "国民经济和社会发展规划、土地利用总体规划", []⟩
theorem rule_146540e08c10_8 (e : Evidence) :
    review check_146540e08c10_8 e = .unmet ↔ gap check_146540e08c10_8 e :=
  gap_iff check_146540e08c10_8 e
example : tests check_146540e08c10_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第七条（节选）　通信基础设施建设应当遵循统筹规划、合理布局、资源共享、保障安全的原则，
并列原则核对
-/
def check_b27b22a96bca_7 : Rule := ⟨.principles, "通信基础设施建设", "遵循", "统筹规划", ["合理布局", "资源共享", "保障安全"]⟩
theorem rule_b27b22a96bca_7 (e : Evidence) :
    review check_b27b22a96bca_7 e = .unmet ↔ gap check_b27b22a96bca_7 e :=
  gap_iff check_b27b22a96bca_7 e
example : tests check_b27b22a96bca_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十七条（节选）　通信基站的电磁辐射环境水平应当符合国家标准。
标准规范核对
-/
def check_b27b22a96bca_17 : Rule := ⟨.technical, "通信基站的电磁辐射环境水平", "符合", "国家标准", []⟩
theorem rule_b27b22a96bca_17 (e : Evidence) :
    review check_b27b22a96bca_17 e = .unmet ↔ gap check_b27b22a96bca_17 e :=
  gap_iff check_b27b22a96bca_17 e
example : tests check_b27b22a96bca_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第七条（节选）　编制港口规划，应当符合城镇体系规划，
规划方案核对
-/
def check_073d63c669fb_7 : Rule := ⟨.planning, "编制港口规划，", "符合", "城镇体系规划", []⟩
theorem rule_073d63c669fb_7 (e : Evidence) :
    review check_073d63c669fb_7 e = .unmet ↔ gap check_073d63c669fb_7 e :=
  gap_iff check_073d63c669fb_7 e
example : tests check_073d63c669fb_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第十一条（节选）　新建、改建、扩建港口建设项目及相关配套设施，应当符合港口规划，
规划方案核对
-/
def check_073d63c669fb_11 : Rule := ⟨.planning, "新建、改建、扩建港口建设项目及相关配套设施，", "符合", "港口规划", []⟩
theorem rule_073d63c669fb_11 (e : Evidence) :
    review check_073d63c669fb_11 e = .unmet ↔ gap check_073d63c669fb_11 e :=
  gap_iff check_073d63c669fb_11 e
example : tests check_073d63c669fb_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第八条（节选）　高新区管委会应当遵循勤政、高效、廉洁的原则，
并列原则核对
-/
def check_6a15cea3ea74_8 : Rule := ⟨.principles, "高新区管委会", "遵循", "勤政", ["高效", "廉洁"]⟩
theorem rule_6a15cea3ea74_8 (e : Evidence) :
    review check_6a15cea3ea74_8 e = .unmet ↔ gap check_6a15cea3ea74_8 e :=
  gap_iff check_6a15cea3ea74_8 e
example : tests check_6a15cea3ea74_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
