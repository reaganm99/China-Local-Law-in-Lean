import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第六条（节选）　村民委员会在县级人民政府交通运输主管部门和乡级人民政府的指导下，按照村民自愿、民主决策原则，
并列原则分项复核
-/
def check_d40ee9839b61_6 : Rule :=
  ⟨"村民委员会在县级人民政府交通运输主管部门和乡级人民政府的指导下，", "按照", "村民自愿", "民主决策", []⟩
theorem rule_d40ee9839b61_6 (e : Evidence) :
    review check_d40ee9839b61_6 e = .met ↔ confirmed check_d40ee9839b61_6 e :=
  met_iff check_d40ee9839b61_6 e
example : tests check_d40ee9839b61_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第三条（节选）　传统村落保护传承利用应当坚持政府引导、部门协同、村（居）民主体、社会参与，遵循规划先行、系统保护、合理利用、活态传承的原则。
多项原则分项复核
-/
def check_a313fc5eb6e1_3 : Rule :=
  ⟨"传统村落保护传承利用应当坚持政府引导、部门协同、村（居）民主体、社会参与，", "遵循", "规划先行", "系统保护", ["合理利用", "活态传承"]⟩
theorem rule_a313fc5eb6e1_3 (e : Evidence) :
    review check_a313fc5eb6e1_3 e = .met ↔ confirmed check_a313fc5eb6e1_3 e :=
  met_iff check_a313fc5eb6e1_3 e
example : tests check_a313fc5eb6e1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第二条（节选）　促进学生心理健康应当全面贯彻党的教育方针，坚持教育必须为社会主义现代化建设服务、为人民服务，必须与生产劳动和社会实践相结合，遵循全面发展、以人为本、健康第一、提升能力、系统治理的原则。
多项原则分项复核
-/
def check_f33475c3527e_2 : Rule :=
  ⟨"促进学生心理健康应当全面贯彻党的教育方针，坚持教育必须为社会主义现代化建设服务、为人民服务，必须与生产劳动和社会实践相结合，", "遵循", "全面发展", "以人为本", ["健康第一", "提升能力", "系统治理"]⟩
theorem rule_f33475c3527e_2 (e : Evidence) :
    review check_f33475c3527e_2 e = .met ↔ confirmed check_f33475c3527e_2 e :=
  met_iff check_f33475c3527e_2 e
example : tests check_f33475c3527e_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三十五条（节选）　执法检查应当根据需要，按照精干、效能的原则，
并列原则分项复核
-/
def check_937e2cef25da_35 : Rule :=
  ⟨"执法检查应当根据需要，", "按照", "精干", "效能", []⟩
theorem rule_937e2cef25da_35 (e : Evidence) :
    review check_937e2cef25da_35 e = .met ↔ confirmed check_937e2cef25da_35 e :=
  met_iff check_937e2cef25da_35 e
example : tests check_937e2cef25da_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第四条（节选）　地质环境保护坚持预防为主、保护优先、科学规划、合理利用、损害担责的原则。
多项原则分项复核
-/
def check_d18d4c4b1a83_4 : Rule :=
  ⟨"地质环境保护", "坚持", "预防为主", "保护优先", ["科学规划", "合理利用", "损害担责"]⟩
theorem rule_d18d4c4b1a83_4 (e : Evidence) :
    review check_d18d4c4b1a83_4 e = .met ↔ confirmed check_d18d4c4b1a83_4 e :=
  met_iff check_d18d4c4b1a83_4 e
example : tests check_d18d4c4b1a83_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第四条（节选）　城市综合管理坚持以人为本、依法治理、源头治理、权责一致、协调创新的原则。
多项原则分项复核
-/
def check_c80f74b9c063_4 : Rule :=
  ⟨"城市综合管理", "坚持", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_c80f74b9c063_4 (e : Evidence) :
    review check_c80f74b9c063_4 e = .met ↔ confirmed check_c80f74b9c063_4 e :=
  met_iff check_c80f74b9c063_4 e
example : tests check_c80f74b9c063_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第四十五条（节选）　解决本条例实施以前已建大中型水库移民的生产生活困难问题所需的经费，按照谁受益、谁承担的原则，
并列原则分项复核
-/
def check_154248f7cd84_45 : Rule :=
  ⟨"解决本条例实施以前已建大中型水库移民的生产生活困难问题所需的经费，", "按照", "谁受益", "谁承担", []⟩
theorem rule_154248f7cd84_45 (e : Evidence) :
    review check_154248f7cd84_45 e = .met ↔ confirmed check_154248f7cd84_45 e :=
  met_iff check_154248f7cd84_45 e
example : tests check_154248f7cd84_45 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第三条（节选）　工会劳动法律监督遵循依法规范、客观公正、依靠职工、注重预防的原则。
多项原则分项复核
-/
def check_e849a244c811_3 : Rule :=
  ⟨"工会劳动法律监督", "遵循", "依法规范", "客观公正", ["依靠职工", "注重预防"]⟩
