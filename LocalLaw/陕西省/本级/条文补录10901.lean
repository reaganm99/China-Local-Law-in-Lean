import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第六条（节选）　政府部门、行业组织管理本系统、本行业继续教育工作，根据全省继续教育规划，负责本系统、本行业继续教育计划的制订和实施。
明示办理依据和办理记录
-/
def check_83f1a18ed8b6_6 : Rule :=
  ⟨"政府部门、行业组织管理本系统、本行业继续教育工作，", .standard, "根据全省继续教育规划", "负责本系统、本行业继续教育计划的制订和实施"⟩
theorem rule_83f1a18ed8b6_6 (e : Evidence) :
    review check_83f1a18ed8b6_6 e = .recorded ↔ e.scope check_83f1a18ed8b6_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_83f1a18ed8b6_6 e = .yes ∧ e.record check_83f1a18ed8b6_6.action = .yes ∧
      e.follows check_83f1a18ed8b6_6.basis check_83f1a18ed8b6_6.action = .yes :=
  recorded_iff check_83f1a18ed8b6_6 e
example : tests check_83f1a18ed8b6_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十五条（节选）　乡村规划的变更按照本条例第十二条、第十三条规定的程序办理。
明示办理依据和办理记录
-/
def check_8cf4d2f42fa4_15 : Rule :=
  ⟨"乡村规划的变更", .standard, "按照本条例第十二条、第十三条规定的程序", "办理"⟩
theorem rule_8cf4d2f42fa4_15 (e : Evidence) :
    review check_8cf4d2f42fa4_15 e = .recorded ↔ e.scope check_8cf4d2f42fa4_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8cf4d2f42fa4_15 e = .yes ∧ e.record check_8cf4d2f42fa4_15.action = .yes ∧
      e.follows check_8cf4d2f42fa4_15.basis check_8cf4d2f42fa4_15.action = .yes :=
  recorded_iff check_8cf4d2f42fa4_15 e
example : tests check_8cf4d2f42fa4_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十五条（节选）　常务委员会任命的省人民政府组成人员、省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长，根据常务委员会工作计划向常务委员会报告履职情况。
明示办理依据和办理记录
-/
def check_52d9ef2a5f71_35 : Rule :=
  ⟨"常务委员会任命的省人民政府组成人员、省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长，", .standard, "根据常务委员会工作计划", "向常务委员会报告履职情况"⟩
theorem rule_52d9ef2a5f71_35 (e : Evidence) :
    review check_52d9ef2a5f71_35 e = .recorded ↔ e.scope check_52d9ef2a5f71_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_52d9ef2a5f71_35 e = .yes ∧ e.record check_52d9ef2a5f71_35.action = .yes ∧
      e.follows check_52d9ef2a5f71_35.basis check_52d9ef2a5f71_35.action = .yes :=
  recorded_iff check_52d9ef2a5f71_35 e
example : tests check_52d9ef2a5f71_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第八条（节选）　企业事业单位根据需要设立人民调解委员会。
所据情况和办理记录
-/
def check_5f75d21c9deb_8 : Rule :=
  ⟨"企业事业单位", .circumstance, "根据需要", "设立人民调解委员会"⟩
theorem rule_5f75d21c9deb_8 (e : Evidence) :
    review check_5f75d21c9deb_8 e = .recorded ↔ e.scope check_5f75d21c9deb_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5f75d21c9deb_8 e = .yes ∧ e.record check_5f75d21c9deb_8.action = .yes ∧
      e.follows check_5f75d21c9deb_8.basis check_5f75d21c9deb_8.action = .yes :=
  recorded_iff check_5f75d21c9deb_8 e
example : tests check_5f75d21c9deb_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第三条（节选）　本省各级检察机关、行政监察部门根据本条例和各自的职权范围，受理公民的举报。
明示办理依据和办理记录
-/
def check_b7a54b5d0b4a_3 : Rule :=
  ⟨"本省各级检察机关、行政监察部门", .standard, "根据本条例和各自的职权范围", "受理公民的举报"⟩
