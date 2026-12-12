import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第二条（节选）　本省行政区域内的公民，以及机关、团体、企业事业单位和其他组织，都必须遵守本条例。
遵守执行核对
-/
def check_eb2e8e50a99c_2 : Rule := ⟨"本省行政区域内的公民，以及机关、团体、企业事业单位和其他组织，都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_eb2e8e50a99c_2 (e : Evidence) :
    review check_eb2e8e50a99c_2 e = .unmet ↔ gap check_eb2e8e50a99c_2 e :=
  gap_iff check_eb2e8e50a99c_2 e
example : tests check_eb2e8e50a99c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第三条（节选）　全民健身活动应当遵循因地制宜、灵活多样、注重实效和科学文明的原则。
原则适用核对
-/
def check_1e18a7c7c51a_3 : Rule := ⟨"全民健身活动", none, .principle, "因地制宜、灵活多样、注重实效和科学文明的原则",
    "因地制宜、灵活多样、注重实效和科学文明的原则", [], none⟩
theorem rule_1e18a7c7c51a_3 (e : Evidence) :
    review check_1e18a7c7c51a_3 e = .unmet ↔ gap check_1e18a7c7c51a_3 e :=
  gap_iff check_1e18a7c7c51a_3 e
example : tests check_1e18a7c7c51a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第五条（节选）　防治船舶污染应当坚持预防为主、防治结合和谁污染谁承担责任的原则。
原则适用核对
-/
def check_7881c7da7e2e_5 : Rule := ⟨"防治船舶污染", none, .principle, "预防为主、防治结合和谁污染谁承担责任的原则",
    "预防为主、防治结合和谁污染谁承担责任的原则", [], none⟩
theorem rule_7881c7da7e2e_5 (e : Evidence) :
    review check_7881c7da7e2e_5 e = .unmet ↔ gap check_7881c7da7e2e_5 e :=
  gap_iff check_7881c7da7e2e_5 e
example : tests check_7881c7da7e2e_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第二条（节选）　在本省行政区域内从事农业机械的生产、销售、使用、维修以及安全监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_911b9463b56c_2 : Rule := ⟨"在本省行政区域内从事农业机械的生产、销售、使用、维修以及安全监督管理等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_911b9463b56c_2 (e : Evidence) :
    review check_911b9463b56c_2 e = .unmet ↔ gap check_911b9463b56c_2 e :=
  gap_iff check_911b9463b56c_2 e
example : tests check_911b9463b56c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十八条（节选）　所销售的农业机械产品，应当符合本条例第十五条、第十六条、第十七条的规定。
符合要求核对
-/
def check_6b293e4f4efd_18 : Rule := ⟨"所销售的农业机械产品，", none, .matchRule, "本条例第十五条、第十六条、第十七条的规定",
    "本条例第十五条、第十六条、第十七条的规定", [], none⟩
theorem rule_6b293e4f4efd_18 (e : Evidence) :
    review check_6b293e4f4efd_18 e = .unmet ↔ gap check_6b293e4f4efd_18 e :=
  gap_iff check_6b293e4f4efd_18 e
example : tests check_6b293e4f4efd_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第三条（节选）　发展农村水利，应当坚持政府主导、科学规划、节水高效、建管并重、改善生态、保障民生的原则。
原则适用核对
-/
def check_f9e081984c0b_3 : Rule := ⟨"发展农村水利，", none, .principle, "政府主导、科学规划、节水高效、建管并重、改善生态、保障民生的原则",
    "政府主导、科学规划、节水高效、建管并重、改善生态、保障民生的原则", [], none⟩
theorem rule_f9e081984c0b_3 (e : Evidence) :
    review check_f9e081984c0b_3 e = .unmet ↔ gap check_f9e081984c0b_3 e :=
  gap_iff check_f9e081984c0b_3 e
example : tests check_f9e081984c0b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第三十一条（节选）　用人单位解除或者终止劳动合同，应当符合法定的条件和程序。
符合要求核对
-/
def check_8878110c6bcf_31 : Rule := ⟨"用人单位解除或者终止劳动合同，", none, .matchRule, "法定的条件和程序",
    "法定的条件和程序", [], none⟩
