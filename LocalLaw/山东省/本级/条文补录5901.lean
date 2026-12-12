import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第七条（节选）　本省按照统筹管理、分级负责的原则，
并列原则分项复核
-/
def check_4568229a5cfb_7 : Rule :=
  ⟨"本省", "按照", "统筹管理", "分级负责", []⟩
theorem rule_4568229a5cfb_7 (e : Evidence) :
    review check_4568229a5cfb_7 e = .met ↔ confirmed check_4568229a5cfb_7 e :=
  met_iff check_4568229a5cfb_7 e
example : tests check_4568229a5cfb_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第五条（节选）　开展继续教育应当以科学的理论为指导，遵循按需施教、学以致用、讲求实效和保证质量的原则。
多项原则分项复核
-/
def check_b2caf5d37421_5 : Rule :=
  ⟨"开展继续教育应当以科学的理论为指导，", "遵循", "按需施教", "学以致用", ["讲求实效和保证质量"]⟩
theorem rule_b2caf5d37421_5 (e : Evidence) :
    review check_b2caf5d37421_5 e = .met ↔ confirmed check_b2caf5d37421_5 e :=
  met_iff check_b2caf5d37421_5 e
example : tests check_b2caf5d37421_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第三条（节选）　东平湖生态保护和高质量发展应当遵循防洪为主、保障供水、生态优先、绿色发展、科学利用的原则，
多项原则分项复核
-/
def check_600ca6f4045e_3 : Rule :=
  ⟨"东平湖生态保护和高质量发展应当", "遵循", "防洪为主", "保障供水", ["生态优先", "绿色发展", "科学利用"]⟩
theorem rule_600ca6f4045e_3 (e : Evidence) :
    review check_600ca6f4045e_3 e = .met ↔ confirmed check_600ca6f4045e_3 e :=
  met_iff check_600ca6f4045e_3 e
example : tests check_600ca6f4045e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第三条（节选）　人工影响天气工作应当坚持以人为本，遵循政府主导、统筹协调、科技引领、安全规范的原则。
多项原则分项复核
-/
def check_15bfaf706842_3 : Rule :=
  ⟨"人工影响天气工作应当坚持以人为本，", "遵循", "政府主导", "统筹协调", ["科技引领", "安全规范"]⟩
theorem rule_15bfaf706842_3 (e : Evidence) :
    review check_15bfaf706842_3 e = .met ↔ confirmed check_15bfaf706842_3 e :=
  met_iff check_15bfaf706842_3 e
example : tests check_15bfaf706842_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二条（节选）　常务委员会议事坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，遵循集体行使职权、集体决定问题的原则，
并列原则分项复核
-/
def check_0328901fc30f_2 : Rule :=
  ⟨"常务委员会议事坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，", "遵循", "集体行使职权", "集体决定问题", []⟩
theorem rule_0328901fc30f_2 (e : Evidence) :
    review check_0328901fc30f_2 e = .met ↔ confirmed check_0328901fc30f_2 e :=
  met_iff check_0328901fc30f_2 e
example : tests check_0328901fc30f_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_6c39065599ce_3 : Rule :=
  ⟨"优化营商环境应当", "遵循", "市场化", "法治化", ["国际化"]⟩
theorem rule_6c39065599ce_3 (e : Evidence) :
    review check_6c39065599ce_3 e = .met ↔ confirmed check_6c39065599ce_3 e :=
  met_iff check_6c39065599ce_3 e
example : tests check_6c39065599ce_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三条（节选）　促进科技成果转化活动应当尊重科技创新和市场规律，发挥企业的主体作用，体现知识价值分配导向，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_e048484a5eee_3 : Rule :=
  ⟨"促进科技成果转化活动应当尊重科技创新和市场规律，发挥企业的主体作用，体现知识价值分配导向，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_e048484a5eee_3 (e : Evidence) :
    review check_e048484a5eee_3 e = .met ↔ confirmed check_e048484a5eee_3 e :=
  met_iff check_e048484a5eee_3 e