theorem rule_b7a54b5d0b4a_3 (e : Evidence) :
    review check_b7a54b5d0b4a_3 e = .recorded ↔ e.scope check_b7a54b5d0b4a_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b7a54b5d0b4a_3 e = .yes ∧ e.record check_b7a54b5d0b4a_3.action = .yes ∧
      e.follows check_b7a54b5d0b4a_3.basis check_b7a54b5d0b4a_3.action = .yes :=
  recorded_iff check_b7a54b5d0b4a_3 e
example : tests check_b7a54b5d0b4a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第七条（节选）　县级以上人民政府有关部门，按照各自的职责，负责出租汽车有关的管理工作。
授权范围和办理记录
-/
def check_10a1aa0ae19d_7 : Rule :=
  ⟨"县级以上人民政府有关部门，", .authorization, "按照各自的职责", "负责出租汽车有关的管理工作"⟩
theorem rule_10a1aa0ae19d_7 (e : Evidence) :
    review check_10a1aa0ae19d_7 e = .recorded ↔ e.scope check_10a1aa0ae19d_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_10a1aa0ae19d_7 e = .yes ∧ e.record check_10a1aa0ae19d_7.action = .yes ∧
      e.follows check_10a1aa0ae19d_7.basis check_10a1aa0ae19d_7.action = .yes :=
  recorded_iff check_10a1aa0ae19d_7 e
example : tests check_10a1aa0ae19d_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三条（节选）　对国家机关、事业组织、社会团体遵守社会保险方面的法律、法规的监督检查，依照本条例执行。
明示办理依据和办理记录
-/
def check_f5b1dab6d0c9_3 : Rule :=
  ⟨"对国家机关、事业组织、社会团体遵守社会保险方面的法律、法规的监督检查，", .standard, "依照本条例", "执行"⟩
theorem rule_f5b1dab6d0c9_3 (e : Evidence) :
    review check_f5b1dab6d0c9_3 e = .recorded ↔ e.scope check_f5b1dab6d0c9_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f5b1dab6d0c9_3 e = .yes ∧ e.record check_f5b1dab6d0c9_3.action = .yes ∧
      e.follows check_f5b1dab6d0c9_3.basis check_f5b1dab6d0c9_3.action = .yes :=
  recorded_iff check_f5b1dab6d0c9_3 e
example : tests check_f5b1dab6d0c9_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第四十九条（节选）　省生态环境主管部门会同工业和信息化、市场监督管理等主管部门根据本省生态环境质量状况和经济技术条件，制定固体废物污染防治的地方控制标准和技术规范。
明示办理依据和办理记录
-/
def check_6f3bf14badb0_49 : Rule :=
  ⟨"省生态环境主管部门会同工业和信息化、市场监督管理等主管部门", .standard, "根据本省生态环境质量状况和经济技术条件", "制定固体废物污染防治的地方控制标准和技术规范"⟩
theorem rule_6f3bf14badb0_49 (e : Evidence) :
    review check_6f3bf14badb0_49 e = .recorded ↔ e.scope check_6f3bf14badb0_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6f3bf14badb0_49 e = .yes ∧ e.record check_6f3bf14badb0_49.action = .yes ∧
      e.follows check_6f3bf14badb0_49.basis check_6f3bf14badb0_49.action = .yes :=
  recorded_iff check_6f3bf14badb0_49 e
example : tests check_6f3bf14badb0_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第十五条（节选）　其他有关部门按照各自分工，履行地方病防治职责。
授权范围和办理记录
-/
def check_b07df037f05a_15 : Rule :=
  ⟨"其他有关部门", .authorization, "按照各自分工", "履行地方病防治职责"⟩
theorem rule_b07df037f05a_15 (e : Evidence) :
    review check_b07df037f05a_15 e = .recorded ↔ e.scope check_b07df037f05a_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b07df037f05a_15 e = .yes ∧ e.record check_b07df037f05a_15.action = .yes ∧
      e.follows check_b07df037f05a_15.basis check_b07df037f05a_15.action = .yes :=
  recorded_iff check_b07df037f05a_15 e
example : tests check_b07df037f05a_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十五条（节选）　省地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出省地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_83bf6fcfef56_45 : Rule :=
  ⟨"省地方性法规解释草案经省人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出省地方性法规解释草案表决稿"⟩
