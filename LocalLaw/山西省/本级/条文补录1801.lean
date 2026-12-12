import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第十八条（节选）　宁武、静乐、岚县、娄烦县人民政府应当按照法律法规的有关规定，建设城市污水处理设施和垃圾处理厂，
依明示要求办理
-/
def check_8e94426cd2ad_18 : Rule := ⟨"宁武、静乐、岚县、娄烦县人民政府", .instruction, "按照法律法规的有关规定", "建设城市污水处理设施和垃圾处理厂"⟩
theorem rule_8e94426cd2ad_18 (e : Evidence) :
    review check_8e94426cd2ad_18 e = .missing ↔ gap check_8e94426cd2ad_18 e :=
  gap_iff check_8e94426cd2ad_18 e
example : tests check_8e94426cd2ad_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十八条（节选）　五台县人民政府、繁峙县人民政府、五台山管委会应当根据文物保护、生态环境保护和安全管理需要，科学确定游客最大承载量、机动车最大容量。
根据实际情况办理
-/
def check_92055c2e7f47_28 : Rule := ⟨"五台县人民政府、繁峙县人民政府、五台山管委会", .circumstance, "根据文物保护、生态环境保护和安全管理需要", "科学确定游客最大承载量、机动车最大容量"⟩
theorem rule_92055c2e7f47_28 (e : Evidence) :
    review check_92055c2e7f47_28 e = .missing ↔ gap check_92055c2e7f47_28 e :=
  gap_iff check_92055c2e7f47_28 e
example : tests check_92055c2e7f47_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第十一条（节选）　县级以上人民政府应当按照国家有关规定，优化工程建设项目审批流程，
依明示要求办理
-/
def check_1d01b2bea735_11 : Rule := ⟨"县级以上人民政府", .instruction, "按照国家有关规定", "优化工程建设项目审批流程"⟩
theorem rule_1d01b2bea735_11 (e : Evidence) :
    review check_1d01b2bea735_11 e = .missing ↔ gap check_1d01b2bea735_11 e :=
  gap_iff check_1d01b2bea735_11 e
example : tests check_1d01b2bea735_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第十八条（节选）　本省在国家授权的税额幅度内确定税率标准的，应当根据本省实际情况，公开征求纳税人意见，
根据实际情况办理
-/
def check_1d01b2bea735_18 : Rule := ⟨"本省在国家授权的税额幅度内确定税率标准的，", .circumstance, "根据本省实际情况", "公开征求纳税人意见"⟩
theorem rule_1d01b2bea735_18 (e : Evidence) :
    review check_1d01b2bea735_18 e = .missing ↔ gap check_1d01b2bea735_18 e :=
  gap_iff check_1d01b2bea735_18 e
example : tests check_1d01b2bea735_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第九条（节选）　供热主管部门应当根据供热专项规划，统筹安排热源建设和管网布局。
依明示要求办理
-/
def check_e238e6cd1021_9 : Rule := ⟨"供热主管部门", .instruction, "根据供热专项规划", "统筹安排热源建设和管网布局"⟩
theorem rule_e238e6cd1021_9 (e : Evidence) :
    review check_e238e6cd1021_9 e = .missing ↔ gap check_e238e6cd1021_9 e :=
  gap_iff check_e238e6cd1021_9 e
example : tests check_e238e6cd1021_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第十条（节选）　雁门关农牧交错带内县（市、区）人民政府应当依据法律法规，合理划定禁养区范围。
依明示要求办理
-/
def check_a060a236c9e1_10 : Rule := ⟨"雁门关农牧交错带内县（市、区）人民政府", .instruction, "依据法律法规", "合理划定禁养区范围"⟩
theorem rule_a060a236c9e1_10 (e : Evidence) :
    review check_a060a236c9e1_10 e = .missing ↔ gap check_a060a236c9e1_10 e :=
  gap_iff check_a060a236c9e1_10 e