theorem rule_8878110c6bcf_31 (e : Evidence) :
    review check_8878110c6bcf_31 e = .unmet ↔ gap check_8878110c6bcf_31 e :=
  gap_iff check_8878110c6bcf_31 e
example : tests check_8878110c6bcf_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三条（节选）　土壤污染防治应当遵循预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
原则适用核对
-/
def check_0a2b1f5bf235_3 : Rule := ⟨"土壤污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", [], none⟩
theorem rule_0a2b1f5bf235_3 (e : Evidence) :
    review check_0a2b1f5bf235_3 e = .unmet ↔ gap check_0a2b1f5bf235_3 e :=
  gap_iff check_0a2b1f5bf235_3 e
example : tests check_0a2b1f5bf235_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十条（节选）　土壤污染风险管控和修复应当遵守安全生产、环境保护、运输管理等相关法律、法规的要求。
遵守执行核对
-/
def check_0a2b1f5bf235_30 : Rule := ⟨"土壤污染风险管控和修复", none, .observe, "安全生产、环境保护、运输管理等相关法律、法规的要求",
    "安全生产、环境保护、运输管理等相关法律、法规的要求", [], none⟩
theorem rule_0a2b1f5bf235_30 (e : Evidence) :
    review check_0a2b1f5bf235_30 e = .unmet ↔ gap check_0a2b1f5bf235_30 e :=
  gap_iff check_0a2b1f5bf235_30 e
example : tests check_0a2b1f5bf235_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第十条（节选）　土地利用总体规划、城乡规划、矿产资源规划、旅游发展规划以及水利、交通、能源等重大建设工程项目规划，应当符合地质环境保护的要求。
符合要求核对
-/
def check_e47db444bd04_10 : Rule := ⟨"土地利用总体规划、城乡规划、矿产资源规划、旅游发展规划以及水利、交通、能源等重大建设工程项目规划，", none, .matchRule, "地质环境保护的要求",
    "地质环境保护的要求", [], none⟩
theorem rule_e47db444bd04_10 (e : Evidence) :
    review check_e47db444bd04_10 e = .unmet ↔ gap check_e47db444bd04_10 e :=
  gap_iff check_e47db444bd04_10 e
example : tests check_e47db444bd04_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十一条（节选）　应急供水水量、水质应当符合城乡供水应急预案规定的要求。
符合要求核对
-/
def check_447d787a3cf1_11 : Rule := ⟨"应急供水水量、水质", none, .matchRule, "城乡供水应急预案规定的要求",
    "城乡供水应急预案规定的要求", [], none⟩
theorem rule_447d787a3cf1_11 (e : Evidence) :
    review check_447d787a3cf1_11 e = .unmet ↔ gap check_447d787a3cf1_11 e :=
  gap_iff check_447d787a3cf1_11 e
example : tests check_447d787a3cf1_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第二条（节选）　在本省行政区域内的城市规划区国有土地上从事房地产交易，实施房地产交易管理，应当遵守本条例。
遵守执行核对
-/
def check_6f9de4c4238f_2 : Rule := ⟨"在本省行政区域内的城市规划区国有土地上从事房地产交易，实施房地产交易管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6f9de4c4238f_2 (e : Evidence) :
    review check_6f9de4c4238f_2 e = .unmet ↔ gap check_6f9de4c4238f_2 e :=
  gap_iff check_6f9de4c4238f_2 e
example : tests check_6f9de4c4238f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第三条（节选）　以出让或者划拨方式取得的国有土地使用权转让、抵押、出租，应当符合《中华人民共和国城市房地产管理法》《中华人民共和国土地管理法》和《江苏省土地管理条例》规定的条件和要求。
符合要求核对
-/
def check_6f9de4c4238f_3 : Rule := ⟨"以出让或者划拨方式取得的国有土地使用权转让、抵押、出租，", none, .matchRule, "《中华人民共和国城市房地产管理法》《中华人民共和国土地管理法》和《江苏省土地管理条例》规定的条件和要求",
    "《中华人民共和国城市房地产管理法》《中华人民共和国土地管理法》和《江苏省土地管理条例》规定的条件和要求", [], none⟩
theorem rule_6f9de4c4238f_3 (e : Evidence) :
    review check_6f9de4c4238f_3 e = .unmet ↔ gap check_6f9de4c4238f_3 e :=
  gap_iff check_6f9de4c4238f_3 e
