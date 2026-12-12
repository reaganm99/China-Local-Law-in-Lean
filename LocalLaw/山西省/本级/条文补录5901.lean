import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第二十一条（节选）　设区的市、县（市、区）人民政府按照谁审批、谁负责的原则，
并列原则分项复核
-/
def check_674456536423_21 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "按照", "谁审批", "谁负责", []⟩
theorem rule_674456536423_21 (e : Evidence) :
    review check_674456536423_21 e = .met ↔ confirmed check_674456536423_21 e :=
  met_iff check_674456536423_21 e
example : tests check_674456536423_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第三条（节选）　五台山文化景观保护应当坚持科学规划、保护为主、合理利用、依法管理的原则，
多项原则分项复核
-/
def check_92055c2e7f47_3 : Rule :=
  ⟨"五台山文化景观保护应当", "坚持", "科学规划", "保护为主", ["合理利用", "依法管理"]⟩
theorem rule_92055c2e7f47_3 (e : Evidence) :
    review check_92055c2e7f47_3 e = .met ↔ confirmed check_92055c2e7f47_3 e :=
  met_iff check_92055c2e7f47_3 e
example : tests check_92055c2e7f47_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第四条（节选）　签订集体合同应遵循平等合作、协商一致和维护国家、企业、职工利益的原则。
多项原则分项复核
-/
def check_ba35a0ef2261_4 : Rule :=
  ⟨"签订集体合同应", "遵循", "平等合作", "协商一致和维护国家", ["企业", "职工利益"]⟩
theorem rule_ba35a0ef2261_4 (e : Evidence) :
    review check_ba35a0ef2261_4 e = .met ↔ confirmed check_ba35a0ef2261_4 e :=
  met_iff check_ba35a0ef2261_4 e
example : tests check_ba35a0ef2261_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第四十四条（节选）　省人民政府及其有关部门对新技术、新产业、新业态、新模式，按照鼓励创新、包容审慎的原则，
并列原则分项复核
-/
def check_1d01b2bea735_44 : Rule :=
  ⟨"省人民政府及其有关部门对新技术、新产业、新业态、新模式，", "按照", "鼓励创新", "包容审慎", []⟩
theorem rule_1d01b2bea735_44 (e : Evidence) :
    review check_1d01b2bea735_44 e = .met ↔ confirmed check_1d01b2bea735_44 e :=
  met_iff check_1d01b2bea735_44 e
example : tests check_1d01b2bea735_44 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第三条（节选）　传统村落的保护发展应当坚持政府引导、村（居）民自主、社会参与，遵循科学规划、保护优先、合理利用、活态传承的原则，
多项原则分项复核
-/
def check_21c924dc56f4_3 : Rule :=
  ⟨"传统村落的保护发展应当坚持政府引导、村（居）民自主、社会参与，", "遵循", "科学规划", "保护优先", ["合理利用", "活态传承"]⟩
theorem rule_21c924dc56f4_3 (e : Evidence) :
    review check_21c924dc56f4_3 e = .met ↔ confirmed check_21c924dc56f4_3 e :=
  met_iff check_21c924dc56f4_3 e
example : tests check_21c924dc56f4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三条（节选）　供热工作应当坚持中国共产党的领导，坚持民生优先，遵循政府主导、企业经营、统一规划、保障安全、节能环保、规范服务的原则。
多项原则分项复核
-/
def check_e238e6cd1021_3 : Rule :=
  ⟨"供热工作应当坚持中国共产党的领导，坚持民生优先，", "遵循", "政府主导", "企业经营", ["统一规划", "保障安全", "节能环保", "规范服务"]⟩
theorem rule_e238e6cd1021_3 (e : Evidence) :
    review check_e238e6cd1021_3 e = .met ↔ confirmed check_e238e6cd1021_3 e :=
  met_iff check_e238e6cd1021_3 e
example : tests check_e238e6cd1021_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第三条（节选）　科技成果转化活动应当尊重科技创新规律和市场规律，发挥企业的主体作用和政府的引导、支持作用，遵循自愿、互利、公平、诚信的原则，
多项原则分项复核
-/
def check_fdba6997c789_3 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新规律和市场规律，发挥企业的主体作用和政府的引导、支持作用，", "遵循", "自愿", "互利", ["公平", "诚信"]⟩
theorem rule_fdba6997c789_3 (e : Evidence) :
    review check_fdba6997c789_3 e = .met ↔ confirmed check_fdba6997c789_3 e :=
  met_iff check_fdba6997c789_3 e
example : tests check_fdba6997c789_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十一条（节选）　雁门关农牧交错带产业发展遵循规模化种植、标准化生产、商品化流通的原则，
多项原则分项复核
-/
def check_a060a236c9e1_21 : Rule :=
  ⟨"雁门关农牧交错带产业发展", "遵循", "规模化种植", "标准化生产", ["商品化流通"]⟩
