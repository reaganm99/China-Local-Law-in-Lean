import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二十二条（节选）　风景名胜区的建设必须符合规划要求。
规划方案核对
-/
def check_b07c18552faf_22 : Rule := ⟨.planning, "风景名胜区的建设", "符合", "规划要求", []⟩
theorem rule_b07c18552faf_22 (e : Evidence) :
    review check_b07c18552faf_22 e = .unmet ↔ gap check_b07c18552faf_22 e :=
  gap_iff check_b07c18552faf_22 e
example : tests check_b07c18552faf_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第四条（节选）　立法听证活动应当遵循公开、公平、公正、客观的原则。
并列原则核对
-/
def check_159bd244cdb1_4 : Rule := ⟨.principles, "立法听证活动", "遵循", "公开", ["公平", "公正", "客观"]⟩
theorem rule_159bd244cdb1_4 (e : Evidence) :
    review check_159bd244cdb1_4 e = .unmet ↔ gap check_159bd244cdb1_4 e :=
  gap_iff check_159bd244cdb1_4 e
example : tests check_159bd244cdb1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第三条（节选）　会展业发展应当遵循市场主导、政府引导、公平竞争、行业自律的原则，
并列原则核对
-/
def check_3f2aa6336533_3 : Rule := ⟨.principles, "会展业发展", "遵循", "市场主导", ["政府引导", "公平竞争", "行业自律"]⟩
theorem rule_3f2aa6336533_3 (e : Evidence) :
    review check_3f2aa6336533_3 e = .unmet ↔ gap check_3f2aa6336533_3 e :=
  gap_iff check_3f2aa6336533_3 e
example : tests check_3f2aa6336533_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第二条（节选）　促进工程机械产业发展，应当遵循市场主导、政府引导、创新驱动、开放融合的原则。
并列原则核对
-/
def check_7b42d3e9c05b_2 : Rule := ⟨.principles, "促进工程机械产业发展，", "遵循", "市场主导", ["政府引导", "创新驱动", "开放融合"]⟩
theorem rule_7b42d3e9c05b_2 (e : Evidence) :
    review check_7b42d3e9c05b_2 e = .unmet ↔ gap check_7b42d3e9c05b_2 e :=
  gap_iff check_7b42d3e9c05b_2 e
example : tests check_7b42d3e9c05b_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文节选
第二条（节选）　在本市行政区域内露天公共场所、公共道路举行集会、游行、示威，必须遵守宪法、法律、法规和本规定。
规定要求核对
-/
def check_0871af04e981_2 : Rule := ⟨.provisions, "在本市行政区域内露天公共场所、公共道路举行集会、游行、示威，", "遵守", "宪法、法律、法规和本规定", []⟩
theorem rule_0871af04e981_2 (e : Evidence) :
    review check_0871af04e981_2 e = .unmet ↔ gap check_0871af04e981_2 e :=
  gap_iff check_0871af04e981_2 e
example : tests check_0871af04e981_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第三条（节选）　村民住宅建设应当坚持规划先行、适度集中、一户一宅、先批后建、建新拆旧的原则，
并列原则核对
-/
def check_3b7e8ad42dc8_3 : Rule := ⟨.principles, "村民住宅建设", "坚持", "规划先行", ["适度集中", "一户一宅", "先批后建", "建新拆旧"]⟩
theorem rule_3b7e8ad42dc8_3 (e : Evidence) :
    review check_3b7e8ad42dc8_3 e = .unmet ↔ gap check_3b7e8ad42dc8_3 e :=
  gap_iff check_3b7e8ad42dc8_3 e
example : tests check_3b7e8ad42dc8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第八条（节选）　配套建设中小学校、幼儿园的选址定点、校园建设规划和中小学校、幼儿园的改建、扩建的规划设计，应当符合国家规划标准和设计规范。
标准规范核对
-/
def check_d68ae3c5c176_8 : Rule := ⟨.technical, "配套建设中小学校、幼儿园的选址定点、校园建设规划和中小学校、幼儿园的改建、扩建的规划设计，", "符合", "国家规划标准和设计规范", []⟩
theorem rule_d68ae3c5c176_8 (e : Evidence) :
    review check_d68ae3c5c176_8 e = .unmet ↔ gap check_d68ae3c5c176_8 e :=
  gap_iff check_d68ae3c5c176_8 e