example : tests check_6f9de4c4238f_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二条（节选）　在本省行政区域内从事森林、林木的培育、保护、采伐、利用和森林、林木、林地的经营管理活动，应当遵守本办法。
遵守执行核对
-/
def check_00d744c7fbe9_2 : Rule := ⟨"在本省行政区域内从事森林、林木的培育、保护、采伐、利用和森林、林木、林地的经营管理活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_00d744c7fbe9_2 (e : Evidence) :
    review check_00d744c7fbe9_2 e = .unmet ↔ gap check_00d744c7fbe9_2 e :=
  gap_iff check_00d744c7fbe9_2 e
example : tests check_00d744c7fbe9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第四条（节选）　发展改革、教育、科技、财政、人力资源社会保障、自然资源、生态环境、水利、商务、文化和旅游、政务服务、市场监管、粮食和储备、金融监管、林业、税务、气象、邮政管理、消防救援、供销合作社等有关部门和单位，应当按照各自职责做好家庭农场促进相关工作。
依规办理核对
-/
def check_6974c5038d16_4 : Rule := ⟨"发展改革、教育、科技、财政、人力资源社会保障、自然资源、生态环境、水利、商务、文化和旅游、政务服务、市场监管、粮食和储备、金融监管、林业、税务、气象、邮政管理、消防救援、供销合作社等有关部门和单位，", none, .applyRule, "各自职责",
    "各自职责", [], some "做好家庭农场促进相关工作"⟩
theorem rule_6974c5038d16_4 (e : Evidence) :
    review check_6974c5038d16_4 e = .unmet ↔ gap check_6974c5038d16_4 e :=
  gap_iff check_6974c5038d16_4 e
example : tests check_6974c5038d16_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二条（节选）　在本省行政区域内从事建筑市场活动，实施建筑市场监督管理，应当遵守本条例。
遵守执行核对
-/
def check_1c8035c2d78a_2 : Rule := ⟨"在本省行政区域内从事建筑市场活动，实施建筑市场监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1c8035c2d78a_2 (e : Evidence) :
    review check_1c8035c2d78a_2 e = .unmet ↔ gap check_1c8035c2d78a_2 e :=
  gap_iff check_1c8035c2d78a_2 e
example : tests check_1c8035c2d78a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第十条（节选）　工程项目发包，应当按照工程项目管理权限在省、设区的市、县（市）建设工程交易中心进行。
依规办理核对
-/
def check_1c8035c2d78a_10 : Rule := ⟨"工程项目发包，", none, .applyRule, "工程项目",
    "工程项目", [], some "管理权限在省、设区的市、县（市）建设工程交易中心进行"⟩
theorem rule_1c8035c2d78a_10 (e : Evidence) :
    review check_1c8035c2d78a_10 e = .unmet ↔ gap check_1c8035c2d78a_10 e :=
  gap_iff check_1c8035c2d78a_10 e
example : tests check_1c8035c2d78a_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第四条（节选）　实行招标投标的政府采购工程建设项目，应当执行国家有关节能环保、促进中小企业发展等政府采购政策。
遵守执行核对
-/
def check_1f012bf1d8d5_4 : Rule := ⟨"实行招标投标的政府采购工程建设项目，", none, .observe, "国家有关节能环保、促进中小企业发展等政府采购政策",
    "国家有关节能环保、促进中小企业发展等政府采购政策", [], none⟩
theorem rule_1f012bf1d8d5_4 (e : Evidence) :
    review check_1f012bf1d8d5_4 e = .unmet ↔ gap check_1f012bf1d8d5_4 e :=
  gap_iff check_1f012bf1d8d5_4 e
example : tests check_1f012bf1d8d5_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四条（节选）　数据工作应当遵循统筹规划、创新引领、促进发展、保障安全的原则。
原则适用核对
-/
def check_6b8312be9606_4 : Rule := ⟨"数据工作", none, .principle, "统筹规划、创新引领、促进发展、保障安全的原则",
    "统筹规划", ["创新引领", "促进发展", "保障安全"], none⟩
theorem rule_6b8312be9606_4 (e : Evidence) :
    review check_6b8312be9606_4 e = .unmet ↔ gap check_6b8312be9606_4 e :=
  gap_iff check_6b8312be9606_4 e
