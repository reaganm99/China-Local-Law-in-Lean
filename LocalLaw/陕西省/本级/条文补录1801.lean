import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第七十一条（节选）　自贸试验区应当按照国家规定，落实外商投资信息报告制度，
依明示要求办理
-/
def check_614625c854e5_71 : Rule := ⟨"自贸试验区", .instruction, "按照国家规定", "落实外商投资信息报告制度"⟩
theorem rule_614625c854e5_71 (e : Evidence) :
    review check_614625c854e5_71 e = .missing ↔ gap check_614625c854e5_71 e :=
  gap_iff check_614625c854e5_71 e
example : tests check_614625c854e5_71 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第十五条（节选）　乡(镇)人民政府应当按照尊重农民意愿、方便群众生产生活、保持乡村功能和特色的原则，依法组织编制村庄规划。
依明示要求办理
-/
def check_7d7d74c86e4d_15 : Rule := ⟨"乡(镇)人民政府", .instruction, "按照尊重农民意愿、方便群众生产生活、保持乡村功能和特色的原则", "依法组织编制村庄规划"⟩
theorem rule_7d7d74c86e4d_15 (e : Evidence) :
    review check_7d7d74c86e4d_15 e = .missing ↔ gap check_7d7d74c86e4d_15 e :=
  gap_iff check_7d7d74c86e4d_15 e
example : tests check_7d7d74c86e4d_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门，对公民、法人和其他组织兴建的非国有图书馆、博物馆、文化馆、美术馆、体育场馆等，应当按照鼓励支持、正确引导、依法管理的原则，采取提供业务指导和帮助、政府购买服务、经费支持等多种扶持措施，
依明示要求办理
-/
def check_4856bd18d1e6_37 : Rule := ⟨"县级以上人民政府及其有关部门，对公民、法人和其他组织兴建的非国有图书馆、博物馆、文化馆、美术馆、体育场馆等，", .instruction, "按照鼓励支持、正确引导、依法管理的原则", "采取提供业务指导和帮助、政府购买服务、经费支持等多种扶持措施"⟩
theorem rule_4856bd18d1e6_37 (e : Evidence) :
    review check_4856bd18d1e6_37 e = .missing ↔ gap check_4856bd18d1e6_37 e :=
  gap_iff check_4856bd18d1e6_37 e
example : tests check_4856bd18d1e6_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第八条（节选）　县级以上人民政府交通运输主管部门、乡（镇）人民政府应当依照法律、法规规定的职权和程序，编制公路规划。
依明示要求办理
-/
def check_d932bb9df816_8 : Rule := ⟨"县级以上人民政府交通运输主管部门、乡（镇）人民政府", .instruction, "依照法律、法规规定的职权和程序", "编制公路规划"⟩
theorem rule_d932bb9df816_8 (e : Evidence) :
    review check_d932bb9df816_8 e = .missing ↔ gap check_d932bb9df816_8 e :=
  gap_iff check_d932bb9df816_8 e
example : tests check_d932bb9df816_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十一条（节选）　建设和管理政府还贷公路，应当按照政事分开的原则，依法设立专门的不以营利为目的的法人组织。
依明示要求办理
-/
def check_d932bb9df816_51 : Rule := ⟨"建设和管理政府还贷公路，", .instruction, "按照政事分开的原则", "依法设立专门的不以营利为目的的法人组织"⟩
theorem rule_d932bb9df816_51 (e : Evidence) :
    review check_d932bb9df816_51 e = .missing ↔ gap check_d932bb9df816_51 e :=
  gap_iff check_d932bb9df816_51 e
example : tests check_d932bb9df816_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第四十一条（节选）　县级以上卫生健康、医疗保障、市场监督管理等部门应当按照各自职责，完善基层用药管理制度和基本医疗保险用药报销政策，
依明示要求办理
-/
def check_a2b3d4085241_41 : Rule := ⟨"县级以上卫生健康、医疗保障、市场监督管理等部门", .instruction, "按照各自职责", "完善基层用药管理制度和基本医疗保险用药报销政策"⟩
theorem rule_a2b3d4085241_41 (e : Evidence) :
    review check_a2b3d4085241_41 e = .missing ↔ gap check_a2b3d4085241_41 e :=
  gap_iff check_a2b3d4085241_41 e