theorem rule_e849a244c811_3 (e : Evidence) :
    review check_e849a244c811_3 e = .met ↔ confirmed check_e849a244c811_3 e :=
  met_iff check_e849a244c811_3 e
example : tests check_e849a244c811_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第三条（节选）　开发区建设应当完整、准确、全面贯彻新发展理念，遵循市场化、规范化、高效化原则，
多项原则分项复核
-/
def check_119c4f63454a_3 : Rule :=
  ⟨"开发区建设应当完整、准确、全面贯彻新发展理念，", "遵循", "市场化", "规范化", ["高效化"]⟩
theorem rule_119c4f63454a_3 (e : Evidence) :
    review check_119c4f63454a_3 e = .met ↔ confirmed check_119c4f63454a_3 e :=
  met_iff check_119c4f63454a_3 e
example : tests check_119c4f63454a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第三条（节选）　扶持革命老区发展坚持科学统筹、突出重点、优先安排、综合扶持、注重实效的原则。
多项原则分项复核
-/
def check_6e03cfe2ca23_3 : Rule :=
  ⟨"扶持革命老区发展", "坚持", "科学统筹", "突出重点", ["优先安排", "综合扶持", "注重实效"]⟩
theorem rule_6e03cfe2ca23_3 (e : Evidence) :
    review check_6e03cfe2ca23_3 e = .met ↔ confirmed check_6e03cfe2ca23_3 e :=
  met_iff check_6e03cfe2ca23_3 e
example : tests check_6e03cfe2ca23_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第七条（节选）　自然人、法人和非法人组织依法享有数据持有、使用、经营等数据权益，坚持谁投入、谁贡献、谁受益的原则，
多项原则分项复核
-/
def check_466adab482f1_7 : Rule :=
  ⟨"自然人、法人和非法人组织依法享有数据持有、使用、经营等数据权益，", "坚持", "谁投入", "谁贡献", ["谁受益"]⟩
theorem rule_466adab482f1_7 (e : Evidence) :
    review check_466adab482f1_7 e = .met ↔ confirmed check_466adab482f1_7 e :=
  met_iff check_466adab482f1_7 e
example : tests check_466adab482f1_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第五条（节选）　市场调节价由经营者按照公平、合法和诚实信用的原则，
并列原则分项复核
-/
def check_5b96e9738f0e_5 : Rule :=
  ⟨"市场调节价由经营者", "按照", "公平", "合法和诚实信用", []⟩
theorem rule_5b96e9738f0e_5 (e : Evidence) :
    review check_5b96e9738f0e_5 e = .met ↔ confirmed check_5b96e9738f0e_5 e :=
  met_iff check_5b96e9738f0e_5 e
example : tests check_5b96e9738f0e_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第三条（节选）　森林公园管理实行科学规划、严格保护、合理利用、可持续发展的原则。
多项原则分项复核
-/
def check_38973eedc423_3 : Rule :=
  ⟨"森林公园管理", "实行", "科学规划", "严格保护", ["合理利用", "可持续发展"]⟩
theorem rule_38973eedc423_3 (e : Evidence) :
    review check_38973eedc423_3 e = .met ↔ confirmed check_38973eedc423_3 e :=
  met_iff check_38973eedc423_3 e
example : tests check_38973eedc423_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十八条（节选）　为网络交易提供信用评价服务的经营者，应当坚持中立、公正、客观原则，
多项原则分项复核
-/
def check_9719d3949c56_38 : Rule :=
  ⟨"为网络交易提供信用评价服务的经营者，应当", "坚持", "中立", "公正", ["客观"]⟩
theorem rule_9719d3949c56_38 (e : Evidence) :
    review check_9719d3949c56_38 e = .met ↔ confirmed check_9719d3949c56_38 e :=
  met_iff check_9719d3949c56_38 e
example : tests check_9719d3949c56_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第三条（节选）　湘江保护遵循保护优先、统筹规划、综合治理、合理利用的原则；
多项原则分项复核
-/
def check_e44140fc931c_3 : Rule :=
  ⟨"湘江保护", "遵循", "保护优先", "统筹规划", ["综合治理", "合理利用"]⟩
theorem rule_e44140fc931c_3 (e : Evidence) :
    review check_e44140fc931c_3 e = .met ↔ confirmed check_e44140fc931c_3 e :=
  met_iff check_e44140fc931c_3 e
example : tests check_e44140fc931c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第三条（节选）　社会保险基金监管坚持安全规范、防惩并举、公正公开、社会共治的原则。
多项原则分项复核
-/
def check_6201debd981a_3 : Rule :=
  ⟨"社会保险基金监管", "坚持", "安全规范", "防惩并举", ["公正公开", "社会共治"]⟩