example : tests check_6b8312be9606_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第三条（节选）　无线电管理工作应当坚持科学管理、保护资源、保障安全、优化服务、促进发展的原则。
原则适用核对
-/
def check_e2af60b177f9_3 : Rule := ⟨"无线电管理工作", none, .principle, "科学管理、保护资源、保障安全、优化服务、促进发展的原则",
    "科学管理", ["保护资源", "保障安全", "优化服务", "促进发展"], none⟩
theorem rule_e2af60b177f9_3 (e : Evidence) :
    review check_e2af60b177f9_3 e = .unmet ↔ gap check_e2af60b177f9_3 e :=
  gap_iff check_e2af60b177f9_3 e
example : tests check_e2af60b177f9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第十七条（节选）　从事气候可行性论证的机构及其人员，应当符合国务院气象主管机构规定的条件。
符合要求核对
-/
def check_e79c9ce463b2_17 : Rule := ⟨"从事气候可行性论证的机构及其人员，", none, .matchRule, "国务院气象主管机构规定的条件",
    "国务院气象主管机构规定的条件", [], none⟩
theorem rule_e79c9ce463b2_17 (e : Evidence) :
    review check_e79c9ce463b2_17 e = .unmet ↔ gap check_e79c9ce463b2_17 e :=
  gap_iff check_e79c9ce463b2_17 e
example : tests check_e79c9ce463b2_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第二十五条（节选）　广播、电视气象预报节目应当符合国务院气象主管机构和广播电视行政部门制定的节目播出的标准规范。
符合要求核对
-/
def check_4eaed6f18972_25 : Rule := ⟨"广播、电视气象预报节目", none, .matchRule, "国务院气象主管机构和广播电视行政部门制定的节目播出的标准规范",
    "国务院气象主管机构和广播电视行政部门制定的节目播出的标准规范", [], none⟩
theorem rule_4eaed6f18972_25 (e : Evidence) :
    review check_4eaed6f18972_25 e = .unmet ↔ gap check_4eaed6f18972_25 e :=
  gap_iff check_4eaed6f18972_25 e
example : tests check_4eaed6f18972_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第二条（节选）　在本省行政区域内从事水土保持活动，应当遵守本条例。
遵守执行核对
-/
def check_b711265250c9_2 : Rule := ⟨"在本省行政区域内从事水土保持活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b711265250c9_2 (e : Evidence) :
    review check_b711265250c9_2 e = .unmet ↔ gap check_b711265250c9_2 e :=
  gap_iff check_b711265250c9_2 e
example : tests check_b711265250c9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第二十三条（节选）　从事水文水资源调查评价的单位应当符合法律、行政法规和国务院水行政主管部门规定的条件。
符合要求核对
-/
def check_ea3356327426_23 : Rule := ⟨"从事水文水资源调查评价的单位", none, .matchRule, "法律、行政法规和国务院水行政主管部门规定的条件",
    "法律、行政法规和国务院水行政主管部门规定的条件", [], none⟩
theorem rule_ea3356327426_23 (e : Evidence) :
    review check_ea3356327426_23 e = .unmet ↔ gap check_ea3356327426_23 e :=
  gap_iff check_ea3356327426_23 e
example : tests check_ea3356327426_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第二条（节选）　在本省洪泽湖集水汇水区域内开展洪泽湖保护以及从事各类生产生活、开发建设等活动，应当遵守本条例。
遵守执行核对
-/
def check_5e510dac9013_2 : Rule := ⟨"在本省洪泽湖集水汇水区域内开展洪泽湖保护以及从事各类生产生活、开发建设等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5e510dac9013_2 (e : Evidence) :
    review check_5e510dac9013_2 e = .unmet ↔ gap check_5e510dac9013_2 e :=
  gap_iff check_5e510dac9013_2 e
example : tests check_5e510dac9013_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二条（节选）　在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，应当遵守本条例。
遵守执行核对
-/
def check_c6c452e0011e_2 : Rule := ⟨"在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c6c452e0011e_2 (e : Evidence) :
    review check_c6c452e0011e_2 e = .unmet ↔ gap check_c6c452e0011e_2 e :=
  gap_iff check_c6c452e0011e_2 e