example : tests check_a2b3d4085241_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第五条（节选）　财政、税务、公安、工商行政、卫生和计划生育、安全生产监督等部门应当依据各自法定职责，做好劳动监察工作。
依明示要求办理
-/
def check_f5b1dab6d0c9_5 : Rule := ⟨"财政、税务、公安、工商行政、卫生和计划生育、安全生产监督等部门", .instruction, "依据各自法定职责", "做好劳动监察工作"⟩
theorem rule_f5b1dab6d0c9_5 (e : Evidence) :
    review check_f5b1dab6d0c9_5 e = .missing ↔ gap check_f5b1dab6d0c9_5 e :=
  gap_iff check_f5b1dab6d0c9_5 e
example : tests check_f5b1dab6d0c9_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第九条（节选）　登记管理机关、业务主管部门等单位应当按照各自职责，加强对哲学社会科学类社会组织的指导服务、监督管理，
依明示要求办理
-/
def check_e73d1826ba70_9 : Rule := ⟨"登记管理机关、业务主管部门等单位", .instruction, "按照各自职责", "加强对哲学社会科学类社会组织的指导服务、监督管理"⟩
theorem rule_e73d1826ba70_9 (e : Evidence) :
    review check_e73d1826ba70_9 e = .missing ↔ gap check_e73d1826ba70_9 e :=
  gap_iff check_e73d1826ba70_9 e
example : tests check_e73d1826ba70_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十五条（节选）　设区的市、县（市、区）人民政府应当根据城乡供水发展规划，合理安排利用地表水和地下水，
依明示要求办理
-/
def check_d676c5667999_15 : Rule := ⟨"设区的市、县（市、区）人民政府", .instruction, "根据城乡供水发展规划", "合理安排利用地表水和地下水"⟩
theorem rule_d676c5667999_15 (e : Evidence) :
    review check_d676c5667999_15 e = .missing ↔ gap check_d676c5667999_15 e :=
  gap_iff check_d676c5667999_15 e
example : tests check_d676c5667999_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十五条（节选）　新建公共建筑应当按照国家和本省停车场的设置标准和设计规范，配套建设停车场。
依明示要求办理
-/
def check_36bb073df22f_25 : Rule := ⟨"新建公共建筑", .instruction, "按照国家和本省停车场的设置标准和设计规范", "配套建设停车场"⟩
theorem rule_36bb073df22f_25 (e : Evidence) :
    review check_36bb073df22f_25 e = .missing ↔ gap check_36bb073df22f_25 e :=
  gap_iff check_36bb073df22f_25 e
example : tests check_36bb073df22f_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十三条（节选）　城市新区建设以及新建、改建、扩建城市主干道路时，符合技术安全标准和相关条件的，应当根据功能需求，有序建设地下综合管廊。
根据实际情况办理
-/
def check_9243aba48f93_33 : Rule := ⟨"城市新区建设以及新建、改建、扩建城市主干道路时，符合技术安全标准和相关条件的，", .circumstance, "根据功能需求", "有序建设地下综合管廊"⟩
theorem rule_9243aba48f93_33 (e : Evidence) :
    review check_9243aba48f93_33 e = .missing ↔ gap check_9243aba48f93_33 e :=
  gap_iff check_9243aba48f93_33 e
example : tests check_9243aba48f93_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第八条（节选）　市、县（区）人民政府应当根据当地经济和社会发展规划的要求，确定城市市容环境卫生事业的发展目标，
依明示要求办理
-/
def check_2e08932e9c88_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据当地经济和社会发展规划的要求", "确定城市市容环境卫生事业的发展目标"⟩
theorem rule_2e08932e9c88_8 (e : Evidence) :
    review check_2e08932e9c88_8 e = .missing ↔ gap check_2e08932e9c88_8 e :=
  gap_iff check_2e08932e9c88_8 e
example : tests check_2e08932e9c88_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十五条（节选）　财政、审计等有关部门，应当按照职责分工，加强对基本养老保险基金的管理和监督。
依明示要求办理
-/
def check_2445d4f8a228_35 : Rule := ⟨"财政、审计等有关部门，", .instruction, "按照职责分工", "加强对基本养老保险基金的管理和监督"⟩
theorem rule_2445d4f8a228_35 (e : Evidence) :
    review check_2445d4f8a228_35 e = .missing ↔ gap check_2445d4f8a228_35 e :=
  gap_iff check_2445d4f8a228_35 e