example : tests check_e048484a5eee_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第三条（节选）　全民健身坚持以公民健康为中心，普及健身知识，弘扬健康理念，遵循政府保障推动、社会共建共享的原则。
并列原则分项复核
-/
def check_e295a5e49ce0_3 : Rule :=
  ⟨"全民健身坚持以公民健康为中心，普及健身知识，弘扬健康理念，", "遵循", "政府保障推动", "社会共建共享", []⟩
theorem rule_e295a5e49ce0_3 (e : Evidence) :
    review check_e295a5e49ce0_3 e = .met ↔ confirmed check_e295a5e49ce0_3 e :=
  met_iff check_e295a5e49ce0_3 e
example : tests check_e295a5e49ce0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第三条（节选）　公共法律服务应当坚持中国共产党的领导，遵循公共性、均等性、便利性的原则，
多项原则分项复核
-/
def check_ff516fa19743_3 : Rule :=
  ⟨"公共法律服务应当坚持中国共产党的领导，", "遵循", "公共性", "均等性", ["便利性"]⟩
theorem rule_ff516fa19743_3 (e : Evidence) :
    review check_ff516fa19743_3 e = .met ↔ confirmed check_ff516fa19743_3 e :=
  met_iff check_ff516fa19743_3 e
example : tests check_ff516fa19743_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第三条（节选）　农业机械化促进工作，应当按照因地制宜、经济高效、节能环保、保障安全的原则，
多项原则分项复核
-/
def check_5717aae8232a_3 : Rule :=
  ⟨"农业机械化促进工作，应当", "按照", "因地制宜", "经济高效", ["节能环保", "保障安全"]⟩
theorem rule_5717aae8232a_3 (e : Evidence) :
    review check_5717aae8232a_3 e = .met ↔ confirmed check_5717aae8232a_3 e :=
  met_iff check_5717aae8232a_3 e
example : tests check_5717aae8232a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十一条（节选）　农村公路建设应当坚持严格保护耕地、节约用地的原则，
并列原则分项复核
-/
def check_c8ff79c0c7bf_11 : Rule :=
  ⟨"农村公路建设应当", "坚持", "严格保护耕地", "节约用地", []⟩
theorem rule_c8ff79c0c7bf_11 (e : Evidence) :
    review check_c8ff79c0c7bf_11 e = .met ↔ confirmed check_c8ff79c0c7bf_11 e :=
  met_iff check_c8ff79c0c7bf_11 e
example : tests check_c8ff79c0c7bf_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第六条（节选）　农村集体资产管理实行民主、公开、公正的原则。
多项原则分项复核
-/
def check_d4b877a29718_6 : Rule :=
  ⟨"农村集体资产管理", "实行", "民主", "公开", ["公正"]⟩
theorem rule_d4b877a29718_6 (e : Evidence) :
    review check_d4b877a29718_6 e = .met ↔ confirmed check_d4b877a29718_6 e :=
  met_iff check_d4b877a29718_6 e
example : tests check_d4b877a29718_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十条（节选）　台儿庄古城的建筑物或者构筑物、道路、水系和其他设施，确需维修、改造的，由有关单位和个人遵循原材料、原工艺、原地工匠的原则，
多项原则分项复核
-/
def check_8da92f8a6530_10 : Rule :=
  ⟨"台儿庄古城的建筑物或者构筑物、道路、水系和其他设施，确需维修、改造的，由有关单位和个人", "遵循", "原材料", "原工艺", ["原地工匠"]⟩
theorem rule_8da92f8a6530_10 (e : Evidence) :
    review check_8da92f8a6530_10 e = .met ↔ confirmed check_8da92f8a6530_10 e :=
  met_iff check_8da92f8a6530_10 e
example : tests check_8da92f8a6530_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第四条（节选）　设立司法鉴定机构遵循统筹规划、合理布局、优化结构、有序发展的原则。
多项原则分项复核
-/
def check_980f8451f170_4 : Rule :=
  ⟨"设立司法鉴定机构", "遵循", "统筹规划", "合理布局", ["优化结构", "有序发展"]⟩