example : tests check_a060a236c9e1_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四十一条（节选）　信息系统的运营、使用单位应当根据国家和省有关规定，确定信息系统的安全等级，
依明示要求办理
-/
def check_5116096802ad_41 : Rule := ⟨"信息系统的运营、使用单位", .instruction, "根据国家和省有关规定", "确定信息系统的安全等级"⟩
theorem rule_5116096802ad_41 (e : Evidence) :
    review check_5116096802ad_41 e = .missing ↔ gap check_5116096802ad_41 e :=
  gap_iff check_5116096802ad_41 e
example : tests check_5116096802ad_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第十九条（节选）　幼儿园、中小学校、中等职业学校、高等院校应当根据幼儿、学生身心发展状况，配置适宜的读物，
根据实际情况办理
-/
def check_62cb0aeb1fbb_19 : Rule := ⟨"幼儿园、中小学校、中等职业学校、高等院校", .circumstance, "根据幼儿、学生身心发展状况", "配置适宜的读物"⟩
theorem rule_62cb0aeb1fbb_19 (e : Evidence) :
    review check_62cb0aeb1fbb_19 e = .missing ↔ gap check_62cb0aeb1fbb_19 e :=
  gap_iff check_62cb0aeb1fbb_19 e
example : tests check_62cb0aeb1fbb_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第三十一条（节选）　政府设立的公共图书馆应当根据少年儿童的特点，配备相应的文献信息、设施设备、专业人员，
根据实际情况办理
-/
def check_64d1420e8d2b_31 : Rule := ⟨"政府设立的公共图书馆", .circumstance, "根据少年儿童的特点", "配备相应的文献信息、设施设备、专业人员"⟩
theorem rule_64d1420e8d2b_31 (e : Evidence) :
    review check_64d1420e8d2b_31 e = .missing ↔ gap check_64d1420e8d2b_31 e :=
  gap_iff check_64d1420e8d2b_31 e
example : tests check_64d1420e8d2b_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第五十四条（节选）　乡（镇）人民政府应当根据本地实际，编制和实施乡道、村道的大中修养护工程计划，
根据实际情况办理
-/
def check_42190a381f1e_54 : Rule := ⟨"乡（镇）人民政府", .circumstance, "根据本地实际", "编制和实施乡道、村道的大中修养护工程计划"⟩
theorem rule_42190a381f1e_54 (e : Evidence) :
    review check_42190a381f1e_54 e = .missing ↔ gap check_42190a381f1e_54 e :=
  gap_iff check_42190a381f1e_54 e
example : tests check_42190a381f1e_54 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第二十二条（节选）　省人民政府发展和改革、工业和信息化等部门应当根据全省战略性新兴产业生产力布局，坚持产业差异化发展原则，
根据实际情况办理
-/
def check_2a89dd8dc4c4_22 : Rule := ⟨"省人民政府发展和改革、工业和信息化等部门", .circumstance, "根据全省战略性新兴产业生产力布局", "坚持产业差异化发展原则"⟩
theorem rule_2a89dd8dc4c4_22 (e : Evidence) :
    review check_2a89dd8dc4c4_22 e = .missing ↔ gap check_2a89dd8dc4c4_22 e :=
  gap_iff check_2a89dd8dc4c4_22 e
example : tests check_2a89dd8dc4c4_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十八条（节选）　历史文化名城、名镇、名村和街区应当按照保护规划，严格保护环境协调区的自然山水、田园风貌、生态环境、景观视廊、建筑高度，
依明示要求办理
-/
def check_19d203796cb7_38 : Rule := ⟨"历史文化名城、名镇、名村和街区", .instruction, "按照保护规划", "严格保护环境协调区的自然山水、田园风貌、生态环境、景观视廊、建筑高度"⟩
theorem rule_19d203796cb7_38 (e : Evidence) :
    review check_19d203796cb7_38 e = .missing ↔ gap check_19d203796cb7_38 e :=
  gap_iff check_19d203796cb7_38 e
example : tests check_19d203796cb7_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第十一条（节选）　在哲学社会科学普及周期间，各级人民政府、有关部门和单位应当结合实际，组织开展多种形式的哲学社会科学普及主题活动。
结合特定情况办理
-/
def check_2ea40d7bdc68_11 : Rule := ⟨"在哲学社会科学普及周期间，各级人民政府、有关部门和单位", .consider, "结合实际", "组织开展多种形式的哲学社会科学普及主题活动"⟩
theorem rule_2ea40d7bdc68_11 (e : Evidence) :
    review check_2ea40d7bdc68_11 e = .missing ↔ gap check_2ea40d7bdc68_11 e :=
  gap_iff check_2ea40d7bdc68_11 e