example : tests check_2445d4f8a228_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十一条（节选）　设区的市、县（市、区）林业行政主管部门应当根据省天然林保护修复规划，编制本行政区域天然林保护修复实施方案,报本级人民政府批准后公布实施，
依明示要求办理
-/
def check_06f6b2a2872b_11 : Rule := ⟨"设区的市、县（市、区）林业行政主管部门", .instruction, "根据省天然林保护修复规划", "编制本行政区域天然林保护修复实施方案,报本级人民政府批准后公布实施"⟩
theorem rule_06f6b2a2872b_11 (e : Evidence) :
    review check_06f6b2a2872b_11 e = .missing ↔ gap check_06f6b2a2872b_11 e :=
  gap_iff check_06f6b2a2872b_11 e
example : tests check_06f6b2a2872b_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第三十七条（节选）　学校和教师应当按照国家规定的课程计划，合理安排教学，
依明示要求办理
-/
def check_d267e6151080_37 : Rule := ⟨"学校和教师", .instruction, "按照国家规定的课程计划", "合理安排教学"⟩
theorem rule_d267e6151080_37 (e : Evidence) :
    review check_d267e6151080_37 e = .missing ↔ gap check_d267e6151080_37 e :=
  gap_iff check_d267e6151080_37 e
example : tests check_d267e6151080_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第四条（节选）　县级以上人民政府应当结合实际，制定妇女发展规划，
结合特定情况办理
-/
def check_14f4b20b85f3_4 : Rule := ⟨"县级以上人民政府", .consider, "结合实际", "制定妇女发展规划"⟩
theorem rule_14f4b20b85f3_4 (e : Evidence) :
    review check_14f4b20b85f3_4 e = .missing ↔ gap check_14f4b20b85f3_4 e :=
  gap_iff check_14f4b20b85f3_4 e
example : tests check_14f4b20b85f3_4 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十一条（节选）　工会应当根据经费独立原则，建立预算、决算和经费审查监督、绩效评价制度。
依明示要求办理
-/
def check_1e5dcf0eaa52_41 : Rule := ⟨"工会", .instruction, "根据经费独立原则", "建立预算、决算和经费审查监督、绩效评价制度"⟩
theorem rule_1e5dcf0eaa52_41 (e : Evidence) :
    review check_1e5dcf0eaa52_41 e = .missing ↔ gap check_1e5dcf0eaa52_41 e :=
  gap_iff check_1e5dcf0eaa52_41 e
example : tests check_1e5dcf0eaa52_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十二条（节选）　〔恢复重建与安抚〕突发事件发生地的县级以上人民政府应当根据突发事件实际情况，组织编制恢复、重建规划，
根据实际情况办理
-/
def check_8aee92e0b832_52 : Rule := ⟨"〔恢复重建与安抚〕突发事件发生地的县级以上人民政府", .circumstance, "根据突发事件实际情况", "组织编制恢复、重建规划"⟩
theorem rule_8aee92e0b832_52 (e : Evidence) :
    review check_8aee92e0b832_52 e = .missing ↔ gap check_8aee92e0b832_52 e :=
  gap_iff check_8aee92e0b832_52 e
example : tests check_8aee92e0b832_52 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第七条（节选）　本省应当按照国家相关规定，发挥上海合作组织农业技术交流培训示范基地、中国（陕西）自由贸易试验区、秦创原创新驱动平台等资源优势，
依明示要求办理
-/
def check_835ba899f1a9_7 : Rule := ⟨"本省", .instruction, "按照国家相关规定", "发挥上海合作组织农业技术交流培训示范基地、中国（陕西）自由贸易试验区、秦创原创新驱动平台等资源优势"⟩
theorem rule_835ba899f1a9_7 (e : Evidence) :
    review check_835ba899f1a9_7 e = .missing ↔ gap check_835ba899f1a9_7 e :=
  gap_iff check_835ba899f1a9_7 e