theorem rule_83bf6fcfef56_45 (e : Evidence) :
    review check_83bf6fcfef56_45 e = .recorded ↔ e.scope check_83bf6fcfef56_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_83bf6fcfef56_45 e = .yes ∧ e.record check_83bf6fcfef56_45.action = .yes ∧
      e.follows check_83bf6fcfef56_45.basis check_83bf6fcfef56_45.action = .yes :=
  recorded_iff check_83bf6fcfef56_45 e
example : tests check_83bf6fcfef56_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十条（节选）　地下管线建设单位按照城市道路地下管线工程建设年度计划的安排进行建设。
明示办理依据和办理记录
-/
def check_9243aba48f93_20 : Rule :=
  ⟨"地下管线建设单位", .standard, "按照城市道路地下管线工程建设年度计划的安排", "进行建设"⟩
theorem rule_9243aba48f93_20 (e : Evidence) :
    review check_9243aba48f93_20 e = .recorded ↔ e.scope check_9243aba48f93_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9243aba48f93_20 e = .yes ∧ e.record check_9243aba48f93_20.action = .yes ∧
      e.follows check_9243aba48f93_20.basis check_9243aba48f93_20.action = .yes :=
  recorded_iff check_9243aba48f93_20 e
example : tests check_9243aba48f93_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第六十五条（节选）　网信部门会同大数据主管部门按照国家数据分类分级保护制度，确定本行政区域的重要数据具体目录，对列入目录的数据进行重点保护。
明示办理依据和办理记录
-/
def check_81c10b79a073_65 : Rule :=
  ⟨"网信部门会同大数据主管部门", .standard, "按照国家数据分类分级保护制度", "确定本行政区域的重要数据具体目录，对列入目录的数据进行重点保护"⟩
theorem rule_81c10b79a073_65 (e : Evidence) :
    review check_81c10b79a073_65 e = .recorded ↔ e.scope check_81c10b79a073_65.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_81c10b79a073_65 e = .yes ∧ e.record check_81c10b79a073_65.action = .yes ∧
      e.follows check_81c10b79a073_65.basis check_81c10b79a073_65.action = .yes :=
  recorded_iff check_81c10b79a073_65 e
example : tests check_81c10b79a073_65 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第二条（节选）　县级以上各级人民政府农业、林业、畜牧、渔业、水利等行政部门（以下统称农业技术推广行政部门）在本级人民政府的领导下，按照各自的职责，负责本行政区域内的农业技术推广工作。
授权范围和办理记录
-/
def check_62363bf19671_2 : Rule :=
  ⟨"县级以上各级人民政府农业、林业、畜牧、渔业、水利等行政部门（以下统称农业技术推广行政部门）在本级人民政府的领导下，", .authorization, "按照各自的职责", "负责本行政区域内的农业技术推广工作"⟩
theorem rule_62363bf19671_2 (e : Evidence) :
    review check_62363bf19671_2 e = .recorded ↔ e.scope check_62363bf19671_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_62363bf19671_2 e = .yes ∧ e.record check_62363bf19671_2.action = .yes ∧
      e.follows check_62363bf19671_2.basis check_62363bf19671_2.action = .yes :=
  recorded_iff check_62363bf19671_2 e
example : tests check_62363bf19671_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二十七条（节选）　常务委员会根据有关法律法规和决定加强对审计和审计整改情况的监督。
明示办理依据和办理记录
-/
def check_221747cf4789_27 : Rule :=
  ⟨"常务委员会", .standard, "根据有关法律法规和决定", "加强对审计和审计整改情况的监督"⟩
theorem rule_221747cf4789_27 (e : Evidence) :
    review check_221747cf4789_27 e = .recorded ↔ e.scope check_221747cf4789_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_221747cf4789_27 e = .yes ∧ e.record check_221747cf4789_27.action = .yes ∧
      e.follows check_221747cf4789_27.basis check_221747cf4789_27.action = .yes :=
  recorded_iff check_221747cf4789_27 e
example : tests check_221747cf4789_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四十条（节选）　对村民委员会、村民监督委员会成员根据工作情况，给予适当补贴。
所据情况和办理记录
-/
def check_30bb1f1dd100_40 : Rule :=
  ⟨"对村民委员会、村民监督委员会成员", .circumstance, "根据工作情况", "给予适当补贴"⟩