theorem rule_980f8451f170_4 (e : Evidence) :
    review check_980f8451f170_4 e = .met ↔ confirmed check_980f8451f170_4 e :=
  met_iff check_980f8451f170_4 e
example : tests check_980f8451f170_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三条（节选）　固体废物污染防治应当坚持预防为主、防治结合、分类管理、污染担责，遵循减量化、资源化、无害化的原则。
多项原则分项复核
-/
def check_0655d78b77ae_3 : Rule :=
  ⟨"固体废物污染防治应当坚持预防为主、防治结合、分类管理、污染担责，", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_0655d78b77ae_3 (e : Evidence) :
    review check_0655d78b77ae_3 e = .met ↔ confirmed check_0655d78b77ae_3 e :=
  met_iff check_0655d78b77ae_3 e
example : tests check_0655d78b77ae_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十一条（节选）　国有林场之间可以本着自愿互利、共同发展的原则，
并列原则分项复核
-/
def check_da28f18c756f_21 : Rule :=
  ⟨"国有林场之间可以", "本着", "自愿互利", "共同发展", []⟩
theorem rule_da28f18c756f_21 (e : Evidence) :
    review check_da28f18c756f_21 e = .met ↔ confirmed check_da28f18c756f_21 e :=
  met_iff check_da28f18c756f_21 e
example : tests check_da28f18c756f_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第三条（节选）　地方金融工作应当坚持促进发展与防范风险相结合，遵循积极稳妥、安全审慎的原则，
并列原则分项复核
-/
def check_071ecaa0feff_3 : Rule :=
  ⟨"地方金融工作应当坚持促进发展与防范风险相结合，", "遵循", "积极稳妥", "安全审慎", []⟩
theorem rule_071ecaa0feff_3 (e : Evidence) :
    review check_071ecaa0feff_3 e = .met ↔ confirmed check_071ecaa0feff_3 e :=
  met_iff check_071ecaa0feff_3 e
example : tests check_071ecaa0feff_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第十三条（节选）　农民专业合作社开展信用互助业务，应当坚持社员制、封闭性原则，
并列原则分项复核
-/
def check_071ecaa0feff_13 : Rule :=
  ⟨"农民专业合作社开展信用互助业务，应当", "坚持", "社员制", "封闭性", []⟩
theorem rule_071ecaa0feff_13 (e : Evidence) :
    review check_071ecaa0feff_13 e = .met ↔ confirmed check_071ecaa0feff_13 e :=
  met_iff check_071ecaa0feff_13 e
example : tests check_071ecaa0feff_13 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三条（节选）　学校安全工作坚持以人为本、预防为主，遵循政府负责、社会协同、属地管理、综合治理的原则。
多项原则分项复核
-/
def check_a9a199b748f7_3 : Rule :=
  ⟨"学校安全工作坚持以人为本、预防为主，", "遵循", "政府负责", "社会协同", ["属地管理", "综合治理"]⟩
theorem rule_a9a199b748f7_3 (e : Evidence) :
    review check_a9a199b748f7_3 e = .met ↔ confirmed check_a9a199b748f7_3 e :=
  met_iff check_a9a199b748f7_3 e
example : tests check_a9a199b748f7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_7c497a7af6eb_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_7c497a7af6eb_4 (e : Evidence) :
    review check_7c497a7af6eb_4 e = .met ↔ confirmed check_7c497a7af6eb_4 e :=
  met_iff check_7c497a7af6eb_4 e
example : tests check_7c497a7af6eb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三条（节选）　道路交通安全工作坚持以人为本，遵循科学规划、依法管理、高效便民的原则，
多项原则分项复核
-/
def check_f8d99323e4e3_3 : Rule :=
  ⟨"道路交通安全工作坚持以人为本，", "遵循", "科学规划", "依法管理", ["高效便民"]⟩