example : tests check_2ea40d7bdc68_11 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第十六条（节选）　煤矸石、粉煤灰、赤泥、冶炼渣、脱硫石膏等工业固体废物和危险废物的贮存、处置、利用单位，应当按照相关标准要求，建设防渗漏、防流失、防扬散等设施，
依明示要求办理
-/
def check_a3f3f8843a0e_16 : Rule := ⟨"煤矸石、粉煤灰、赤泥、冶炼渣、脱硫石膏等工业固体废物和危险废物的贮存、处置、利用单位，", .instruction, "按照相关标准要求", "建设防渗漏、防流失、防扬散等设施"⟩
theorem rule_a3f3f8843a0e_16 (e : Evidence) :
    review check_a3f3f8843a0e_16 e = .missing ↔ gap check_a3f3f8843a0e_16 e :=
  gap_iff check_a3f3f8843a0e_16 e
example : tests check_a3f3f8843a0e_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第三十六条（节选）　土壤污染重点监管单位应当按照相关法律、法规和标准规范的要求，开展突发土壤污染事件风险评估，
依明示要求办理
-/
def check_a3f3f8843a0e_36 : Rule := ⟨"土壤污染重点监管单位", .instruction, "按照相关法律、法规和标准规范的要求", "开展突发土壤污染事件风险评估"⟩
theorem rule_a3f3f8843a0e_36 (e : Evidence) :
    review check_a3f3f8843a0e_36 e = .missing ↔ gap check_a3f3f8843a0e_36 e :=
  gap_iff check_a3f3f8843a0e_36 e
example : tests check_a3f3f8843a0e_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十一条（节选）　设区的市、县（市、区）人民政府市容环境卫生主管部门和农村垃圾管理部门应当根据本行政区域生活垃圾治理专项规划，制定生活垃圾治理设施年度建设计划。
依明示要求办理
-/
def check_87fdbc05e6f0_11 : Rule := ⟨"设区的市、县（市、区）人民政府市容环境卫生主管部门和农村垃圾管理部门", .instruction, "根据本行政区域生活垃圾治理专项规划", "制定生活垃圾治理设施年度建设计划"⟩
theorem rule_87fdbc05e6f0_11 (e : Evidence) :
    review check_87fdbc05e6f0_11 e = .missing ↔ gap check_87fdbc05e6f0_11 e :=
  gap_iff check_87fdbc05e6f0_11 e
example : tests check_87fdbc05e6f0_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第二十三条（节选）　设区的市、县（市、区）人民政府公安机关交通管理部门和市容环境卫生主管部门应当根据当地交通状况，科学合理确定生活垃圾的运输时间和路线，
根据实际情况办理
-/
def check_87fdbc05e6f0_23 : Rule := ⟨"设区的市、县（市、区）人民政府公安机关交通管理部门和市容环境卫生主管部门", .circumstance, "根据当地交通状况", "科学合理确定生活垃圾的运输时间和路线"⟩
theorem rule_87fdbc05e6f0_23 (e : Evidence) :
    review check_87fdbc05e6f0_23 e = .missing ↔ gap check_87fdbc05e6f0_23 e :=
  gap_iff check_87fdbc05e6f0_23 e
example : tests check_87fdbc05e6f0_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第四十二条（节选）　住房城乡建设、市容环境卫生、交通运输、自然资源等有关部门，应当根据本级人民政府确定的职责，做好扬尘污染防治工作。
依明示要求办理
-/
def check_224eedd27f0b_42 : Rule := ⟨"住房城乡建设、市容环境卫生、交通运输、自然资源等有关部门，", .instruction, "根据本级人民政府确定的职责", "做好扬尘污染防治工作"⟩
theorem rule_224eedd27f0b_42 (e : Evidence) :
    review check_224eedd27f0b_42 e = .missing ↔ gap check_224eedd27f0b_42 e :=
  gap_iff check_224eedd27f0b_42 e