example : tests check_c6c452e0011e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第二条（节选）　在本省管理海域内从事航行、勘探、开发、生产、旅游、科学研究及其他活动，或者在本省沿海陆域内从事影响海洋生态环境活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_aed9ba28e3b9_2 : Rule := ⟨"在本省管理海域内从事航行、勘探、开发、生产、旅游、科学研究及其他活动，或者在本省沿海陆域内从事影响海洋生态环境活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_aed9ba28e3b9_2 (e : Evidence) :
    review check_aed9ba28e3b9_2 e = .unmet ↔ gap check_aed9ba28e3b9_2 e :=
  gap_iff check_aed9ba28e3b9_2 e
example : tests check_aed9ba28e3b9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二条（节选）　在本省管辖范围内从事渔业生产及与渔业活动有关的单位和个人，均应当遵守本条例。
遵守执行核对
-/
def check_9467bd115ba2_2 : Rule := ⟨"在本省管辖范围内从事渔业生产及与渔业活动有关的单位和个人，均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9467bd115ba2_2 (e : Evidence) :
    review check_9467bd115ba2_2 e = .unmet ↔ gap check_9467bd115ba2_2 e :=
  gap_iff check_9467bd115ba2_2 e
example : tests check_9467bd115ba2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第三条（节选）　特种设备安全工作应当坚持安全第一、预防为主、节能环保、综合治理的原则。
原则适用核对
-/
def check_0f7841316b79_3 : Rule := ⟨"特种设备安全工作", none, .principle, "安全第一、预防为主、节能环保、综合治理的原则",
    "安全第一、预防为主、节能环保、综合治理的原则", [], none⟩
theorem rule_0f7841316b79_3 (e : Evidence) :
    review check_0f7841316b79_3 e = .unmet ↔ gap check_0f7841316b79_3 e :=
  gap_iff check_0f7841316b79_3 e
example : tests check_0f7841316b79_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第十六条（节选）　县级以上地方人民政府及其有关部门优化城乡产业布局、调整产业结构、组织区域开发建设应当符合生态环境功能区划要求。
符合要求核对
-/
def check_494db03361b4_16 : Rule := ⟨"县级以上地方人民政府及其有关部门优化城乡产业布局、调整产业结构、组织区域开发建设", none, .matchRule, "生态环境功能区划要求",
    "生态环境功能区划要求", [], none⟩
theorem rule_494db03361b4_16 (e : Evidence) :
    review check_494db03361b4_16 e = .unmet ↔ gap check_494db03361b4_16 e :=
  gap_iff check_494db03361b4_16 e
example : tests check_494db03361b4_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二条（节选）　依法受委托的组织行使行政职权，应当遵守本条例。
遵守执行核对
-/
def check_9058c6e11002_2 : Rule := ⟨"依法受委托的组织行使行政职权，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9058c6e11002_2 (e : Evidence) :
    review check_9058c6e11002_2 e = .unmet ↔ gap check_9058c6e11002_2 e :=
  gap_iff check_9058c6e11002_2 e
example : tests check_9058c6e11002_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第六条（节选）　行政机关为实现行政目的，选择行政管理措施或者手段，应当遵循最有利于保护公民、法人和其他组织合法权益的原则。
原则适用核对
-/
def check_9058c6e11002_6 : Rule := ⟨"行政机关为实现行政目的，选择行政管理措施或者手段，", none, .principle, "最有利于保护公民、法人和其他组织合法权益的原则",
    "最有利于保护公民、法人和其他组织合法权益的原则", [], none⟩
theorem rule_9058c6e11002_6 (e : Evidence) :
    review check_9058c6e11002_6 e = .unmet ↔ gap check_9058c6e11002_6 e :=
  gap_iff check_9058c6e11002_6 e
example : tests check_9058c6e11002_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第二条（节选）　在本省行政区域内，涉及贸易计量活动的单位和个人应当遵守本条例。
遵守执行核对
-/
def check_cd12087beec2_2 : Rule := ⟨"在本省行政区域内，涉及贸易计量活动的单位和个人", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cd12087beec2_2 (e : Evidence) :
    review check_cd12087beec2_2 e = .unmet ↔ gap check_cd12087beec2_2 e :=
  gap_iff check_cd12087beec2_2 e