theorem rule_a060a236c9e1_21 (e : Evidence) :
    review check_a060a236c9e1_21 e = .met ↔ confirmed check_a060a236c9e1_21 e :=
  met_iff check_a060a236c9e1_21 e
example : tests check_a060a236c9e1_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三条（节选）　农产品质量安全工作坚持预防为主、风险管理、源头治理、全程控制的原则，
多项原则分项复核
-/
def check_9d0126ff3feb_3 : Rule :=
  ⟨"农产品质量安全工作", "坚持", "预防为主", "风险管理", ["源头治理", "全程控制"]⟩
theorem rule_9d0126ff3feb_3 (e : Evidence) :
    review check_9d0126ff3feb_3 e = .met ↔ confirmed check_9d0126ff3feb_3 e :=
  met_iff check_9d0126ff3feb_3 e
example : tests check_9d0126ff3feb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第二条（节选）　专题询问工作应当与听取和审议专项工作报告，听取和审议国民经济和社会发展计划、预算的执行情况报告、审计工作报告，执法检查等多种监督方式相结合，坚持依法有序、公开透明、问题导向、注重实效的原则。
多项原则分项复核
-/
def check_a3aa5fcbd6a6_2 : Rule :=
  ⟨"专题询问工作应当与听取和审议专项工作报告，听取和审议国民经济和社会发展计划、预算的执行情况报告、审计工作报告，执法检查等多种监督方式相结合，", "坚持", "依法有序", "公开透明", ["问题导向", "注重实效"]⟩
theorem rule_a3aa5fcbd6a6_2 (e : Evidence) :
    review check_a3aa5fcbd6a6_2 e = .met ↔ confirmed check_a3aa5fcbd6a6_2 e :=
  met_iff check_a3aa5fcbd6a6_2 e
example : tests check_a3aa5fcbd6a6_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第三条（节选）　外来投资促进工作应当坚持市场化、法治化、便利化，遵循政府引导、平等互利、重诺守信、高效便捷的原则。
多项原则分项复核
-/
def check_830139da6ce9_3 : Rule :=
  ⟨"外来投资促进工作应当坚持市场化、法治化、便利化，", "遵循", "政府引导", "平等互利", ["重诺守信", "高效便捷"]⟩
theorem rule_830139da6ce9_3 (e : Evidence) :
    review check_830139da6ce9_3 e = .met ↔ confirmed check_830139da6ce9_3 e :=
  met_iff check_830139da6ce9_3 e
example : tests check_830139da6ce9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第二十八条（节选）　对大数据领域的新技术、新产业、新业态、新模式，应当遵循鼓励创新、包容审慎的监管原则，
并列原则分项复核
-/
def check_353f3def5c6e_28 : Rule :=
  ⟨"对大数据领域的新技术、新产业、新业态、新模式，应当", "遵循", "鼓励创新", "包容审慎的监管", []⟩
theorem rule_353f3def5c6e_28 (e : Evidence) :
    review check_353f3def5c6e_28 e = .met ↔ confirmed check_353f3def5c6e_28 e :=
  met_iff check_353f3def5c6e_28 e
example : tests check_353f3def5c6e_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第三条（节选）　学校安全工作应当坚持以人为本、预防为主、政府负责、学校尽责、属地管理、综合治理的原则。
多项原则分项复核
-/
def check_e27fb7a7b4a1_3 : Rule :=
  ⟨"学校安全工作应当", "坚持", "以人为本", "预防为主", ["政府负责", "学校尽责", "属地管理", "综合治理"]⟩
theorem rule_e27fb7a7b4a1_3 (e : Evidence) :
    review check_e27fb7a7b4a1_3 e = .met ↔ confirmed check_e27fb7a7b4a1_3 e :=
  met_iff check_e27fb7a7b4a1_3 e
example : tests check_e27fb7a7b4a1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_3db002981768_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_3db002981768_4 (e : Evidence) :
    review check_3db002981768_4 e = .met ↔ confirmed check_3db002981768_4 e :=
  met_iff check_3db002981768_4 e
example : tests check_3db002981768_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十九条（节选）　代表联络站（点）的工作应当坚持党的领导，遵循依法运行、服务群众和注重实效的原则。
并列原则分项复核
-/
def check_7c3410b654ad_29 : Rule :=
  ⟨"代表联络站（点）的工作应当坚持党的领导，", "遵循", "依法运行", "服务群众和注重实效", []⟩
theorem rule_7c3410b654ad_29 (e : Evidence) :
    review check_7c3410b654ad_29 e = .met ↔ confirmed check_7c3410b654ad_29 e :=
  met_iff check_7c3410b654ad_29 e