example : tests check_835ba899f1a9_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第五十七条（节选）　乡（镇）人民政府、街道办事处和社区以及居民委员会、村民委员会，应当结合当地实际，组织老年人开展文化体育活动。
结合特定情况办理
-/
def check_d8db80da7842_57 : Rule := ⟨"乡（镇）人民政府、街道办事处和社区以及居民委员会、村民委员会，", .consider, "结合当地实际", "组织老年人开展文化体育活动"⟩
theorem rule_d8db80da7842_57 (e : Evidence) :
    review check_d8db80da7842_57 e = .missing ↔ gap check_d8db80da7842_57 e :=
  gap_iff check_d8db80da7842_57 e
example : tests check_d8db80da7842_57 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第五十八条（节选）　新建、改建、扩建公共建筑和其他公共场所，应当按照无障碍设施工程建设相关标准和规范，建设无障碍设施。
依明示要求办理
-/
def check_d8db80da7842_58 : Rule := ⟨"新建、改建、扩建公共建筑和其他公共场所，", .instruction, "按照无障碍设施工程建设相关标准和规范", "建设无障碍设施"⟩
theorem rule_d8db80da7842_58 (e : Evidence) :
    review check_d8db80da7842_58 e = .missing ↔ gap check_d8db80da7842_58 e :=
  gap_iff check_d8db80da7842_58 e
example : tests check_d8db80da7842_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第四十二条（节选）　行业协会应当结合产业结构调整和科技进步需要，组织和指导行业职业技能培训工作。
结合特定情况办理
-/
def check_561be661a124_42 : Rule := ⟨"行业协会", .consider, "结合产业结构调整和科技进步需要", "组织和指导行业职业技能培训工作"⟩
theorem rule_561be661a124_42 (e : Evidence) :
    review check_561be661a124_42 e = .missing ↔ gap check_561be661a124_42 e :=
  gap_iff check_561be661a124_42 e
example : tests check_561be661a124_42 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第四十六条（节选）　建设工程项目的总监理工程师应当根据监理工程的实际，制定建筑材料、建筑构配件和设备取样送检的见证计划，
根据实际情况办理
-/
def check_942a65b11222_46 : Rule := ⟨"建设工程项目的总监理工程师", .circumstance, "根据监理工程的实际", "制定建筑材料、建筑构配件和设备取样送检的见证计划"⟩
theorem rule_942a65b11222_46 (e : Evidence) :
    review check_942a65b11222_46 e = .missing ↔ gap check_942a65b11222_46 e :=
  gap_iff check_942a65b11222_46 e
example : tests check_942a65b11222_46 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第四十八条（节选）　设区的市、县（市、区）司法行政部门应当按照国家有关规定，负责律师事务所的年度检查考核，
依明示要求办理
-/
def check_90dd1051502b_48 : Rule := ⟨"设区的市、县（市、区）司法行政部门", .instruction, "按照国家有关规定", "负责律师事务所的年度检查考核"⟩
theorem rule_90dd1051502b_48 (e : Evidence) :
    review check_90dd1051502b_48 e = .missing ↔ gap check_90dd1051502b_48 e :=
  gap_iff check_90dd1051502b_48 e
example : tests check_90dd1051502b_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第六条（节选）　国家机关、企业事业单位和其他组织应当结合实际，建立健全管理制度，
结合特定情况办理
-/
def check_3d8e0b707c23_6 : Rule := ⟨"国家机关、企业事业单位和其他组织", .consider, "结合实际", "建立健全管理制度"⟩
theorem rule_3d8e0b707c23_6 (e : Evidence) :
    review check_3d8e0b707c23_6 e = .missing ↔ gap check_3d8e0b707c23_6 e :=
  gap_iff check_3d8e0b707c23_6 e
example : tests check_3d8e0b707c23_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第七条（节选）　志愿服务工作指导协调机构的成员单位，应当结合工作特点，发挥各自优势，
结合特定情况办理
-/
def check_9a8640773da2_7 : Rule := ⟨"志愿服务工作指导协调机构的成员单位，", .consider, "结合工作特点", "发挥各自优势"⟩
theorem rule_9a8640773da2_7 (e : Evidence) :
    review check_9a8640773da2_7 e = .missing ↔ gap check_9a8640773da2_7 e :=
  gap_iff check_9a8640773da2_7 e