example : tests check_d68ae3c5c176_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第四条（节选）　在饮用水水源保护区内，应当遵守《中华人民共和国生态环境法典》及其他相关法律、法规的有关规定。
规定要求核对
-/
def check_d905177eea96_4 : Rule := ⟨.provisions, "在饮用水水源保护区内，", "遵守", "《中华人民共和国生态环境法典》及其他相关法律、法规的有关规定", []⟩
theorem rule_d905177eea96_4 (e : Evidence) :
    review check_d905177eea96_4 e = .unmet ↔ gap check_d905177eea96_4 e :=
  gap_iff check_d905177eea96_4 e
example : tests check_d905177eea96_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第十四条（节选）　城市公共客运设施应当符合国家有关服务和技术规范；
标准规范核对
-/
def check_186f49e2f736_14 : Rule := ⟨.technical, "城市公共客运设施", "符合", "国家有关服务和技术规范", []⟩
theorem rule_186f49e2f736_14 (e : Evidence) :
    review check_186f49e2f736_14 e = .unmet ↔ gap check_186f49e2f736_14 e :=
  gap_iff check_186f49e2f736_14 e
example : tests check_186f49e2f736_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第三十三条（节选）　设置、调整城市公共客运线路和站点，应当符合公共客运发展规划和安全、畅通的要求。
规定要求核对
-/
def check_186f49e2f736_33 : Rule := ⟨.provisions, "设置、调整城市公共客运线路和站点，", "符合", "公共客运发展规划和安全、畅通的要求", []⟩
theorem rule_186f49e2f736_33 (e : Evidence) :
    review check_186f49e2f736_33 e = .unmet ↔ gap check_186f49e2f736_33 e :=
  gap_iff check_186f49e2f736_33 e
example : tests check_186f49e2f736_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三条（节选）　地下管线管理应当遵循统一规划、统筹管理、资源共享、保障安全的原则。
并列原则核对
-/
def check_526bc4b7236d_3 : Rule := ⟨.principles, "地下管线管理", "遵循", "统一规划", ["统筹管理", "资源共享", "保障安全"]⟩
theorem rule_526bc4b7236d_3 (e : Evidence) :
    review check_526bc4b7236d_3 e = .unmet ↔ gap check_526bc4b7236d_3 e :=
  gap_iff check_526bc4b7236d_3 e
example : tests check_526bc4b7236d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十三条（节选）　综合管廊建设应当符合国家相关标准、规范要求，
规定要求核对
-/
def check_526bc4b7236d_33 : Rule := ⟨.provisions, "综合管廊建设", "符合", "国家相关标准、规范要求", []⟩
theorem rule_526bc4b7236d_33 (e : Evidence) :
    review check_526bc4b7236d_33 e = .unmet ↔ gap check_526bc4b7236d_33 e :=
  gap_iff check_526bc4b7236d_33 e
example : tests check_526bc4b7236d_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三十六条（节选）　城市环境卫生设施，应当符合国家规定的城市环境卫生标准。
标准规范核对
-/
def check_010ccf4d1ae8_36 : Rule := ⟨.technical, "城市环境卫生设施，", "符合", "国家规定的城市环境卫生标准", []⟩
theorem rule_010ccf4d1ae8_36 (e : Evidence) :
    review check_010ccf4d1ae8_36 e = .unmet ↔ gap check_010ccf4d1ae8_36 e :=
  gap_iff check_010ccf4d1ae8_36 e
example : tests check_010ccf4d1ae8_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第八条（节选）　城市管理行政执法应当遵循合法、公开、公正的原则，
并列原则核对
-/
def check_936d43f730bf_8 : Rule := ⟨.principles, "城市管理行政执法", "遵循", "合法", ["公开", "公正"]⟩
theorem rule_936d43f730bf_8 (e : Evidence) :
    review check_936d43f730bf_8 e = .unmet ↔ gap check_936d43f730bf_8 e :=
  gap_iff check_936d43f730bf_8 e
example : tests check_936d43f730bf_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十二条（节选）　户外广告、招牌的设置，应当符合本市城市容貌规定和相关设置规范。
规定要求核对
-/
def check_936d43f730bf_12 : Rule := ⟨.provisions, "户外广告、招牌的设置，", "符合", "本市城市容貌规定和相关设置规范", []⟩
theorem rule_936d43f730bf_12 (e : Evidence) :
    review check_936d43f730bf_12 e = .unmet ↔ gap check_936d43f730bf_12 e :=
  gap_iff check_936d43f730bf_12 e