theorem rule_f8d99323e4e3_3 (e : Evidence) :
    review check_f8d99323e4e3_3 e = .met ↔ confirmed check_f8d99323e4e3_3 e :=
  met_iff check_f8d99323e4e3_3 e
example : tests check_f8d99323e4e3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第三十一条（节选）　对河道、湖泊范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，
并列原则分项复核
-/
def check_765f52c60101_31 : Rule :=
  ⟨"对河道、湖泊范围内阻碍行洪的障碍物，", "按照", "谁设障", "谁清除", []⟩
theorem rule_765f52c60101_31 (e : Evidence) :
    review check_765f52c60101_31 e = .met ↔ confirmed check_765f52c60101_31 e :=
  met_iff check_765f52c60101_31 e
example : tests check_765f52c60101_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第三条（节选）　工会劳动法律监督遵循依法规范、客观公正、依靠职工、尊重权益、协调配合、注重预防的原则。
多项原则分项复核
-/
def check_6d6846166020_3 : Rule :=
  ⟨"工会劳动法律监督", "遵循", "依法规范", "客观公正", ["依靠职工", "尊重权益", "协调配合", "注重预防"]⟩
theorem rule_6d6846166020_3 (e : Evidence) :
    review check_6d6846166020_3 e = .met ↔ confirmed check_6d6846166020_3 e :=
  met_iff check_6d6846166020_3 e
example : tests check_6d6846166020_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第三条（节选）　开发区工作应当坚持中国共产党的全面领导，贯彻新发展理念，坚持规划引领、市场主导、产业集聚、绿色低碳的原则，
多项原则分项复核
-/
def check_18d6218f977b_3 : Rule :=
  ⟨"开发区工作应当坚持中国共产党的全面领导，贯彻新发展理念，", "坚持", "规划引领", "市场主导", ["产业集聚", "绿色低碳"]⟩
theorem rule_18d6218f977b_3 (e : Evidence) :
    review check_18d6218f977b_3 e = .met ↔ confirmed check_18d6218f977b_3 e :=
  met_iff check_18d6218f977b_3 e
example : tests check_18d6218f977b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第六条（节选）　开发区管理机构应当根据工作需要，按照精简、统一、高效的原则，
多项原则分项复核
-/
def check_18d6218f977b_6 : Rule :=
  ⟨"开发区管理机构应当根据工作需要，", "按照", "精简", "统一", ["高效"]⟩
theorem rule_18d6218f977b_6 (e : Evidence) :
    review check_18d6218f977b_6 e = .met ↔ confirmed check_18d6218f977b_6 e :=
  met_iff check_18d6218f977b_6 e
example : tests check_18d6218f977b_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三条（节选）　开展慈善活动应当依法进行，遵循自愿、诚信、非营利的原则，
多项原则分项复核
-/
def check_5f75e283cdf8_3 : Rule :=
  ⟨"开展慈善活动应当依法进行，", "遵循", "自愿", "诚信", ["非营利"]⟩
theorem rule_5f75e283cdf8_3 (e : Evidence) :
    review check_5f75e283cdf8_3 e = .met ↔ confirmed check_5f75e283cdf8_3 e :=
  met_iff check_5f75e283cdf8_3 e
example : tests check_5f75e283cdf8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第四条（节选）　教育督导应当依法进行，坚持实事求是、客观公正的原则。
并列原则分项复核
-/
def check_f565d27448f3_4 : Rule :=
  ⟨"教育督导应当依法进行，", "坚持", "实事求是", "客观公正", []⟩
theorem rule_f565d27448f3_4 (e : Evidence) :
    review check_f565d27448f3_4 e = .met ↔ confirmed check_f565d27448f3_4 e :=
  met_iff check_f565d27448f3_4 e
example : tests check_f565d27448f3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三条（节选）　无线电管理工作应当坚持统一领导、分工管理，遵循保护资源、保障安全、科学管理、促进发展的原则。
多项原则分项复核
-/
def check_64bbfdf49564_3 : Rule :=
  ⟨"无线电管理工作应当坚持统一领导、分工管理，", "遵循", "保护资源", "保障安全", ["科学管理", "促进发展"]⟩