theorem rule_30bb1f1dd100_40 (e : Evidence) :
    review check_30bb1f1dd100_40 e = .recorded ↔ e.scope check_30bb1f1dd100_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_30bb1f1dd100_40 e = .yes ∧ e.record check_30bb1f1dd100_40.action = .yes ∧
      e.follows check_30bb1f1dd100_40.basis check_30bb1f1dd100_40.action = .yes :=
  recorded_iff check_30bb1f1dd100_40 e
example : tests check_30bb1f1dd100_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第九条（节选）　市场监督管理部门依据有关法律、法规规定的职责，对建筑市场进行监督管理。
授权范围和办理记录
-/
def check_7e62a9b07b49_9 : Rule :=
  ⟨"市场监督管理部门", .authorization, "依据有关法律、法规规定的职责", "对建筑市场进行监督管理"⟩
theorem rule_7e62a9b07b49_9 (e : Evidence) :
    review check_7e62a9b07b49_9 e = .recorded ↔ e.scope check_7e62a9b07b49_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e62a9b07b49_9 e = .yes ∧ e.record check_7e62a9b07b49_9.action = .yes ∧
      e.follows check_7e62a9b07b49_9.basis check_7e62a9b07b49_9.action = .yes :=
  recorded_iff check_7e62a9b07b49_9 e
example : tests check_7e62a9b07b49_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十三条（节选）　建设工程质量检测单位接受委托单位委托，依照国家规定的质量标准对建设工程及其材料、设备质量进行检测，对检测结果负责。
明示办理依据和办理记录
-/
def check_7e62a9b07b49_43 : Rule :=
  ⟨"建设工程质量检测单位接受委托单位委托，", .standard, "依照国家规定的质量标准", "对建设工程及其材料、设备质量进行检测，对检测结果负责"⟩
theorem rule_7e62a9b07b49_43 (e : Evidence) :
    review check_7e62a9b07b49_43 e = .recorded ↔ e.scope check_7e62a9b07b49_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e62a9b07b49_43 e = .yes ∧ e.record check_7e62a9b07b49_43.action = .yes ∧
      e.follows check_7e62a9b07b49_43.basis check_7e62a9b07b49_43.action = .yes :=
  recorded_iff check_7e62a9b07b49_43 e
example : tests check_7e62a9b07b49_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第五条（节选）　县级以上人民政府生态环境及其他有关行政主管部门，按照各自职责负责有关循环经济的监督管理工作。
授权范围和办理记录
-/
def check_3d8e0b707c23_5 : Rule :=
  ⟨"县级以上人民政府生态环境及其他有关行政主管部门，", .authorization, "按照各自职责", "负责有关循环经济的监督管理工作"⟩
theorem rule_3d8e0b707c23_5 (e : Evidence) :
    review check_3d8e0b707c23_5 e = .recorded ↔ e.scope check_3d8e0b707c23_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d8e0b707c23_5 e = .yes ∧ e.record check_3d8e0b707c23_5.action = .yes ∧
      e.follows check_3d8e0b707c23_5.basis check_3d8e0b707c23_5.action = .yes :=
  recorded_iff check_3d8e0b707c23_5 e
example : tests check_3d8e0b707c23_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十九条（节选）　县级以上人民政府根据国家规定和循环经济发展规划要求，建立和完善循环经济评价指标体系和绩效评估体系，把发展循环经济的指标纳入目标责任制，定期考核本级部门和下级人民政府，并将考核结果向社会公布。
明示办理依据和办理记录
-/
def check_3d8e0b707c23_19 : Rule :=
  ⟨"县级以上人民政府", .standard, "根据国家规定和循环经济发展规划要求", "建立和完善循环经济评价指标体系和绩效评估体系，把发展循环经济的指标纳入目标责任制，定期考核本级部门和下级人民政府，并将考核结果向社会公布"⟩
theorem rule_3d8e0b707c23_19 (e : Evidence) :
    review check_3d8e0b707c23_19 e = .recorded ↔ e.scope check_3d8e0b707c23_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d8e0b707c23_19 e = .yes ∧ e.record check_3d8e0b707c23_19.action = .yes ∧
      e.follows check_3d8e0b707c23_19.basis check_3d8e0b707c23_19.action = .yes :=
  recorded_iff check_3d8e0b707c23_19 e