example : tests check_936d43f730bf_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十五条（节选）　大围山区域的开发建设应当遵循先规划、后建设的原则，
并列原则核对
-/
def check_23dc8af0ed94_35 : Rule := ⟨.principles, "大围山区域的开发建设", "遵循", "先规划", ["后建设"]⟩
theorem rule_23dc8af0ed94_35 (e : Evidence) :
    review check_23dc8af0ed94_35 e = .unmet ↔ gap check_23dc8af0ed94_35 e :=
  gap_iff check_23dc8af0ed94_35 e
example : tests check_23dc8af0ed94_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四十条（节选）　在大围山区域内的景区，从事游览、旅游交通、餐饮、住宿、娱乐等经营活动的，应当符合相关规划，
规划方案核对
-/
def check_23dc8af0ed94_40 : Rule := ⟨.planning, "在大围山区域内的景区，从事游览、旅游交通、餐饮、住宿、娱乐等经营活动的，", "符合", "相关规划", []⟩
theorem rule_23dc8af0ed94_40 (e : Evidence) :
    review check_23dc8af0ed94_40 e = .unmet ↔ gap check_23dc8af0ed94_40 e :=
  gap_iff check_23dc8af0ed94_40 e
example : tests check_23dc8af0ed94_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第十三条（节选）　农村集体经济组织的土地补偿费等费用的管理、使用、分配应当符合《中华人民共和国农村集体经济组织法》等法律法规的规定。
规定要求核对
-/
def check_c5d8a3f74220_13 : Rule := ⟨.provisions, "农村集体经济组织的土地补偿费等费用的管理、使用、分配", "符合", "《中华人民共和国农村集体经济组织法》等法律法规的规定", []⟩
theorem rule_c5d8a3f74220_13 (e : Evidence) :
    review check_c5d8a3f74220_13 e = .unmet ↔ gap check_c5d8a3f74220_13 e :=
  gap_iff check_c5d8a3f74220_13 e
example : tests check_c5d8a3f74220_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第三条（节选）　开展慈善活动，应当坚持自愿、合法、诚信的原则，
并列原则核对
-/
def check_34afc8529bbb_3 : Rule := ⟨.principles, "开展慈善活动，", "坚持", "自愿", ["合法", "诚信"]⟩
theorem rule_34afc8529bbb_3 (e : Evidence) :
    review check_34afc8529bbb_3 e = .unmet ↔ gap check_34afc8529bbb_3 e :=
  gap_iff check_34afc8529bbb_3 e
example : tests check_34afc8529bbb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十三条（节选）　销售的机动车和非道路移动机械的发动机、排放控制系统等应当符合相关环保标准。
标准规范核对
-/
def check_007f4facfc71_13 : Rule := ⟨.technical, "销售的机动车和非道路移动机械的发动机、排放控制系统等", "符合", "相关环保标准", []⟩
theorem rule_007f4facfc71_13 (e : Evidence) :
    review check_007f4facfc71_13 e = .unmet ↔ gap check_007f4facfc71_13 e :=
  gap_iff check_007f4facfc71_13 e
example : tests check_007f4facfc71_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第三条（节选）　株树桥水库饮用水水源保护应当坚持统一管理、分级负责的原则，
并列原则核对
-/
def check_d35091af297d_3 : Rule := ⟨.principles, "株树桥水库饮用水水源保护", "坚持", "统一管理", ["分级负责"]⟩
theorem rule_d35091af297d_3 (e : Evidence) :
    review check_d35091af297d_3 e = .unmet ↔ gap check_d35091af297d_3 e :=
  gap_iff check_d35091af297d_3 e
example : tests check_d35091af297d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第十五条（节选）　沩山风景名胜区内乡（镇）、村庄规划应当符合风景名胜区规划。
规划方案核对
-/
def check_169b04385274_15 : Rule := ⟨.planning, "沩山风景名胜区内乡（镇）、村庄规划", "符合", "风景名胜区规划", []⟩
theorem rule_169b04385274_15 (e : Evidence) :
    review check_169b04385274_15 e = .unmet ↔ gap check_169b04385274_15 e :=
  gap_iff check_169b04385274_15 e
example : tests check_169b04385274_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二十六条（节选）　村民住宅应当符合规划要求。
规划方案核对
-/
def check_169b04385274_26 : Rule := ⟨.planning, "村民住宅", "符合", "规划要求", []⟩
theorem rule_169b04385274_26 (e : Evidence) :
    review check_169b04385274_26 e = .unmet ↔ gap check_169b04385274_26 e :=
  gap_iff check_169b04385274_26 e