example : tests check_224eedd27f0b_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第十七条（节选）　各级人民政府及其有关部门、相关企业事业单位应当根据国防动员的需要，保障与国防密切相关的建设项目、产品和设施符合国防要求。
根据实际情况办理
-/
def check_c3ed34ecc74f_17 : Rule := ⟨"各级人民政府及其有关部门、相关企业事业单位", .circumstance, "根据国防动员的需要", "保障与国防密切相关的建设项目、产品和设施符合国防要求"⟩
theorem rule_c3ed34ecc74f_17 (e : Evidence) :
    review check_c3ed34ecc74f_17 e = .missing ↔ gap check_c3ed34ecc74f_17 e :=
  gap_iff check_c3ed34ecc74f_17 e
example : tests check_c3ed34ecc74f_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二十条（节选）　设区的市、县（市）人民政府自然资源主管部门应当按照规定编制年度建设用地供应计划，征求有关单位意见，
依明示要求办理
-/
def check_d2a70db78af1_20 : Rule := ⟨"设区的市、县（市）人民政府自然资源主管部门", .instruction, "按照规定编制年度建设用地供应计划", "征求有关单位意见"⟩
theorem rule_d2a70db78af1_20 (e : Evidence) :
    review check_d2a70db78af1_20 e = .missing ↔ gap check_d2a70db78af1_20 e :=
  gap_iff check_d2a70db78af1_20 e
example : tests check_d2a70db78af1_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第二十六条（节选）　用人单位应当根据女职工需要，配备女职工卫生室、哺乳室、孕妇休息室等妇幼保健设施，
根据实际情况办理
-/
def check_fac3b17b4d69_26 : Rule := ⟨"用人单位", .circumstance, "根据女职工需要", "配备女职工卫生室、哺乳室、孕妇休息室等妇幼保健设施"⟩
theorem rule_fac3b17b4d69_26 (e : Evidence) :
    review check_fac3b17b4d69_26 e = .missing ↔ gap check_fac3b17b4d69_26 e :=
  gap_iff check_fac3b17b4d69_26 e
example : tests check_fac3b17b4d69_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十五条（节选）　企业、事业单位、社会组织应当按照合法、有序、公开、公正的原则，建立以职工代表大会为基本形式的民主管理制度，
依明示要求办理
-/
def check_d71271ee31c6_25 : Rule := ⟨"企业、事业单位、社会组织", .instruction, "按照合法、有序、公开、公正的原则", "建立以职工代表大会为基本形式的民主管理制度"⟩
theorem rule_d71271ee31c6_25 (e : Evidence) :
    review check_d71271ee31c6_25 e = .missing ↔ gap check_d71271ee31c6_25 e :=
  gap_iff check_d71271ee31c6_25 e
example : tests check_d71271ee31c6_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第三十一条（节选）　省、设区的市人民政府应当根据国家有关规定，保证对公办高等学校的财政拨款总量逐步增长，
依明示要求办理
-/
def check_ebe976809862_31 : Rule := ⟨"省、设区的市人民政府", .instruction, "根据国家有关规定", "保证对公办高等学校的财政拨款总量逐步增长"⟩
theorem rule_ebe976809862_31 (e : Evidence) :
    review check_ebe976809862_31 e = .missing ↔ gap check_ebe976809862_31 e :=
  gap_iff check_ebe976809862_31 e
example : tests check_ebe976809862_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第九条（节选）　设区的市、县（市、区）人民政府农业农村主管部门应当结合当地实际，制定本地区小杂粮产业发展专项规划。
结合特定情况办理
-/
def check_8ff6659734f8_9 : Rule := ⟨"设区的市、县（市、区）人民政府农业农村主管部门", .consider, "结合当地实际", "制定本地区小杂粮产业发展专项规划"⟩
theorem rule_8ff6659734f8_9 (e : Evidence) :
    review check_8ff6659734f8_9 e = .missing ↔ gap check_8ff6659734f8_9 e :=
  gap_iff check_8ff6659734f8_9 e