example : tests check_9a8640773da2_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第二十一条（节选）　县（市、区）、乡（镇）人民政府、街道办事处应当根据本地实际，采取措施，
根据实际情况办理
-/
def check_0dc05f45e9b9_21 : Rule := ⟨"县（市、区）、乡（镇）人民政府、街道办事处", .circumstance, "根据本地实际", "采取措施"⟩
theorem rule_0dc05f45e9b9_21 (e : Evidence) :
    review check_0dc05f45e9b9_21 e = .missing ↔ gap check_0dc05f45e9b9_21 e :=
  gap_iff check_0dc05f45e9b9_21 e
example : tests check_0dc05f45e9b9_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第十条（节选）　县级以上自然资源主管部门应当按照有关规定，落实土地供应计划，
依明示要求办理
-/
def check_c400b3f14503_10 : Rule := ⟨"县级以上自然资源主管部门", .instruction, "按照有关规定", "落实土地供应计划"⟩
theorem rule_c400b3f14503_10 (e : Evidence) :
    review check_c400b3f14503_10 e = .missing ↔ gap check_c400b3f14503_10 e :=
  gap_iff check_c400b3f14503_10 e
example : tests check_c400b3f14503_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第三十一条（节选）　果品生产者应当按照国家和本省规定，合理使用农药、肥料、套袋、地膜等果业投入品，
依明示要求办理
-/
def check_b0d0a0fc89a5_31 : Rule := ⟨"果品生产者", .instruction, "按照国家和本省规定", "合理使用农药、肥料、套袋、地膜等果业投入品"⟩
theorem rule_b0d0a0fc89a5_31 (e : Evidence) :
    review check_b0d0a0fc89a5_31 e = .missing ↔ gap check_b0d0a0fc89a5_31 e :=
  gap_iff check_b0d0a0fc89a5_31 e
example : tests check_b0d0a0fc89a5_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十四条（节选）　省、设区的市标准化行政主管部门应当根据论证评估、调查结果以及审查意见，编制地方标准制定、修订项目计划，
根据实际情况办理
-/
def check_68fd06760ad0_14 : Rule := ⟨"省、设区的市标准化行政主管部门", .circumstance, "根据论证评估、调查结果以及审查意见", "编制地方标准制定、修订项目计划"⟩
theorem rule_68fd06760ad0_14 (e : Evidence) :
    review check_68fd06760ad0_14 e = .missing ↔ gap check_68fd06760ad0_14 e :=
  gap_iff check_68fd06760ad0_14 e
example : tests check_68fd06760ad0_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十一条（节选）　编制市县级、乡镇级国土空间详细规划，应当按照城市设计、绿色发展和能源利用的要求，统筹考虑建筑节能、绿色建筑、装配式建筑、可再生能源利用等内容。
依明示要求办理
-/
def check_60dc079f50f2_11 : Rule := ⟨"编制市县级、乡镇级国土空间详细规划，", .instruction, "按照城市设计、绿色发展和能源利用的要求", "统筹考虑建筑节能、绿色建筑、装配式建筑、可再生能源利用等内容"⟩
theorem rule_60dc079f50f2_11 (e : Evidence) :
    review check_60dc079f50f2_11 e = .missing ↔ gap check_60dc079f50f2_11 e :=
  gap_iff check_60dc079f50f2_11 e
example : tests check_60dc079f50f2_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十条（节选）　县级以上人民政府在城市规划、建设和管理中，应当按照国家规定和相关标准、技术规范，合理设置、调整通风廊道，
依明示要求办理
-/
def check_d97334135891_20 : Rule := ⟨"县级以上人民政府在城市规划、建设和管理中，", .instruction, "按照国家规定和相关标准、技术规范", "合理设置、调整通风廊道"⟩
theorem rule_d97334135891_20 (e : Evidence) :
    review check_d97334135891_20 e = .missing ↔ gap check_d97334135891_20 e :=
  gap_iff check_d97334135891_20 e
example : tests check_d97334135891_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十五条（节选）　生产建设单位应当依据批准的水土保持方案，采取水土流失预防和治理措施。
依明示要求办理
-/
def check_882d21ad74e2_25 : Rule := ⟨"生产建设单位", .instruction, "依据批准的水土保持方案", "采取水土流失预防和治理措施"⟩
theorem rule_882d21ad74e2_25 (e : Evidence) :
    review check_882d21ad74e2_25 e = .missing ↔ gap check_882d21ad74e2_25 e :=
  gap_iff check_882d21ad74e2_25 e