example : tests check_169b04385274_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十四条（节选）　排污单位排放的污水，应当符合国家相关标准。
标准规范核对
-/
def check_4f541893adba_24 : Rule := ⟨.technical, "排污单位排放的污水，", "符合", "国家相关标准", []⟩
theorem rule_4f541893adba_24 (e : Evidence) :
    review check_4f541893adba_24 e = .unmet ↔ gap check_4f541893adba_24 e :=
  gap_iff check_4f541893adba_24 e
example : tests check_4f541893adba_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第三条（节选）　湿地保护应当遵循全面保护、科学修复、合理利用、持续发展的原则。
并列原则核对
-/
def check_b8f0e46ee953_3 : Rule := ⟨.principles, "湿地保护", "遵循", "全面保护", ["科学修复", "合理利用", "持续发展"]⟩
theorem rule_b8f0e46ee953_3 (e : Evidence) :
    review check_b8f0e46ee953_3 e = .unmet ↔ gap check_b8f0e46ee953_3 e :=
  gap_iff check_b8f0e46ee953_3 e
example : tests check_b8f0e46ee953_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十四条（节选）　在目录范围内的湿地中从事生产经营、观赏旅游、科学调查、研究观测、科普教育等活动，应当符合湿地保护规划，
规划方案核对
-/
def check_b8f0e46ee953_14 : Rule := ⟨.planning, "在目录范围内的湿地中从事生产经营、观赏旅游、科学调查、研究观测、科普教育等活动，", "符合", "湿地保护规划", []⟩
theorem rule_b8f0e46ee953_14 (e : Evidence) :
    review check_b8f0e46ee953_14 e = .unmet ↔ gap check_b8f0e46ee953_14 e :=
  gap_iff check_b8f0e46ee953_14 e
example : tests check_b8f0e46ee953_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十条（节选）　在炭河里遗址建设控制地带内进行农田水利、道路交通、建筑物、构筑物等工程建设，应当符合炭河里遗址保护总体规划，
规划方案核对
-/
def check_fe561022b93d_20 : Rule := ⟨.planning, "在炭河里遗址建设控制地带内进行农田水利、道路交通、建筑物、构筑物等工程建设，", "符合", "炭河里遗址保护总体规划", []⟩
theorem rule_fe561022b93d_20 (e : Evidence) :
    review check_fe561022b93d_20 e = .unmet ↔ gap check_fe561022b93d_20 e :=
  gap_iff check_fe561022b93d_20 e
example : tests check_fe561022b93d_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三十三条（节选）　储存、充装、运输、配送、使用燃气和从事燃气燃烧器具安装维修的单位和个人，应当遵守安全生产、消防等法律、法规和相关规范，
规定要求核对
-/
def check_a17f0c8551a5_33 : Rule := ⟨.provisions, "储存、充装、运输、配送、使用燃气和从事燃气燃烧器具安装维修的单位和个人，", "遵守", "安全生产、消防等法律、法规和相关规范", []⟩
theorem rule_a17f0c8551a5_33 (e : Evidence) :
    review check_a17f0c8551a5_33 e = .unmet ↔ gap check_a17f0c8551a5_33 e :=
  gap_iff check_a17f0c8551a5_33 e
example : tests check_a17f0c8551a5_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第十六条（节选）　企业应当遵守国家限制产品过度包装的规定，
规定要求核对
-/
def check_9a13eacbc090_16 : Rule := ⟨.provisions, "企业", "遵守", "国家限制产品过度包装的规定", []⟩
theorem rule_9a13eacbc090_16 (e : Evidence) :
    review check_9a13eacbc090_16 e = .unmet ↔ gap check_9a13eacbc090_16 e :=
  gap_iff check_9a13eacbc090_16 e
example : tests check_9a13eacbc090_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十一条（节选）　在本市开展自动驾驶汽车道路测试、示范应用活动，应当符合国家有关规定。
规定要求核对
-/
def check_4f34282a3343_21 : Rule := ⟨.provisions, "在本市开展自动驾驶汽车道路测试、示范应用活动，", "符合", "国家有关规定", []⟩
theorem rule_4f34282a3343_21 (e : Evidence) :
    review check_4f34282a3343_21 e = .unmet ↔ gap check_4f34282a3343_21 e :=
  gap_iff check_4f34282a3343_21 e