theorem rule_64bbfdf49564_3 (e : Evidence) :
    review check_64bbfdf49564_3 e = .met ↔ confirmed check_64bbfdf49564_3 e :=
  met_iff check_64bbfdf49564_3 e
example : tests check_64bbfdf49564_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第三条（节选）　机动车排气污染防治应当坚持预防为主、防治结合的原则，
并列原则分项复核
-/
def check_8020718a9deb_3 : Rule :=
  ⟨"机动车排气污染防治应当", "坚持", "预防为主", "防治结合", []⟩
theorem rule_8020718a9deb_3 (e : Evidence) :
    review check_8020718a9deb_3 e = .met ↔ confirmed check_8020718a9deb_3 e :=
  met_iff check_8020718a9deb_3 e
example : tests check_8020718a9deb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三条（节选）　本省落实国家促进民营经济持续、健康、高质量发展的重大方针政策，依法鼓励、支持、引导民营经济发展，坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_84990a8038d7_3 : Rule :=
  ⟨"本省落实国家促进民营经济持续、健康、高质量发展的重大方针政策，依法鼓励、支持、引导民营经济发展，", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_84990a8038d7_3 (e : Evidence) :
    review check_84990a8038d7_3 e = .met ↔ confirmed check_84990a8038d7_3 e :=
  met_iff check_84990a8038d7_3 e
example : tests check_84990a8038d7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，坚持政府主导、谁开发利用水土资源谁负责保护、谁造成水土流失谁负责治理和补偿的原则。
多项原则分项复核
-/
def check_30cb59a90895_3 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，", "坚持", "政府主导", "谁开发利用水土资源谁负责保护", ["谁造成水土流失谁负责治理和补偿"]⟩
theorem rule_30cb59a90895_3 (e : Evidence) :
    review check_30cb59a90895_3 e = .met ↔ confirmed check_30cb59a90895_3 e :=
  met_iff check_30cb59a90895_3 e
example : tests check_30cb59a90895_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三条（节选）　开发、利用、节约和保护水资源，应当坚持以水定城、以水定地、以水定人、以水定产，遵循全面规划、节水优先、严格保护、统筹兼顾的原则。
多项原则分项复核
-/
def check_c2914e3a6f34_3 : Rule :=
  ⟨"开发、利用、节约和保护水资源，应当坚持以水定城、以水定地、以水定人、以水定产，", "遵循", "全面规划", "节水优先", ["严格保护", "统筹兼顾"]⟩
theorem rule_c2914e3a6f34_3 (e : Evidence) :
    review check_c2914e3a6f34_3 e = .met ↔ confirmed check_c2914e3a6f34_3 e :=
  met_iff check_c2914e3a6f34_3 e
example : tests check_c2914e3a6f34_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十一条（节选）　湖泊利用应当符合湖泊保护方案的要求，遵循科学、合理、适度、有序的原则。
多项原则分项复核
-/
def check_b88a6d440bb4_21 : Rule :=
  ⟨"湖泊利用应当符合湖泊保护方案的要求，", "遵循", "科学", "合理", ["适度", "有序"]⟩
theorem rule_b88a6d440bb4_21 (e : Evidence) :
    review check_b88a6d440bb4_21 e = .met ↔ confirmed check_b88a6d440bb4_21 e :=
  met_iff check_b88a6d440bb4_21 e
example : tests check_b88a6d440bb4_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第四条（节选）　对预算的审查监督，遵循真实、合法、效益和具有预测性的原则。
多项原则分项复核
-/
def check_effea198ecce_4 : Rule :=
  ⟨"对预算的审查监督，", "遵循", "真实", "合法", ["效益和具有预测性"]⟩
theorem rule_effea198ecce_4 (e : Evidence) :
    review check_effea198ecce_4 e = .met ↔ confirmed check_effea198ecce_4 e :=
  met_iff check_effea198ecce_4 e