example : tests check_882d21ad74e2_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十九条（节选）　村民委员会、居民委员会应当根据实际情况，采取多种形式，
根据实际情况办理
-/
def check_c5a4f7aee71e_19 : Rule := ⟨"村民委员会、居民委员会", .circumstance, "根据实际情况", "采取多种形式"⟩
theorem rule_c5a4f7aee71e_19 (e : Evidence) :
    review check_c5a4f7aee71e_19 e = .missing ↔ gap check_c5a4f7aee71e_19 e :=
  gap_iff check_c5a4f7aee71e_19 e
example : tests check_c5a4f7aee71e_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第十三条（节选）　测绘成果保管单位应当依照档案和消防等有关规定，建立健全测绘成果资料的保管制度，
依明示要求办理
-/
def check_089c427b2d2f_13 : Rule := ⟨"测绘成果保管单位", .instruction, "依照档案和消防等有关规定", "建立健全测绘成果资料的保管制度"⟩
theorem rule_089c427b2d2f_13 (e : Evidence) :
    review check_089c427b2d2f_13 e = .missing ↔ gap check_089c427b2d2f_13 e :=
  gap_iff check_089c427b2d2f_13 e
example : tests check_089c427b2d2f_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十八条（节选）　工会、共产主义青年团、妇女联合会等团体应当结合各自工作对象的特点，组织开展消防安全宣传教育和志愿服务。
结合特定情况办理
-/
def check_a983eb2c3aed_18 : Rule := ⟨"工会、共产主义青年团、妇女联合会等团体", .consider, "结合各自工作对象的特点", "组织开展消防安全宣传教育和志愿服务"⟩
theorem rule_a983eb2c3aed_18 (e : Evidence) :
    review check_a983eb2c3aed_18 e = .missing ↔ gap check_a983eb2c3aed_18 e :=
  gap_iff check_a983eb2c3aed_18 e
example : tests check_a983eb2c3aed_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第五十四条（节选）　渭河干流及其支流河道采砂应当按照河道采砂规划要求，遵循总量控制、科学规划、有序开采、严格监管、确保安全的原则，
依明示要求办理
-/
def check_872bf1468634_54 : Rule := ⟨"渭河干流及其支流河道采砂", .instruction, "按照河道采砂规划要求", "遵循总量控制、科学规划、有序开采、严格监管、确保安全的原则"⟩
theorem rule_872bf1468634_54 (e : Evidence) :
    review check_872bf1468634_54 e = .missing ↔ gap check_872bf1468634_54 e :=
  gap_iff check_872bf1468634_54 e
example : tests check_872bf1468634_54 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十七条（节选）　渭河沿岸县（市、区）人民政府应当按照省、设区的市渭河生态区保护利用规划，划定本行政区域渭河生态区的界限，
依明示要求办理
-/
def check_872bf1468634_77 : Rule := ⟨"渭河沿岸县（市、区）人民政府", .instruction, "按照省、设区的市渭河生态区保护利用规划", "划定本行政区域渭河生态区的界限"⟩
theorem rule_872bf1468634_77 (e : Evidence) :
    review check_872bf1468634_77 e = .missing ↔ gap check_872bf1468634_77 e :=
  gap_iff check_872bf1468634_77 e
example : tests check_872bf1468634_77 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第十六条（节选）　湿地保护规划应当根据湿地类型、分布情况、生态功能和水资源、生物多样性状况，明确湿地保护的目标任务、总体布局、保护修复重点和保障措施等内容。
根据实际情况办理
-/
def check_ec8e9484c4d5_16 : Rule := ⟨"湿地保护规划", .circumstance, "根据湿地类型、分布情况、生态功能和水资源、生物多样性状况", "明确湿地保护的目标任务、总体布局、保护修复重点和保障措施等内容"⟩
theorem rule_ec8e9484c4d5_16 (e : Evidence) :
    review check_ec8e9484c4d5_16 e = .missing ↔ gap check_ec8e9484c4d5_16 e :=
  gap_iff check_ec8e9484c4d5_16 e