example : tests check_8ff6659734f8_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第十二条（节选）　开发区管理机构应当按照优化协同高效的原则，科学合理设置内设机构。
依明示要求办理
-/
def check_ce976d69f611_12 : Rule := ⟨"开发区管理机构", .instruction, "按照优化协同高效的原则", "科学合理设置内设机构"⟩
theorem rule_ce976d69f611_12 (e : Evidence) :
    review check_ce976d69f611_12 e = .missing ↔ gap check_ce976d69f611_12 e :=
  gap_iff check_ce976d69f611_12 e
example : tests check_ce976d69f611_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第二十五条（节选）　开发区应当按照资源节约和环境保护要求，严格执行入区项目准入标准，
依明示要求办理
-/
def check_ce976d69f611_25 : Rule := ⟨"开发区", .instruction, "按照资源节约和环境保护要求", "严格执行入区项目准入标准"⟩
theorem rule_ce976d69f611_25 (e : Evidence) :
    review check_ce976d69f611_25 e = .missing ↔ gap check_ce976d69f611_25 e :=
  gap_iff check_ce976d69f611_25 e
example : tests check_ce976d69f611_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第九条（节选）　整沟治理应当根据地形坡度和自然植被条件，实施封育保护、坡耕地综合整治、塬面治理保护，
根据实际情况办理
-/
def check_7fc4d16f0a1f_9 : Rule := ⟨"整沟治理", .circumstance, "根据地形坡度和自然植被条件", "实施封育保护、坡耕地综合整治、塬面治理保护"⟩
theorem rule_7fc4d16f0a1f_9 (e : Evidence) :
    review check_7fc4d16f0a1f_9 e = .missing ↔ gap check_7fc4d16f0a1f_9 e :=
  gap_iff check_7fc4d16f0a1f_9 e
example : tests check_7fc4d16f0a1f_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三十条（节选）　对考古发掘中发现的具有重要价值的遗迹，省人民政府文物行政部门应当根据文物保护的要求，确定原址保护、迁移异地保护等保护措施。
依明示要求办理
-/
def check_b8ccdbd0218a_30 : Rule := ⟨"对考古发掘中发现的具有重要价值的遗迹，省人民政府文物行政部门", .instruction, "根据文物保护的要求", "确定原址保护、迁移异地保护等保护措施"⟩
theorem rule_b8ccdbd0218a_30 (e : Evidence) :
    review check_b8ccdbd0218a_30 e = .missing ↔ gap check_b8ccdbd0218a_30 e :=
  gap_iff check_b8ccdbd0218a_30 e
example : tests check_b8ccdbd0218a_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第十六条（节选）　机场、车站、酒店、景区等应当按照国家和省有关规定，提供医疗救护、商品零售、休闲休憩、行李寄存、商品寄递等服务。
依明示要求办理
-/
def check_42fac611b41c_16 : Rule := ⟨"机场、车站、酒店、景区等", .instruction, "按照国家和省有关规定", "提供医疗救护、商品零售、休闲休憩、行李寄存、商品寄递等服务"⟩
theorem rule_42fac611b41c_16 (e : Evidence) :
    review check_42fac611b41c_16 e = .missing ↔ gap check_42fac611b41c_16 e :=
  gap_iff check_42fac611b41c_16 e
example : tests check_42fac611b41c_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第三十七条（节选）　旅游高峰期间，公安机关交通管理部门应当根据道路和交通流量的具体情况，采取疏导、管制措施，
根据实际情况办理
-/
def check_42fac611b41c_37 : Rule := ⟨"旅游高峰期间，公安机关交通管理部门", .circumstance, "根据道路和交通流量的具体情况", "采取疏导、管制措施"⟩
theorem rule_42fac611b41c_37 (e : Evidence) :
    review check_42fac611b41c_37 e = .missing ↔ gap check_42fac611b41c_37 e :=
  gap_iff check_42fac611b41c_37 e