example : tests check_effea198ecce_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第四条（节选）　管道保护工作应当遵循安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_f8adb0b432aa_4 : Rule :=
  ⟨"管道保护工作应当", "遵循", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_f8adb0b432aa_4 (e : Evidence) :
    review check_f8adb0b432aa_4 e = .met ↔ confirmed check_f8adb0b432aa_4 e :=
  met_iff check_f8adb0b432aa_4 e
example : tests check_f8adb0b432aa_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第三条（节选）　突发事件应急保障工作应当坚持综合协调、分类管理、分级负责和属地管理为主的原则，
多项原则分项复核
-/
def check_b3e14f148fa0_3 : Rule :=
  ⟨"突发事件应急保障工作应当", "坚持", "综合协调", "分类管理", ["分级负责和属地管理为主"]⟩
theorem rule_b3e14f148fa0_3 (e : Evidence) :
    review check_b3e14f148fa0_3 e = .met ↔ confirmed check_b3e14f148fa0_3 e :=
  met_iff check_b3e14f148fa0_3 e
example : tests check_b3e14f148fa0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第三条（节选）　红色文化的保护传承，必须坚持中国共产党的领导，坚持科学保护、规范管理、合理利用、强化教育、永续传承的原则，
多项原则分项复核
-/
def check_da4d6a09815e_3 : Rule :=
  ⟨"红色文化的保护传承，必须坚持中国共产党的领导，", "坚持", "科学保护", "规范管理", ["合理利用", "强化教育", "永续传承"]⟩
theorem rule_da4d6a09815e_3 (e : Evidence) :
    review check_da4d6a09815e_3 e = .met ↔ confirmed check_da4d6a09815e_3 e :=
  met_iff check_da4d6a09815e_3 e
example : tests check_da4d6a09815e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第三条（节选）　职业病防治工作实行预防为主的方针，遵循防治结合、综合治理的原则。
并列原则分项复核
-/
def check_35c975c35eb8_3 : Rule :=
  ⟨"职业病防治工作实行预防为主的方针，", "遵循", "防治结合", "综合治理", []⟩
theorem rule_35c975c35eb8_3 (e : Evidence) :
    review check_35c975c35eb8_3 e = .met ↔ confirmed check_35c975c35eb8_3 e :=
  met_iff check_35c975c35eb8_3 e
example : tests check_35c975c35eb8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二十九条（节选）　其中，工程运行维护支出遵循合理、高效的原则，
并列原则分项复核
-/
def check_9575b7730ced_29 : Rule :=
  ⟨"其中，工程运行维护支出", "遵循", "合理", "高效", []⟩
theorem rule_9575b7730ced_29 (e : Evidence) :
    review check_9575b7730ced_29 e = .met ↔ confirmed check_9575b7730ced_29 e :=
  met_iff check_9575b7730ced_29 e
example : tests check_9575b7730ced_29 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第三条（节选）　行政执法监督应当坚持宪法确定的基本准则，遵循合法公正、程序正当、违法必纠的原则，
多项原则分项复核
-/
def check_127d0f78f220_3 : Rule :=
  ⟨"行政执法监督应当坚持宪法确定的基本准则，", "遵循", "合法公正", "程序正当", ["违法必纠"]⟩
theorem rule_127d0f78f220_3 (e : Evidence) :
    review check_127d0f78f220_3 e = .met ↔ confirmed check_127d0f78f220_3 e :=
  met_iff check_127d0f78f220_3 e
example : tests check_127d0f78f220_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第三条（节选）　从事计量活动，应当遵守职业道德，遵循科学规范、诚实信用、守法经营的原则，
多项原则分项复核
-/
def check_aa7b921a7565_3 : Rule :=
  ⟨"从事计量活动，应当遵守职业道德，", "遵循", "科学规范", "诚实信用", ["守法经营"]⟩
theorem rule_aa7b921a7565_3 (e : Evidence) :
    review check_aa7b921a7565_3 e = .met ↔ confirmed check_aa7b921a7565_3 e :=
  met_iff check_aa7b921a7565_3 e