example : tests check_ec8e9484c4d5_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当按照有关规划以及标准规范，组织建设与生活垃圾分类管理相适应的生活垃圾转运站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施。
依明示要求办理
-/
def check_8c4495325ef9_12 : Rule := ⟨"设区的市、县（市、区）人民政府", .instruction, "按照有关规划以及标准规范", "组织建设与生活垃圾分类管理相适应的生活垃圾转运站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施"⟩
theorem rule_8c4495325ef9_12 (e : Evidence) :
    review check_8c4495325ef9_12 e = .missing ↔ gap check_8c4495325ef9_12 e :=
  gap_iff check_8c4495325ef9_12 e
example : tests check_8c4495325ef9_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十五条（节选）　从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位，以及机场、码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，应当按照国家有关环境卫生的规定，配套建设生活垃圾收集设施。
依明示要求办理
-/
def check_8c4495325ef9_15 : Rule := ⟨"从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位，以及机场、码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，", .instruction, "按照国家有关环境卫生的规定", "配套建设生活垃圾收集设施"⟩
theorem rule_8c4495325ef9_15 (e : Evidence) :
    review check_8c4495325ef9_15 e = .missing ↔ gap check_8c4495325ef9_15 e :=
  gap_iff check_8c4495325ef9_15 e
example : tests check_8c4495325ef9_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第九条（节选）　县级以上人民政府及有关部门应当按照有关规划，统筹安排电力建设用地，
依明示要求办理
-/
def check_4fd6db380f87_9 : Rule := ⟨"县级以上人民政府及有关部门", .instruction, "按照有关规划", "统筹安排电力建设用地"⟩
theorem rule_4fd6db380f87_9 (e : Evidence) :
    review check_4fd6db380f87_9 e = .missing ↔ gap check_4fd6db380f87_9 e :=
  gap_iff check_4fd6db380f87_9 e
example : tests check_4fd6db380f87_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第二十八条（节选）　畜禽定点屠宰厂（场）应当按照国家统计调查制度的要求，建立信息报送制度，
依明示要求办理
-/
def check_68a00af2e0b4_28 : Rule := ⟨"畜禽定点屠宰厂（场）", .instruction, "按照国家统计调查制度的要求", "建立信息报送制度"⟩
theorem rule_68a00af2e0b4_28 (e : Evidence) :
    review check_68a00af2e0b4_28 e = .missing ↔ gap check_68a00af2e0b4_28 e :=
  gap_iff check_68a00af2e0b4_28 e
example : tests check_68a00af2e0b4_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第十六条（节选）　省、设区的市信用信息工作机构应当按照国家和本省相关标准，建设、运行本级信用信息共享平台和信用门户网站，
依明示要求办理
-/
def check_4f2315f8572f_16 : Rule := ⟨"省、设区的市信用信息工作机构", .instruction, "按照国家和本省相关标准", "建设、运行本级信用信息共享平台和信用门户网站"⟩
theorem rule_4f2315f8572f_16 (e : Evidence) :
    review check_4f2315f8572f_16 e = .missing ↔ gap check_4f2315f8572f_16 e :=
  gap_iff check_4f2315f8572f_16 e
example : tests check_4f2315f8572f_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十九条（节选）　公园、旅游景点、影剧院、体育场馆、商场、机场、车站等公共场所的管理单位，应当根据各自特点，开展公益性科普知识宣传。
根据实际情况办理
-/
def check_e3264b2340ff_29 : Rule := ⟨"公园、旅游景点、影剧院、体育场馆、商场、机场、车站等公共场所的管理单位，", .circumstance, "根据各自特点", "开展公益性科普知识宣传"⟩
theorem rule_e3264b2340ff_29 (e : Evidence) :
    review check_e3264b2340ff_29 e = .missing ↔ gap check_e3264b2340ff_29 e :=
  gap_iff check_e3264b2340ff_29 e