example : tests check_7c3410b654ad_29 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第三条（节选）　平安建设坚持中国共产党的领导、以人民为中心、共建共治共享的原则，
多项原则分项复核
-/
def check_2398f0b83a2f_3 : Rule :=
  ⟨"平安建设", "坚持", "中国共产党的领导", "以人民为中心", ["共建共治共享"]⟩
theorem rule_2398f0b83a2f_3 (e : Evidence) :
    review check_2398f0b83a2f_3 e = .met ↔ confirmed check_2398f0b83a2f_3 e :=
  met_iff check_2398f0b83a2f_3 e
example : tests check_2398f0b83a2f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第四条（节选）　从事建筑市场活动应当遵循依法合规、诚实守信、公平竞争的原则，
多项原则分项复核
-/
def check_b7b396a2af4b_4 : Rule :=
  ⟨"从事建筑市场活动应当", "遵循", "依法合规", "诚实守信", ["公平竞争"]⟩
theorem rule_b7b396a2af4b_4 (e : Evidence) :
    review check_b7b396a2af4b_4 e = .met ↔ confirmed check_b7b396a2af4b_4 e :=
  met_iff check_b7b396a2af4b_4 e
example : tests check_b7b396a2af4b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三条（节选）　开发区工作坚持中国共产党的领导，牢固树立和践行正确政绩观，完整准确全面贯彻新发展理念，坚持改革创新、开放合作、规划引领、集聚集约、绿色低碳、特色发展的原则，
多项原则分项复核
-/
def check_ce976d69f611_3 : Rule :=
  ⟨"开发区工作坚持中国共产党的领导，牢固树立和践行正确政绩观，完整准确全面贯彻新发展理念，", "坚持", "改革创新", "开放合作", ["规划引领", "集聚集约", "绿色低碳", "特色发展"]⟩
theorem rule_ce976d69f611_3 (e : Evidence) :
    review check_ce976d69f611_3 e = .met ↔ confirmed check_ce976d69f611_3 e :=
  met_iff check_ce976d69f611_3 e
example : tests check_ce976d69f611_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第三条（节选）　抗旱工作应当坚持民生优先、统筹兼顾、预防为主、防抗结合的原则，
多项原则分项复核
-/
def check_8f1c61244536_3 : Rule :=
  ⟨"抗旱工作应当", "坚持", "民生优先", "统筹兼顾", ["预防为主", "防抗结合"]⟩
theorem rule_8f1c61244536_3 (e : Evidence) :
    review check_8f1c61244536_3 e = .met ↔ confirmed check_8f1c61244536_3 e :=
  met_iff check_8f1c61244536_3 e
example : tests check_8f1c61244536_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第四条（节选）　机关运行保障应当遵循资产集中管理、事权财权匹配、标准规范健全、资源集约共享的集中统一管理原则，
多项原则分项复核
-/
def check_4f43aa8b1966_4 : Rule :=
  ⟨"机关运行保障应当", "遵循", "资产集中管理", "事权财权匹配", ["标准规范健全", "资源集约共享的集中统一管理"]⟩
theorem rule_4f43aa8b1966_4 (e : Evidence) :
    review check_4f43aa8b1966_4 e = .met ↔ confirmed check_4f43aa8b1966_4 e :=
  met_iff check_4f43aa8b1966_4 e
example : tests check_4f43aa8b1966_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第三条（节选）　气象灾害防御工作坚持以人为本、统筹规划、突出重点、预防为主、科学防御的原则。
多项原则分项复核
-/
def check_19e7972f0834_3 : Rule :=
  ⟨"气象灾害防御工作", "坚持", "以人为本", "统筹规划", ["突出重点", "预防为主", "科学防御"]⟩
theorem rule_19e7972f0834_3 (e : Evidence) :
    review check_19e7972f0834_3 e = .met ↔ confirmed check_19e7972f0834_3 e :=
  met_iff check_19e7972f0834_3 e
example : tests check_19e7972f0834_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第十二条（节选）　对煤炭、火电、冶金、化工、焦化等建设项目及工业集聚区的布局，应当坚持以水定城、以水定地、以水定人、以水定产的原则，
多项原则分项复核
-/
def check_1afa8a0a96d5_12 : Rule :=
  ⟨"对煤炭、火电、冶金、化工、焦化等建设项目及工业集聚区的布局，应当", "坚持", "以水定城", "以水定地", ["以水定人", "以水定产"]⟩
theorem rule_1afa8a0a96d5_12 (e : Evidence) :
    review check_1afa8a0a96d5_12 e = .met ↔ confirmed check_1afa8a0a96d5_12 e :=
  met_iff check_1afa8a0a96d5_12 e