example : tests check_aa7b921a7565_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三条（节选）　铁路安全管理应当坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_643007594580_3 : Rule :=
  ⟨"铁路安全管理应当", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_643007594580_3 (e : Evidence) :
    review check_643007594580_3 e = .met ↔ confirmed check_643007594580_3 e :=
  met_iff check_643007594580_3 e
example : tests check_643007594580_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三条（节选）　长岛海洋生态保护应当坚持党的领导，树立并践行绿水青山就是金山银山的理念，按照建设海洋强省的战略布局，坚持尊重自然、顺应自然、保护自然，遵循规划引领、保护优先、陆海统筹、绿色发展的原则，
多项原则分项复核
-/
def check_14f0b1457cd0_3 : Rule :=
  ⟨"长岛海洋生态保护应当坚持党的领导，树立并践行绿水青山就是金山银山的理念，按照建设海洋强省的战略布局，坚持尊重自然、顺应自然、保护自然，", "遵循", "规划引领", "保护优先", ["陆海统筹", "绿色发展"]⟩
theorem rule_14f0b1457cd0_3 (e : Evidence) :
    review check_14f0b1457cd0_3 e = .met ↔ confirmed check_14f0b1457cd0_3 e :=
  met_iff check_14f0b1457cd0_3 e
example : tests check_14f0b1457cd0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第三十五条（节选）　地震应急与救援工作实行政府统一领导、分级分部门负责、属地管理为主、协调联动的原则。
多项原则分项复核
-/
def check_b9015641e74c_35 : Rule :=
  ⟨"地震应急与救援工作", "实行", "政府统一领导", "分级分部门负责", ["属地管理为主", "协调联动"]⟩
theorem rule_b9015641e74c_35 (e : Evidence) :
    review check_b9015641e74c_35 e = .met ↔ confirmed check_b9015641e74c_35 e :=
  met_iff check_b9015641e74c_35 e
example : tests check_b9015641e74c_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处或者城市管理部门应当依据县（市、区）人民政府确定的职责，按照科学规划、合理布局、方便公众的原则，
多项原则分项复核
-/
def check_9ca261700e48_27 : Rule :=
  ⟨"乡镇人民政府、街道办事处或者城市管理部门应当依据县（市、区）人民政府确定的职责，", "按照", "科学规划", "合理布局", ["方便公众"]⟩
theorem rule_9ca261700e48_27 (e : Evidence) :
    review check_9ca261700e48_27 e = .met ↔ confirmed check_9ca261700e48_27 e :=
  met_iff check_9ca261700e48_27 e
example : tests check_9ca261700e48_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第三十八条（节选）　黄河流域防汛工作应当坚持以人为本，遵循全面规划、统筹兼顾、预防为主、综合治理、因地制宜、局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_74cfe4940d55_38 : Rule :=
  ⟨"黄河流域防汛工作应当坚持以人为本，", "遵循", "全面规划", "统筹兼顾", ["预防为主", "综合治理", "因地制宜", "局部利益服从全局利益"]⟩
theorem rule_74cfe4940d55_38 (e : Evidence) :
    review check_74cfe4940d55_38 e = .met ↔ confirmed check_74cfe4940d55_38 e :=
  met_iff check_74cfe4940d55_38 e
example : tests check_74cfe4940d55_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第四条（节选）　泰山风景名胜区的保护和建设，必须符合国务院批准的《泰山风景名胜区总体规划》，遵循严格保护、科学规划、统一管理、永续利用的原则。
多项原则分项复核
-/
def check_d05e811d8f05_4 : Rule :=
  ⟨"泰山风景名胜区的保护和建设，必须符合国务院批准的《泰山风景名胜区总体规划》，", "遵循", "严格保护", "科学规划", ["统一管理", "永续利用"]⟩
theorem rule_d05e811d8f05_4 (e : Evidence) :
    review check_d05e811d8f05_4 e = .met ↔ confirmed check_d05e811d8f05_4 e :=
  met_iff check_d05e811d8f05_4 e
example : tests check_d05e811d8f05_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