theorem rule_6201debd981a_3 (e : Evidence) :
    review check_6201debd981a_3 e = .met ↔ confirmed check_6201debd981a_3 e :=
  met_iff check_6201debd981a_3 e
example : tests check_6201debd981a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第二条（节选）　社会科学普及工作坚持中国共产党领导、政府主导、社会支持、资源共享的原则。
多项原则分项复核
-/
def check_2944a0f4e6bb_2 : Rule :=
  ⟨"社会科学普及工作", "坚持", "中国共产党领导", "政府主导", ["社会支持", "资源共享"]⟩
theorem rule_2944a0f4e6bb_2 (e : Evidence) :
    review check_2944a0f4e6bb_2 e = .met ↔ confirmed check_2944a0f4e6bb_2 e :=
  met_iff check_2944a0f4e6bb_2 e
example : tests check_2944a0f4e6bb_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第四条（节选）　红色资源的保护和利用，必须坚持中国共产党的领导，坚持历史唯物主义，遵循尊重史实、严格保护、合理利用、永续传承的原则。
多项原则分项复核
-/
def check_01b09441d620_4 : Rule :=
  ⟨"红色资源的保护和利用，必须坚持中国共产党的领导，坚持历史唯物主义，", "遵循", "尊重史实", "严格保护", ["合理利用", "永续传承"]⟩
theorem rule_01b09441d620_4 (e : Evidence) :
    review check_01b09441d620_4 e = .met ↔ confirmed check_01b09441d620_4 e :=
  met_iff check_01b09441d620_4 e
example : tests check_01b09441d620_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第三条（节选）　耕地质量管理坚持科学规划、合理利用、用养结合、综合治理的原则。
多项原则分项复核
-/
def check_76716ab7445e_3 : Rule :=
  ⟨"耕地质量管理", "坚持", "科学规划", "合理利用", ["用养结合", "综合治理"]⟩
theorem rule_76716ab7445e_3 (e : Evidence) :
    review check_76716ab7445e_3 e = .met ↔ confirmed check_76716ab7445e_3 e :=
  met_iff check_76716ab7445e_3 e
example : tests check_76716ab7445e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第四条（节选）　行政事业性收费实行统一领导、国家和省两级审批、分级管理、社会监督的原则。
多项原则分项复核
-/
def check_0e36a742b807_4 : Rule :=
  ⟨"行政事业性收费", "实行", "统一领导", "国家和省两级审批", ["分级管理", "社会监督"]⟩
theorem rule_0e36a742b807_4 (e : Evidence) :
    review check_0e36a742b807_4 e = .met ↔ confirmed check_0e36a742b807_4 e :=
  met_iff check_0e36a742b807_4 e
example : tests check_0e36a742b807_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第三条（节选）　绿心保护遵循科学规划、严格保护、生态优先、绿色发展的原则。
多项原则分项复核
-/
def check_a82c2c0dc2e1_3 : Rule :=
  ⟨"绿心保护", "遵循", "科学规划", "严格保护", ["生态优先", "绿色发展"]⟩
theorem rule_a82c2c0dc2e1_3 (e : Evidence) :
    review check_a82c2c0dc2e1_3 e = .met ↔ confirmed check_a82c2c0dc2e1_3 e :=
  met_iff check_a82c2c0dc2e1_3 e
example : tests check_a82c2c0dc2e1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十条（节选）　罚没收入管理坚持罚款决定与罚款收缴相分离、罚没收入与经费保障相分离原则。
并列原则分项复核
-/
def check_a3755dbfc8d0_10 : Rule :=
  ⟨"罚没收入管理", "坚持", "罚款决定与罚款收缴相分离", "罚没收入与经费保障相分离", []⟩
theorem rule_a3755dbfc8d0_10 (e : Evidence) :
    review check_a3755dbfc8d0_10 e = .met ↔ confirmed check_a3755dbfc8d0_10 e :=
  met_iff check_a3755dbfc8d0_10 e
example : tests check_a3755dbfc8d0_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第三条（节选）　韶山风景名胜区的保护、建设和管理，应当突出韶山风景名胜资源的自然风貌和文化内涵，突出革命纪念地和爱国主义教育基地的特色，遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_0810c7e216df_3 : Rule :=
  ⟨"韶山风景名胜区的保护、建设和管理，应当突出韶山风景名胜资源的自然风貌和文化内涵，突出革命纪念地和爱国主义教育基地的特色，", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_0810c7e216df_3 (e : Evidence) :
    review check_0810c7e216df_3 e = .met ↔ confirmed check_0810c7e216df_3 e :=
  met_iff check_0810c7e216df_3 e
example : tests check_0810c7e216df_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三条（节选）　风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_5c502569772d_3 : Rule :=
  ⟨"风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_5c502569772d_3 (e : Evidence) :
    review check_5c502569772d_3 e = .met ↔ confirmed check_5c502569772d_3 e :=
  met_iff check_5c502569772d_3 e
example : tests check_5c502569772d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