example : tests check_3d8e0b707c23_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第十三条（节选）　县级以上机关事务管理部门根据机关办公和公共服务需求，统筹安排机关办公用房，推动集中或者相对集中办公。
所据情况和办理记录
-/
def check_c400b3f14503_13 : Rule :=
  ⟨"县级以上机关事务管理部门", .circumstance, "根据机关办公和公共服务需求", "统筹安排机关办公用房，推动集中或者相对集中办公"⟩
theorem rule_c400b3f14503_13 (e : Evidence) :
    review check_c400b3f14503_13 e = .recorded ↔ e.scope check_c400b3f14503_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c400b3f14503_13 e = .yes ∧ e.record check_c400b3f14503_13.action = .yes ∧
      e.follows check_c400b3f14503_13.basis check_c400b3f14503_13.action = .yes :=
  recorded_iff check_c400b3f14503_13 e
example : tests check_c400b3f14503_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七条（节选）　省水行政主管部门所属的省渭河流域保护治理机构依照法律法规规定和受黄河流域管理机构、省人民政府及其有关行政主管部门的委托，具体负责渭河流域保护治理工作，为渭河流域统筹协调机制相关工作提供支撑保障。
授权范围和办理记录
-/
def check_872bf1468634_7 : Rule :=
  ⟨"省水行政主管部门所属的省渭河流域保护治理机构", .authorization, "依照法律法规规定和受黄河流域管理机构、省人民政府及其有关行政主管部门的委托", "具体负责渭河流域保护治理工作，为渭河流域统筹协调机制相关工作提供支撑保障"⟩
theorem rule_872bf1468634_7 (e : Evidence) :
    review check_872bf1468634_7 e = .recorded ↔ e.scope check_872bf1468634_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_872bf1468634_7 e = .yes ∧ e.record check_872bf1468634_7.action = .yes ∧
      e.follows check_872bf1468634_7.basis check_872bf1468634_7.action = .yes :=
  recorded_iff check_872bf1468634_7 e
example : tests check_872bf1468634_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十二条（节选）　爱卫会各组成部门按照职责分工，负责本部门承担的爱国卫生工作的检查监督。
授权范围和办理记录
-/
def check_ac633ebc2004_22 : Rule :=
  ⟨"爱卫会各组成部门", .authorization, "按照职责分工", "负责本部门承担的爱国卫生工作的检查监督"⟩
theorem rule_ac633ebc2004_22 (e : Evidence) :
    review check_ac633ebc2004_22 e = .recorded ↔ e.scope check_ac633ebc2004_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ac633ebc2004_22 e = .yes ∧ e.record check_ac633ebc2004_22.action = .yes ∧
      e.follows check_ac633ebc2004_22.basis check_ac633ebc2004_22.action = .yes :=
  recorded_iff check_ac633ebc2004_22 e
example : tests check_ac633ebc2004_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第七条（节选）　县级以上发展和改革、财政、林业、水利、自然资源、生态环境、科技、工业和信息化、交通运输、人力资源和社会保障、市场监督管理等有关行政主管部门按照各自职责做好与现代农业园区相关的公共服务和监督管理工作。
授权范围和办理记录
-/
def check_959e08de7261_7 : Rule :=
  ⟨"县级以上发展和改革、财政、林业、水利、自然资源、生态环境、科技、工业和信息化、交通运输、人力资源和社会保障、市场监督管理等有关行政主管部门", .authorization, "按照各自职责", "做好与现代农业园区相关的公共服务和监督管理工作"⟩
theorem rule_959e08de7261_7 (e : Evidence) :
    review check_959e08de7261_7 e = .recorded ↔ e.scope check_959e08de7261_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_959e08de7261_7 e = .yes ∧ e.record check_959e08de7261_7.action = .yes ∧
      e.follows check_959e08de7261_7.basis check_959e08de7261_7.action = .yes :=
  recorded_iff check_959e08de7261_7 e