example : tests check_1afa8a0a96d5_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第三条（节选）　河道管理应当遵循自然规律，服从防洪总体安排，坚持全面规划、系统治理、严格保护、综合利用的原则。
多项原则分项复核
-/
def check_5fd285067b00_3 : Rule :=
  ⟨"河道管理应当遵循自然规律，服从防洪总体安排，", "坚持", "全面规划", "系统治理", ["严格保护", "综合利用"]⟩
theorem rule_5fd285067b00_3 (e : Evidence) :
    review check_5fd285067b00_3 e = .met ↔ confirmed check_5fd285067b00_3 e :=
  met_iff check_5fd285067b00_3 e
example : tests check_5fd285067b00_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第十三条（节选）　河道管理范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，
并列原则分项复核
-/
def check_5fd285067b00_13 : Rule :=
  ⟨"河道管理范围内阻碍行洪的障碍物，", "按照", "谁设障", "谁清除", []⟩
theorem rule_5fd285067b00_13 (e : Evidence) :
    review check_5fd285067b00_13 e = .met ↔ confirmed check_5fd285067b00_13 e :=
  met_iff check_5fd285067b00_13 e
example : tests check_5fd285067b00_13 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第三条（节选）　涉及国家安全事项建设项目管理工作应当坚持总体国家安全观，统筹发展和安全，遵循依法管理、积极防范、突出重点、高效便民的原则。
多项原则分项复核
-/
def check_7d93b769f2d4_3 : Rule :=
  ⟨"涉及国家安全事项建设项目管理工作应当坚持总体国家安全观，统筹发展和安全，", "遵循", "依法管理", "积极防范", ["突出重点", "高效便民"]⟩
theorem rule_7d93b769f2d4_3 (e : Evidence) :
    review check_7d93b769f2d4_3 e = .met ↔ confirmed check_7d93b769f2d4_3 e :=
  met_iff check_7d93b769f2d4_3 e
example : tests check_7d93b769f2d4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第三条（节选）　节水工作应当坚持中国共产党的领导，落实节水优先方针和水资源刚性约束制度，遵循统筹规划、综合施策、因地制宜、分类指导的原则，
多项原则分项复核
-/
def check_5aade6f0fe33_3 : Rule :=
  ⟨"节水工作应当坚持中国共产党的领导，落实节水优先方针和水资源刚性约束制度，", "遵循", "统筹规划", "综合施策", ["因地制宜", "分类指导"]⟩
theorem rule_5aade6f0fe33_3 (e : Evidence) :
    review check_5aade6f0fe33_3 e = .met ↔ confirmed check_5aade6f0fe33_3 e :=
  met_iff check_5aade6f0fe33_3 e
example : tests check_5aade6f0fe33_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三条（节选）　通信设施建设与保护遵循统筹规划、资源共享、保障安全和绿色协调的原则。
多项原则分项复核
-/
def check_c877cf91a0ca_3 : Rule :=
  ⟨"通信设施建设与保护", "遵循", "统筹规划", "资源共享", ["保障安全和绿色协调"]⟩
theorem rule_c877cf91a0ca_3 (e : Evidence) :
    review check_c877cf91a0ca_3 e = .met ↔ confirmed check_c877cf91a0ca_3 e :=
  met_iff check_c877cf91a0ca_3 e
example : tests check_c877cf91a0ca_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第四条（节选）　食品小作坊、小经营店和小摊点的食品安全工作，实行严格管理、规范引导、方便群众、社会共治的原则。
多项原则分项复核
-/
def check_e87f9fb5337d_4 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点的食品安全工作，", "实行", "严格管理", "规范引导", ["方便群众", "社会共治"]⟩
theorem rule_e87f9fb5337d_4 (e : Evidence) :
    review check_e87f9fb5337d_4 e = .met ↔ confirmed check_e87f9fb5337d_4 e :=
  met_iff check_e87f9fb5337d_4 e
example : tests check_e87f9fb5337d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十一条（节选）　县（市、区）人民政府或者乡（镇）人民政府、街道办事处应当按照方便群众生活、合理布局、不妨碍交通的原则，
多项原则分项复核
-/
def check_e87f9fb5337d_31 : Rule :=
  ⟨"县（市、区）人民政府或者乡（镇）人民政府、街道办事处应当", "按照", "方便群众生活", "合理布局", ["不妨碍交通"]⟩
theorem rule_e87f9fb5337d_31 (e : Evidence) :
    review check_e87f9fb5337d_31 e = .met ↔ confirmed check_e87f9fb5337d_31 e :=
  met_iff check_e87f9fb5337d_31 e
example : tests check_e87f9fb5337d_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