example : tests check_42fac611b41c_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二十五条（节选）　旅游景区、景点应当按照国家标准，合理设置停车场、公厕、环卫和通讯设施、残疾人无障碍通道、紧急救援和游客中心，
依明示要求办理
-/
def check_d1eefdaebe9d_25 : Rule := ⟨"旅游景区、景点", .instruction, "按照国家标准", "合理设置停车场、公厕、环卫和通讯设施、残疾人无障碍通道、紧急救援和游客中心"⟩
theorem rule_d1eefdaebe9d_25 (e : Evidence) :
    review check_d1eefdaebe9d_25 e = .missing ↔ gap check_d1eefdaebe9d_25 e :=
  gap_iff check_d1eefdaebe9d_25 e
example : tests check_d1eefdaebe9d_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二十六条（节选）　各级机关应当根据国家和省有关规定，做好本机关的公务接待工作。
依明示要求办理
-/
def check_4f43aa8b1966_26 : Rule := ⟨"各级机关", .instruction, "根据国家和省有关规定", "做好本机关的公务接待工作"⟩
theorem rule_4f43aa8b1966_26 (e : Evidence) :
    review check_4f43aa8b1966_26 e = .missing ↔ gap check_4f43aa8b1966_26 e :=
  gap_iff check_4f43aa8b1966_26 e
example : tests check_4f43aa8b1966_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第十一条（节选）　编制城市详细规划和镇详细规划，应当按照民用建筑节能的要求，确定建筑的布局、形状和朝向。
依明示要求办理
-/
def check_fe8bf1208709_11 : Rule := ⟨"编制城市详细规划和镇详细规划，", .instruction, "按照民用建筑节能的要求", "确定建筑的布局、形状和朝向"⟩
theorem rule_fe8bf1208709_11 (e : Evidence) :
    review check_fe8bf1208709_11 e = .missing ↔ gap check_fe8bf1208709_11 e :=
  gap_iff check_fe8bf1208709_11 e
example : tests check_fe8bf1208709_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三十六条（节选）　省人民政府建设主管部门应当根据公共建筑的类型和能耗统计情况，制定公共建筑的能耗定额。
根据实际情况办理
-/
def check_fe8bf1208709_36 : Rule := ⟨"省人民政府建设主管部门", .circumstance, "根据公共建筑的类型和能耗统计情况", "制定公共建筑的能耗定额"⟩
theorem rule_fe8bf1208709_36 (e : Evidence) :
    review check_fe8bf1208709_36 e = .missing ↔ gap check_fe8bf1208709_36 e :=
  gap_iff check_fe8bf1208709_36 e
example : tests check_fe8bf1208709_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第二十四条（节选）　市、县（市、区）人民政府水行政主管部门应当依据流域、泉域、区域综合规划和水中长期供求规划，制定径流调蓄计划和水量分配方案，
依明示要求办理
-/
def check_1afa8a0a96d5_24 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .instruction, "依据流域、泉域、区域综合规划和水中长期供求规划", "制定径流调蓄计划和水量分配方案"⟩
theorem rule_1afa8a0a96d5_24 (e : Evidence) :
    review check_1afa8a0a96d5_24 e = .missing ↔ gap check_1afa8a0a96d5_24 e :=
  gap_iff check_1afa8a0a96d5_24 e
example : tests check_1afa8a0a96d5_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十一条（节选）　永久性生态公益林的划定应当依据全省永久性生态公益林保护总体规划，坚持生态优先、统一规划、国有为主、集中连片的原则，
依明示要求办理
-/
def check_52ff6c746df4_11 : Rule := ⟨"永久性生态公益林的划定", .instruction, "依据全省永久性生态公益林保护总体规划", "坚持生态优先、统一规划、国有为主、集中连片的原则"⟩
theorem rule_52ff6c746df4_11 (e : Evidence) :
    review check_52ff6c746df4_11 e = .missing ↔ gap check_52ff6c746df4_11 e :=
  gap_iff check_52ff6c746df4_11 e