example : tests check_cd12087beec2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十六条（节选）　设施的设计、施工、运行应当符合生态环境影响报告书、生态环境影响报告表及其审批意见的要求。
符合要求核对
-/
def check_0da37261e464_16 : Rule := ⟨"设施的设计、施工、运行", none, .matchRule, "生态环境影响报告书、生态环境影响报告表及其审批意见的要求",
    "生态环境影响报告书、生态环境影响报告表及其审批意见的要求", [], none⟩
theorem rule_0da37261e464_16 (e : Evidence) :
    review check_0da37261e464_16 e = .unmet ↔ gap check_0da37261e464_16 e :=
  gap_iff check_0da37261e464_16 e
example : tests check_0da37261e464_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二条（节选）　在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_ea992f929534_2 : Rule := ⟨"在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ea992f929534_2 (e : Evidence) :
    review check_ea992f929534_2 e = .unmet ↔ gap check_ea992f929534_2 e :=
  gap_iff check_ea992f929534_2 e
example : tests check_ea992f929534_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第六条（节选）　邮政管理部门对邮政市场实施监督管理，应当遵循公开、公平、公正以及鼓励竞争、促进发展的原则。
原则适用核对
-/
def check_9bfbcb0f3f29_6 : Rule := ⟨"邮政管理部门对邮政市场实施监督管理，", none, .principle, "公开、公平、公正以及鼓励竞争、促进发展的原则",
    "公开、公平、公正以及鼓励竞争、促进发展的原则", [], none⟩
theorem rule_9bfbcb0f3f29_6 (e : Evidence) :
    review check_9bfbcb0f3f29_6 e = .unmet ↔ gap check_9bfbcb0f3f29_6 e :=
  gap_iff check_9bfbcb0f3f29_6 e
example : tests check_9bfbcb0f3f29_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二条（节选）　在本省长江水域航行、停泊、作业的船舶，以及在长江水域从事船舶洗舱、修造、拆解、装卸、打捞等作业活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_f7c43b52ef60_2 : Rule := ⟨"在本省长江水域航行、停泊、作业的船舶，以及在长江水域从事船舶洗舱、修造、拆解、装卸、打捞等作业活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f7c43b52ef60_2 (e : Evidence) :
    review check_f7c43b52ef60_2 e = .unmet ↔ gap check_f7c43b52ef60_2 e :=
  gap_iff check_f7c43b52ef60_2 e
example : tests check_f7c43b52ef60_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三条（节选）　长江船舶污染防治应当坚持预防为主、防治结合、统筹协调、系统治理的原则。
原则适用核对
-/
def check_f7c43b52ef60_3 : Rule := ⟨"长江船舶污染防治", none, .principle, "预防为主、防治结合、统筹协调、系统治理的原则",
    "预防为主、防治结合、统筹协调、系统治理的原则", [], none⟩
theorem rule_f7c43b52ef60_3 (e : Evidence) :
    review check_f7c43b52ef60_3 e = .unmet ↔ gap check_f7c43b52ef60_3 e :=
  gap_iff check_f7c43b52ef60_3 e
example : tests check_f7c43b52ef60_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十一条（节选）　城市规划与建设应当依据地震活动断层探测、震害预测结果，采取工程性防御或者避让措施。
依规办理核对
-/
def check_63d1cbdae674_21 : Rule := ⟨"城市规划与建设", none, .applyRule, "地震活动断层探测、震害预测结果",
    "地震活动断层探测、震害预测结果", [], some "采取工程性防御或者避让措施"⟩
theorem rule_63d1cbdae674_21 (e : Evidence) :
    review check_63d1cbdae674_21 e = .unmet ↔ gap check_63d1cbdae674_21 e :=
  gap_iff check_63d1cbdae674_21 e
example : tests check_63d1cbdae674_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二条（节选）　在本省行政区域内规划、建设、养护、经营、使用和管理高速公路的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_c88e4faede7c_2 : Rule := ⟨"在本省行政区域内规划、建设、养护、经营、使用和管理高速公路的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c88e4faede7c_2 (e : Evidence) :
    review check_c88e4faede7c_2 e = .unmet ↔ gap check_c88e4faede7c_2 e :=
  gap_iff check_c88e4faede7c_2 e
example : tests check_c88e4faede7c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