example : tests check_e3264b2340ff_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第十九条（节选）　新建、改建、扩建建设项目，建设单位应当根据工程建设内容制定节水措施方案，配套建设节水设施。
依明示要求办理
-/
def check_d0ebfe740a93_19 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", .instruction, "根据工程建设内容制定节水措施方案", "配套建设节水设施"⟩
theorem rule_d0ebfe740a93_19 (e : Evidence) :
    review check_d0ebfe740a93_19 e = .missing ↔ gap check_d0ebfe740a93_19 e :=
  gap_iff check_d0ebfe740a93_19 e
example : tests check_d0ebfe740a93_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第二十条（节选）　县级以上人民政府及其有关部门应当根据当地经济发展条件和水资源状况，引导农业生产经营主体合理调整种植养殖结构和农业用水结构，
根据实际情况办理
-/
def check_d0ebfe740a93_20 : Rule := ⟨"县级以上人民政府及其有关部门", .circumstance, "根据当地经济发展条件和水资源状况", "引导农业生产经营主体合理调整种植养殖结构和农业用水结构"⟩
theorem rule_d0ebfe740a93_20 (e : Evidence) :
    review check_d0ebfe740a93_20 e = .missing ↔ gap check_d0ebfe740a93_20 e :=
  gap_iff check_d0ebfe740a93_20 e
example : tests check_d0ebfe740a93_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第四条（节选）　审计部门每年应当根据《中华人民共和国审计法》的规定，制定财政预算执行情况及其他财政收支情况年度审计计划，
依明示要求办理
-/
def check_e77297139ef6_4 : Rule := ⟨"审计部门每年", .instruction, "根据《中华人民共和国审计法》的规定", "制定财政预算执行情况及其他财政收支情况年度审计计划"⟩
theorem rule_e77297139ef6_4 (e : Evidence) :
    review check_e77297139ef6_4 e = .missing ↔ gap check_e77297139ef6_4 e :=
  gap_iff check_e77297139ef6_4 e
example : tests check_e77297139ef6_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第三条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处和村民委员会、居民委员会对可能发生的暴雨、洪涝、崩塌、滑坡、泥石流等自然灾害，应当根据灾害风险等级评估情况，依法编制防灾避险转移应急预案，
根据实际情况办理
-/
def check_566e97c064b0_3 : Rule := ⟨"县（市、区）人民政府、乡（镇）人民政府、街道办事处和村民委员会、居民委员会对可能发生的暴雨、洪涝、崩塌、滑坡、泥石流等自然灾害，", .circumstance, "根据灾害风险等级评估情况", "依法编制防灾避险转移应急预案"⟩
theorem rule_566e97c064b0_3 (e : Evidence) :
    review check_566e97c064b0_3 e = .missing ↔ gap check_566e97c064b0_3 e :=
  gap_iff check_566e97c064b0_3 e
example : tests check_566e97c064b0_3 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三十七条（节选）　县（市、区）市场监督管理部门应当按照食品安全年度监督管理计划，制定实施方案，
依明示要求办理
-/
def check_24bcf4fbd2f5_37 : Rule := ⟨"县（市、区）市场监督管理部门", .instruction, "按照食品安全年度监督管理计划", "制定实施方案"⟩
theorem rule_24bcf4fbd2f5_37 (e : Evidence) :
    review check_24bcf4fbd2f5_37 e = .missing ↔ gap check_24bcf4fbd2f5_37 e :=
  gap_iff check_24bcf4fbd2f5_37 e
example : tests check_24bcf4fbd2f5_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第三十七条（节选）　无法避免穿越饮用水水源二级保护区的铁路、公路、输气、输变电、调水工程的建设项目，项目建设单位应当按照《中华人民共和国生态环境法典》等相关法律法规和技术规范要求，提出建设项目穿越饮用水水源保护区的生态环境保护措施，
依明示要求办理
-/
def check_0d6822fc71dd_37 : Rule := ⟨"无法避免穿越饮用水水源二级保护区的铁路、公路、输气、输变电、调水工程的建设项目，项目建设单位", .instruction, "按照《中华人民共和国生态环境法典》等相关法律法规和技术规范要求", "提出建设项目穿越饮用水水源保护区的生态环境保护措施"⟩
theorem rule_0d6822fc71dd_37 (e : Evidence) :
    review check_0d6822fc71dd_37 e = .missing ↔ gap check_0d6822fc71dd_37 e :=
  gap_iff check_0d6822fc71dd_37 e
example : tests check_0d6822fc71dd_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