example : tests check_52ff6c746df4_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十六条（节选）　县级人民政府林业主管部门和省、设区的市直属国有林管理机构，应当依据全省永久性生态公益林保护总体规划和批准的划定意见，编制永久性生态公益林保护实施方案，
根据实际情况办理
-/
def check_52ff6c746df4_16 : Rule := ⟨"县级人民政府林业主管部门和省、设区的市直属国有林管理机构，", .circumstance, "依据全省永久性生态公益林保护总体规划和批准的划定意见", "编制永久性生态公益林保护实施方案"⟩
theorem rule_52ff6c746df4_16 (e : Evidence) :
    review check_52ff6c746df4_16 e = .missing ↔ gap check_52ff6c746df4_16 e :=
  gap_iff check_52ff6c746df4_16 e
example : tests check_52ff6c746df4_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第九条（节选）　建设单位应当按照规划设计要求，配套建设社区居家养老服务设施。
依明示要求办理
-/
def check_c63211af4537_9 : Rule := ⟨"建设单位", .instruction, "按照规划设计要求", "配套建设社区居家养老服务设施"⟩
theorem rule_c63211af4537_9 (e : Evidence) :
    review check_c63211af4537_9 e = .missing ↔ gap check_c63211af4537_9 e :=
  gap_iff check_c63211af4537_9 e
example : tests check_c63211af4537_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府应当根据经济林生产规模，规划建设区域性交易市场。
根据实际情况办理
-/
def check_9ec36233b1da_19 : Rule := ⟨"设区的市、县（市、区）人民政府", .circumstance, "根据经济林生产规模", "规划建设区域性交易市场"⟩
theorem rule_9ec36233b1da_19 (e : Evidence) :
    review check_9ec36233b1da_19 e = .missing ↔ gap check_9ec36233b1da_19 e :=
  gap_iff check_9ec36233b1da_19 e
example : tests check_9ec36233b1da_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第二十一条（节选）　邮政企业应当根据要求，提供准确、完备的服务成本数据和其他有关资料。
依明示要求办理
-/
def check_0a109722ec7b_21 : Rule := ⟨"邮政企业", .instruction, "根据要求", "提供准确、完备的服务成本数据和其他有关资料"⟩
theorem rule_0a109722ec7b_21 (e : Evidence) :
    review check_0a109722ec7b_21 e = .missing ↔ gap check_0a109722ec7b_21 e :=
  gap_iff check_0a109722ec7b_21 e
example : tests check_0a109722ec7b_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第十八条（节选）　县级以上人民政府应当根据非物质文化遗产的不同状况和特点，实行分类保护，
根据实际情况办理
-/
def check_44f8e6b58630_18 : Rule := ⟨"县级以上人民政府", .circumstance, "根据非物质文化遗产的不同状况和特点", "实行分类保护"⟩
theorem rule_44f8e6b58630_18 (e : Evidence) :
    review check_44f8e6b58630_18 e = .missing ↔ gap check_44f8e6b58630_18 e :=
  gap_iff check_44f8e6b58630_18 e
example : tests check_44f8e6b58630_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十五条（节选）　各级人民政府及有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等应当结合实际，组织、举办多种形式的预防未成年人犯罪宣传教育活动。
结合特定情况办理
-/
def check_e2e5ce352c7f_15 : Rule := ⟨"各级人民政府及有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等", .consider, "结合实际", "组织、举办多种形式的预防未成年人犯罪宣传教育活动"⟩
theorem rule_e2e5ce352c7f_15 (e : Evidence) :
    review check_e2e5ce352c7f_15 e = .missing ↔ gap check_e2e5ce352c7f_15 e :=
  gap_iff check_e2e5ce352c7f_15 e
example : tests check_e2e5ce352c7f_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十九条（节选）　国家机关、国有公司、企业、事业单位、人民团体应当结合本单位的实际和特点，开展以预防职务犯罪为主要内容的廉政文化建设，
结合特定情况办理
-/
def check_cbf45a24c78a_19 : Rule := ⟨"国家机关、国有公司、企业、事业单位、人民团体", .consider, "结合本单位的实际和特点", "开展以预防职务犯罪为主要内容的廉政文化建设"⟩
theorem rule_cbf45a24c78a_19 (e : Evidence) :
    review check_cbf45a24c78a_19 e = .missing ↔ gap check_cbf45a24c78a_19 e :=
  gap_iff check_cbf45a24c78a_19 e
example : tests check_cbf45a24c78a_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