example : tests check_959e08de7261_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第五条（节选）　县级以上人民政府建设、规划、国土资源、林业、质量技术监督等部门，按照各自的职责，做好电力设施和电能的保护工作。
授权范围和办理记录
-/
def check_4fd6db380f87_5 : Rule :=
  ⟨"县级以上人民政府建设、规划、国土资源、林业、质量技术监督等部门，", .authorization, "按照各自的职责", "做好电力设施和电能的保护工作"⟩
theorem rule_4fd6db380f87_5 (e : Evidence) :
    review check_4fd6db380f87_5 e = .recorded ↔ e.scope check_4fd6db380f87_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4fd6db380f87_5 e = .yes ∧ e.record check_4fd6db380f87_5.action = .yes ∧
      e.follows check_4fd6db380f87_5.basis check_4fd6db380f87_5.action = .yes :=
  recorded_iff check_4fd6db380f87_5 e
example : tests check_4fd6db380f87_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第五十四条（节选）　《陕西省公共信用信息条例》对公共信用信息的征集、披露和使用、异议信息处理等的规定与本条例规定不一致的，依照本条例执行。
明示办理依据和办理记录
-/
def check_4f2315f8572f_54 : Rule :=
  ⟨"《陕西省公共信用信息条例》对公共信用信息的征集、披露和使用、异议信息处理等的规定与本条例规定不一致的，", .standard, "依照本条例", "执行"⟩
theorem rule_4f2315f8572f_54 (e : Evidence) :
    review check_4f2315f8572f_54 e = .recorded ↔ e.scope check_4f2315f8572f_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4f2315f8572f_54 e = .yes ∧ e.record check_4f2315f8572f_54.action = .yes ∧
      e.follows check_4f2315f8572f_54.basis check_4f2315f8572f_54.action = .yes :=
  recorded_iff check_4f2315f8572f_54 e
example : tests check_4f2315f8572f_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十一条（节选）　审计部门按照法定职责行使监督检查权。
授权范围和办理记录
-/
def check_3a6329e2eed0_31 : Rule :=
  ⟨"审计部门", .authorization, "按照法定职责", "行使监督检查权"⟩
theorem rule_3a6329e2eed0_31 (e : Evidence) :
    review check_3a6329e2eed0_31 e = .recorded ↔ e.scope check_3a6329e2eed0_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3a6329e2eed0_31 e = .yes ∧ e.record check_3a6329e2eed0_31.action = .yes ∧
      e.follows check_3a6329e2eed0_31.basis check_3a6329e2eed0_31.action = .yes :=
  recorded_iff check_3a6329e2eed0_31 e
example : tests check_3a6329e2eed0_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第二十条（节选）　县级以上文化主管部门根据专家评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准公布，并报上一级人民政府备案。
所据情况和办理记录
-/
def check_cd97ca87bbe7_20 : Rule :=
  ⟨"县级以上文化主管部门", .circumstance, "根据专家评审委员会的审议意见和公示结果", "拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准公布，并报上一级人民政府备案"⟩
theorem rule_cd97ca87bbe7_20 (e : Evidence) :
    review check_cd97ca87bbe7_20 e = .recorded ↔ e.scope check_cd97ca87bbe7_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cd97ca87bbe7_20 e = .yes ∧ e.record check_cd97ca87bbe7_20.action = .yes ∧
      e.follows check_cd97ca87bbe7_20.basis check_cd97ca87bbe7_20.action = .yes :=
  recorded_iff check_cd97ca87bbe7_20 e
example : tests check_cd97ca87bbe7_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十八条（节选）　认定高新技术企业，按照科学技术部、财政部、国家税务总局《高新技术企业认定管理办法》办理。
明示办理依据和办理记录
-/
def check_28b65dc24aef_18 : Rule :=
  ⟨"认定高新技术企业，", .standard, "按照科学技术部、财政部、国家税务总局《高新技术企业认定管理办法》", "办理"⟩
theorem rule_28b65dc24aef_18 (e : Evidence) :
    review check_28b65dc24aef_18 e = .recorded ↔ e.scope check_28b65dc24aef_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_28b65dc24aef_18 e = .yes ∧ e.record check_28b65dc24aef_18.action = .yes ∧
      e.follows check_28b65dc24aef_18.basis check_28b65dc24aef_18.action = .yes :=
  recorded_iff check_28b65dc24aef_18 e
example : tests check_28b65dc24aef_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