example : tests check_4f34282a3343_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第五条（节选）　蔬菜基地的管理应当遵循统一规划、合理布局、规范建设、占补平衡、严格监管的原则。
并列原则核对
-/
def check_3da03c6a3dc5_5 : Rule := ⟨.principles, "蔬菜基地的管理", "遵循", "统一规划", ["合理布局", "规范建设", "占补平衡", "严格监管"]⟩
theorem rule_3da03c6a3dc5_5 (e : Evidence) :
    review check_3da03c6a3dc5_5 e = .unmet ↔ gap check_3da03c6a3dc5_5 e :=
  gap_iff check_3da03c6a3dc5_5 e
example : tests check_3da03c6a3dc5_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第三条（节选）　行政执法监督应当遵循合法、公正、实事求是的原则。
并列原则核对
-/
def check_ad31adc68c0c_3 : Rule := ⟨.principles, "行政执法监督", "遵循", "合法", ["公正", "实事求是"]⟩
theorem rule_ad31adc68c0c_3 (e : Evidence) :
    review check_ad31adc68c0c_3 e = .unmet ↔ gap check_ad31adc68c0c_3 e :=
  gap_iff check_ad31adc68c0c_3 e
example : tests check_ad31adc68c0c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第三条（节选）　轨道交通应当遵循政府主导、统筹规划、优先发展、安全便捷、规范运营的原则。
并列原则核对
-/
def check_22e2bec29548_3 : Rule := ⟨.principles, "轨道交通", "遵循", "政府主导", ["统筹规划", "优先发展", "安全便捷", "规范运营"]⟩
theorem rule_22e2bec29548_3 (e : Evidence) :
    review check_22e2bec29548_3 e = .unmet ↔ gap check_22e2bec29548_3 e :=
  gap_iff check_22e2bec29548_3 e
example : tests check_22e2bec29548_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第二十二条（节选）　轨道交通工程建设应当符合有关法律、法规关于建设工程管理的规定。
规定要求核对
-/
def check_22e2bec29548_22 : Rule := ⟨.provisions, "轨道交通工程建设", "符合", "有关法律、法规关于建设工程管理的规定", []⟩
theorem rule_22e2bec29548_22 (e : Evidence) :
    review check_22e2bec29548_22 e = .unmet ↔ gap check_22e2bec29548_22 e :=
  gap_iff check_22e2bec29548_22 e
example : tests check_22e2bec29548_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第八条（节选）　120急救（指挥）中心的设置应当符合国家有关规定，
规定要求核对
-/
def check_83b81b3316f7_8 : Rule := ⟨.provisions, "120急救（指挥）中心的设置", "符合", "国家有关规定", []⟩
theorem rule_83b81b3316f7_8 (e : Evidence) :
    review check_83b81b3316f7_8 e = .unmet ↔ gap check_83b81b3316f7_8 e :=
  gap_iff check_83b81b3316f7_8 e
example : tests check_83b81b3316f7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十一条（节选）　120救护车及车载急救设施、卫星定位设备、通讯设备、监控设备、信息传输设备和标志图案等应当符合卫生行政主管部门有关规定。
规定要求核对
-/
def check_83b81b3316f7_11 : Rule := ⟨.provisions, "120救护车及车载急救设施、卫星定位设备、通讯设备、监控设备、信息传输设备和标志图案等", "符合", "卫生行政主管部门有关规定", []⟩
theorem rule_83b81b3316f7_11 (e : Evidence) :
    review check_83b81b3316f7_11 e = .unmet ↔ gap check_83b81b3316f7_11 e :=
  gap_iff check_83b81b3316f7_11 e
example : tests check_83b81b3316f7_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第十八条（节选）　在长沙铜官窑遗址建设控制地带内进行工程建设应当符合长沙铜官窑遗址保护总体规划，
规划方案核对
-/
def check_ccf8c61819f7_18 : Rule := ⟨.planning, "在长沙铜官窑遗址建设控制地带内进行工程建设", "符合", "长沙铜官窑遗址保护总体规划", []⟩
theorem rule_ccf8c61819f7_18 (e : Evidence) :
    review check_ccf8c61819f7_18 e = .unmet ↔ gap check_ccf8c61819f7_18 e :=
  gap_iff check_ccf8c61819f7_18 e
example : tests check_ccf8c61819f7_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
