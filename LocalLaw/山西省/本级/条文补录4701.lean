import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第五条（节选）　省人民政府行政审批服务管理部门负责组织有关主管部门制定相关政策，指导全省开展一枚印章管审批工作。
层级职责核对
-/
def check_674456536423_5 : Rule :=
  ⟨"省人民政府", [.province], (some "行政审批服务管理部门"), false, .assignment, "组织有关主管部门制定相关政策，指导全省开展一枚印章管审批工作"⟩
theorem rule_674456536423_5 (e : Evidence) :
    review check_674456536423_5 e = .differentLevel ↔
    (e check_674456536423_5).area = .yes ∧ ∃ k, (e check_674456536423_5).category = some k ∧
      k ∉ check_674456536423_5.named := other_level_iff check_674456536423_5 e
example : tests check_674456536423_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第十三条（节选）　省人民政府行政审批服务管理部门应当建设和完善全省一体化在线政务服务平台。
层级履行核对
-/
def check_674456536423_13 : Rule :=
  ⟨"省人民政府", [.province], (some "行政审批服务管理部门"), false, .duty, "建设和完善全省一体化在线政务服务平台"⟩
theorem rule_674456536423_13 (e : Evidence) :
    review check_674456536423_13 e = .differentLevel ↔
    (e check_674456536423_13).area = .yes ∧ ∃ k, (e check_674456536423_13).category = some k ∧
      k ∉ check_674456536423_13.named := other_level_iff check_674456536423_13 e
example : tests check_674456536423_13 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第三条（节选）　县级以上人民政府专利行政主管部门负责本行政区域内的专利工作，其他有关部门在其职责范围内做好相关工作。
层级职责核对
-/
def check_917fbf72c0e2_3 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "专利行政主管部门"), false, .assignment, "本行政区域内的专利工作，其他有关部门在其职责范围内做好相关工作"⟩
theorem rule_917fbf72c0e2_3 (e : Evidence) :
    review check_917fbf72c0e2_3 e = .differentLevel ↔
    (e check_917fbf72c0e2_3).area = .yes ∧ ∃ k, (e check_917fbf72c0e2_3).category = some k ∧
      k ∉ check_917fbf72c0e2_3.named := other_level_iff check_917fbf72c0e2_3 e
example : tests check_917fbf72c0e2_3 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第四条（节选）　省人民政府负责组织编制全省乡村振兴规划，并与国民经济和社会发展规划、国土空间规划相衔接。
层级职责核对
-/
def check_49e682f66b74_4 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "组织编制全省乡村振兴规划，并与国民经济和社会发展规划、国土空间规划相衔接"⟩
theorem rule_49e682f66b74_4 (e : Evidence) :
    review check_49e682f66b74_4 e = .differentLevel ↔
    (e check_49e682f66b74_4).area = .yes ∧ ∃ k, (e check_49e682f66b74_4).category = some k ∧
      k ∉ check_49e682f66b74_4.named := other_level_iff check_49e682f66b74_4 e
example : tests check_49e682f66b74_4 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第四条（节选）　县级以上人民政府负责管理、指导、协调本行政区域内的科技成果转化工作，将科技成果转化工作纳入国民经济和社会发展计划，加强科技、教育、财政、投资、税收、人才、产业、金融、知识产权、政府采购等政策协同，为科技成果转化创造良好环境。
层级职责核对
-/
def check_fdba6997c789_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "管理、指导、协调本行政区域内的科技成果转化工作，将科技成果转化工作纳入国民经济和社会发展计划，加强科技、教育、财政、投资、税收、人才、产业、金融、知识产权、政府采购等政策协同，为科技成果转化创造良好环境"⟩
theorem rule_fdba6997c789_4 (e : Evidence) :
    review check_fdba6997c789_4 e = .differentLevel ↔
    (e check_fdba6997c789_4).area = .yes ∧ ∃ k, (e check_fdba6997c789_4).category = some k ∧
      k ∉ check_fdba6997c789_4.named := other_level_iff check_fdba6997c789_4 e
example : tests check_fdba6997c789_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十四条（节选）　县级以上人民政府负责本行政区域内治理非法超限、超载工作，并将工作经费列入本级财政预算，其所属的治超机构按照其职责做好治理非法超限、超载的相关工作。
层级职责核对
-/
def check_42190a381f1e_34 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内治理非法超限、超载工作，并将工作经费列入本级财政预算，其所属的治超机构按照其职责做好治理非法超限、超载的相关工作"⟩
theorem rule_42190a381f1e_34 (e : Evidence) :
    review check_42190a381f1e_34 e = .differentLevel ↔
    (e check_42190a381f1e_34).area = .yes ∧ ∃ k, (e check_42190a381f1e_34).category = some k ∧
      k ∉ check_42190a381f1e_34.named := other_level_iff check_42190a381f1e_34 e
example : tests check_42190a381f1e_34 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第十九条（节选）　县级以上人民政府农业农村主管部门应当将国家明令禁止使用和限制使用的农业投入品目录等信息向社会公布。
层级履行核对
-/
def check_9d0126ff3feb_19 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .duty, "将国家明令禁止使用和限制使用的农业投入品目录等信息向社会公布"⟩
theorem rule_9d0126ff3feb_19 (e : Evidence) :
    review check_9d0126ff3feb_19 e = .differentLevel ↔
    (e check_9d0126ff3feb_19).area = .yes ∧ ∃ k, (e check_9d0126ff3feb_19).category = some k ∧
      k ∉ check_9d0126ff3feb_19.named := other_level_iff check_9d0126ff3feb_19 e
example : tests check_9d0126ff3feb_19 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第二十三条（节选）　县级以上人民政府应当研究制定具体政策措施，对优先发展的战略性新兴产业集群，在土地供应、资金安排、能耗指标、基础设施、重大项目等方面予以重点支持。
层级履行核对
-/
def check_2a89dd8dc4c4_23 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "研究制定具体政策措施，对优先发展的战略性新兴产业集群，在土地供应、资金安排、能耗指标、基础设施、重大项目等方面予以重点支持"⟩
theorem rule_2a89dd8dc4c4_23 (e : Evidence) :
    review check_2a89dd8dc4c4_23 e = .differentLevel ↔
    (e check_2a89dd8dc4c4_23).area = .yes ∧ ∃ k, (e check_2a89dd8dc4c4_23).category = some k ∧
      k ∉ check_2a89dd8dc4c4_23.named := other_level_iff check_2a89dd8dc4c4_23 e
example : tests check_2a89dd8dc4c4_23 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第五十条（节选）　省人民政府统计主管部门应当研究制定、修订战略性新兴产业、新产业新业态新商业模式、知识产权密集型产业、高科技产业等统计分类标准；
层级履行核对
-/
def check_2a89dd8dc4c4_50 : Rule :=
  ⟨"省人民政府", [.province], (some "统计主管部门"), false, .duty, "研究制定、修订战略性新兴产业、新产业新业态新商业模式、知识产权密集型产业、高科技产业等统计分类标准"⟩
theorem rule_2a89dd8dc4c4_50 (e : Evidence) :
    review check_2a89dd8dc4c4_50 e = .differentLevel ↔
    (e check_2a89dd8dc4c4_50).area = .yes ∧ ∃ k, (e check_2a89dd8dc4c4_50).category = some k ∧
      k ∉ check_2a89dd8dc4c4_50.named := other_level_iff check_2a89dd8dc4c4_50 e
example : tests check_2a89dd8dc4c4_50 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第八条（节选）　省人民政府住房和城乡建设主管部门负责制定城乡环境综合治理规划编制的相关办法。
层级职责核对
-/
def check_6a364033d690_8 : Rule :=
  ⟨"省人民政府", [.province], (some "住房和城乡建设主管部门"), false, .assignment, "制定城乡环境综合治理规划编制的相关办法"⟩
theorem rule_6a364033d690_8 (e : Evidence) :
    review check_6a364033d690_8 e = .differentLevel ↔
    (e check_6a364033d690_8).area = .yes ∧ ∃ k, (e check_6a364033d690_8).category = some k ∧
      k ∉ check_6a364033d690_8.named := other_level_iff check_6a364033d690_8 e
example : tests check_6a364033d690_8 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内大数据发展应用工作，将大数据发展应用纳入国民经济和社会发展规划，确定大数据发展应用重点领域，建立大数据统筹协调机制，研究解决大数据发展应用中的重大问题。
层级职责核对
-/
def check_353f3def5c6e_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内大数据发展应用工作，将大数据发展应用纳入国民经济和社会发展规划，确定大数据发展应用重点领域，建立大数据统筹协调机制，研究解决大数据发展应用中的重大问题"⟩
theorem rule_353f3def5c6e_4 (e : Evidence) :
    review check_353f3def5c6e_4 e = .differentLevel ↔
    (e check_353f3def5c6e_4).area = .yes ∧ ∃ k, (e check_353f3def5c6e_4).category = some k ∧
      k ∉ check_353f3def5c6e_4.named := other_level_iff check_353f3def5c6e_4 e
example : tests check_353f3def5c6e_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第七条（节选）　省人民政府政务信息管理部门负责全省政务信息化建设的顶层设计、统筹协调、指导监督等工作，负责省级政务信息化项目的监督管理工作。
层级职责核对
-/
def check_353f3def5c6e_7 : Rule :=
  ⟨"省人民政府", [.province], (some "政务信息管理部门"), false, .assignment, "全省政务信息化建设的顶层设计、统筹协调、指导监督等工作，负责省级政务信息化项目的监督管理工作"⟩
theorem rule_353f3def5c6e_7 (e : Evidence) :
    review check_353f3def5c6e_7 e = .differentLevel ↔
    (e check_353f3def5c6e_7).area = .yes ∧ ∃ k, (e check_353f3def5c6e_7).category = some k ∧
      k ∉ check_353f3def5c6e_7.named := other_level_iff check_353f3def5c6e_7 e
example : tests check_353f3def5c6e_7 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第二十二条（节选）　县级以上人民政府可以根据国家产业政策和产业转型升级需要，发挥我省能源革命改革试点优势，通过制定目标电价、给予电价补贴等措施，对数据中心用电进行支持，保障电量供应。
层级权限核对
-/
def check_353f3def5c6e_22 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据国家产业政策和产业转型升级需要，发挥我省能源革命改革试点优势，通过制定目标电价、给予电价补贴等措施，对数据中心用电进行支持，保障电量供应"⟩
theorem rule_353f3def5c6e_22 (e : Evidence) :
    review check_353f3def5c6e_22 e = .differentLevel ↔
    (e check_353f3def5c6e_22).area = .yes ∧ ∃ k, (e check_353f3def5c6e_22).category = some k ∧
      k ∉ check_353f3def5c6e_22.named := other_level_iff check_353f3def5c6e_22 e
example : tests check_353f3def5c6e_22 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二十一条（节选）　省人民政府语言文字工作委员会负责组织普通话水平测试，核发普通话水平等级证书。
层级职责核对
-/
def check_9d43749ef6bb_21 : Rule :=
  ⟨"省人民政府", [.province], (some "语言文字工作委员会"), false, .assignment, "组织普通话水平测试，核发普通话水平等级证书"⟩
theorem rule_9d43749ef6bb_21 (e : Evidence) :
    review check_9d43749ef6bb_21 e = .differentLevel ↔
    (e check_9d43749ef6bb_21).area = .yes ∧ ∃ k, (e check_9d43749ef6bb_21).category = some k ∧
      k ∉ check_9d43749ef6bb_21.named := other_level_iff check_9d43749ef6bb_21 e
example : tests check_9d43749ef6bb_21 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第三条（节选）　乡、镇人民政府应当加强对林业工作的领导，设专职或者兼职人员负责林业工作。
层级履行核对
-/
def check_06e6f8ea9e51_3 : Rule :=
  ⟨"乡、镇人民政府", [.township, .town], none, false, .duty, "加强对林业工作的领导，设专职或者兼职人员负责林业工作"⟩
theorem rule_06e6f8ea9e51_3 (e : Evidence) :
    review check_06e6f8ea9e51_3 e = .differentLevel ↔
    (e check_06e6f8ea9e51_3).area = .yes ∧ ∃ k, (e check_06e6f8ea9e51_3).category = some k ∧
      k ∉ check_06e6f8ea9e51_3.named := other_level_iff check_06e6f8ea9e51_3 e
example : tests check_06e6f8ea9e51_3 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二十五条（节选）　省人民政府应当将科普成果纳入省级科学技术奖励范畴。
层级履行核对
-/
def check_af2c12cd3728_25 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "将科普成果纳入省级科学技术奖励范畴"⟩
theorem rule_af2c12cd3728_25 (e : Evidence) :
    review check_af2c12cd3728_25 e = .differentLevel ↔
    (e check_af2c12cd3728_25).area = .yes ∧ ∃ k, (e check_af2c12cd3728_25).category = some k ∧
      k ∉ check_af2c12cd3728_25.named := other_level_iff check_af2c12cd3728_25 e
example : tests check_af2c12cd3728_25 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第六条（节选）　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好家庭教育工作。
层级职责核对
-/
def check_0ca0daf1bf8e_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好家庭教育工作"⟩
theorem rule_0ca0daf1bf8e_6 (e : Evidence) :
    review check_0ca0daf1bf8e_6 e = .differentLevel ↔
    (e check_0ca0daf1bf8e_6).area = .yes ∧ ∃ k, (e check_0ca0daf1bf8e_6).category = some k ∧
      k ∉ check_0ca0daf1bf8e_6.named := other_level_iff check_0ca0daf1bf8e_6 e
example : tests check_0ca0daf1bf8e_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第二十九条（节选）　县人民政府应当定期发布古城区内鼓励类、限制类、禁止类的经营项目目录，引导古城商业等业态合理布局；
层级履行核对
-/
def check_5b7b12dccc7e_29 : Rule :=
  ⟨"县人民政府", [.county], none, false, .duty, "定期发布古城区内鼓励类、限制类、禁止类的经营项目目录，引导古城商业等业态合理布局"⟩
theorem rule_5b7b12dccc7e_29 (e : Evidence) :
    review check_5b7b12dccc7e_29 e = .differentLevel ↔
    (e check_5b7b12dccc7e_29).area = .yes ∧ ∃ k, (e check_5b7b12dccc7e_29).category = some k ∧
      k ∉ check_5b7b12dccc7e_29.named := other_level_iff check_5b7b12dccc7e_29 e
example : tests check_5b7b12dccc7e_29 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第六条（节选）　省人民政府负责组织编制全省开发区总体发展规划，构建布局合理、结构优化、功能完善、各具特色的开发区发展格局。
层级职责核对
-/
def check_ce976d69f611_6 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "组织编制全省开发区总体发展规划，构建布局合理、结构优化、功能完善、各具特色的开发区发展格局"⟩
theorem rule_ce976d69f611_6 (e : Evidence) :
    review check_ce976d69f611_6 e = .differentLevel ↔
    (e check_ce976d69f611_6).area = .yes ∧ ∃ k, (e check_ce976d69f611_6).category = some k ∧
      k ∉ check_ce976d69f611_6.named := other_level_iff check_ce976d69f611_6 e
example : tests check_ce976d69f611_6 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第六条（节选）　设区的市人民政府应当整合本级政务云平台，并与省级政务云平台对接联通，形成省市两级架构、分域管理、互联互通的全省一体化政务云平台体系。
层级履行核对
-/
def check_85f02f3fc469_6 : Rule :=
  ⟨"设区的市人民政府", [.dividedCity], none, false, .duty, "整合本级政务云平台，并与省级政务云平台对接联通，形成省市两级架构、分域管理、互联互通的全省一体化政务云平台体系"⟩
theorem rule_85f02f3fc469_6 (e : Evidence) :
    review check_85f02f3fc469_6 e = .differentLevel ↔
    (e check_85f02f3fc469_6).area = .yes ∧ ∃ k, (e check_85f02f3fc469_6).category = some k ∧
      k ∉ check_85f02f3fc469_6.named := other_level_iff check_85f02f3fc469_6 e
example : tests check_85f02f3fc469_6 =
    [.differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第七条（节选）　县（市、区）人民政府应当按照督学与学校数不少于一比五的比例配备督学；
层级履行核对
-/
def check_27bb3d4d71c2_7 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "按照督学与学校数不少于一比五的比例配备督学"⟩
theorem rule_27bb3d4d71c2_7 (e : Evidence) :
    review check_27bb3d4d71c2_7 e = .differentLevel ↔
    (e check_27bb3d4d71c2_7).area = .yes ∧ ∃ k, (e check_27bb3d4d71c2_7).category = some k ∧
      k ∉ check_27bb3d4d71c2_7.named := other_level_iff check_27bb3d4d71c2_7 e
example : tests check_27bb3d4d71c2_7 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内的文物保护工作，将文物保护事业纳入本级国民经济和社会发展规划，加强文物保护机构和队伍建设，建立健全文物保护工作机制，研究解决相关重大问题。
层级职责核对
-/
def check_b8ccdbd0218a_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的文物保护工作，将文物保护事业纳入本级国民经济和社会发展规划，加强文物保护机构和队伍建设，建立健全文物保护工作机制，研究解决相关重大问题"⟩
theorem rule_b8ccdbd0218a_4 (e : Evidence) :
    review check_b8ccdbd0218a_4 e = .differentLevel ↔
    (e check_b8ccdbd0218a_4).area = .yes ∧ ∃ k, (e check_b8ccdbd0218a_4).category = some k ∧
      k ∉ check_b8ccdbd0218a_4.named := other_level_iff check_b8ccdbd0218a_4 e
example : tests check_b8ccdbd0218a_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第十二条（节选）　县（市、区）人民政府文物行政部门应当每五年从已登记公布的未定级不可移动文物中，选择具有重大价值的不可移动文物，报本级人民政府核定公布为文物保护单位。
层级履行核对
-/
def check_b8ccdbd0218a_12 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "文物行政部门"), false, .duty, "每五年从已登记公布的未定级不可移动文物中，选择具有重大价值的不可移动文物，报本级人民政府核定公布为文物保护单位"⟩
theorem rule_b8ccdbd0218a_12 (e : Evidence) :
    review check_b8ccdbd0218a_12 e = .differentLevel ↔
    (e check_b8ccdbd0218a_12).area = .yes ∧ ∃ k, (e check_b8ccdbd0218a_12).category = some k ∧
      k ∉ check_b8ccdbd0218a_12.named := other_level_iff check_b8ccdbd0218a_12 e
example : tests check_b8ccdbd0218a_12 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三十三条（节选）　省人民政府水行政主管部门负责拟定全省节约用水政策，提出有关用水的地方标准项目，指导和监督全省节约用水工作。
层级职责核对
-/
def check_1afa8a0a96d5_33 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .assignment, "拟定全省节约用水政策，提出有关用水的地方标准项目，指导和监督全省节约用水工作"⟩
theorem rule_1afa8a0a96d5_33 (e : Evidence) :
    review check_1afa8a0a96d5_33 e = .differentLevel ↔
    (e check_1afa8a0a96d5_33).area = .yes ∧ ∃ k, (e check_1afa8a0a96d5_33).category = some k ∧
      k ∉ check_1afa8a0a96d5_33.named := other_level_iff check_1afa8a0a96d5_33 e
example : tests check_1afa8a0a96d5_33 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第二十五条（节选）　县级以上人民政府水行政主管部门应当根据河势稳定和堤防安全需要，依法划定禁止采砂区和规定禁止采砂期，并予以公告。
层级履行核对
-/
def check_5fd285067b00_25 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "根据河势稳定和堤防安全需要，依法划定禁止采砂区和规定禁止采砂期，并予以公告"⟩
theorem rule_5fd285067b00_25 (e : Evidence) :
    review check_5fd285067b00_25 e = .differentLevel ↔
    (e check_5fd285067b00_25).area = .yes ∧ ∃ k, (e check_5fd285067b00_25).category = some k ∧
      k ∉ check_5fd285067b00_25.named := other_level_iff check_5fd285067b00_25 e
example : tests check_5fd285067b00_25 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第四条（节选）　省人民政府林业草原主管部门负责湿地资源的监督管理，负责湿地保护规划的编制、湿地利用的监督管理、湿地生态保护修复工作。
层级职责核对
-/
def check_fc7b5e9e58a3_4 : Rule :=
  ⟨"省人民政府", [.province], (some "林业草原主管部门"), false, .assignment, "湿地资源的监督管理，负责湿地保护规划的编制、湿地利用的监督管理、湿地生态保护修复工作"⟩
theorem rule_fc7b5e9e58a3_4 (e : Evidence) :
    review check_fc7b5e9e58a3_4 e = .differentLevel ↔
    (e check_fc7b5e9e58a3_4).area = .yes ∧ ∃ k, (e check_fc7b5e9e58a3_4).category = some k ∧
      k ∉ check_fc7b5e9e58a3_4.named := other_level_iff check_fc7b5e9e58a3_4 e
example : tests check_fc7b5e9e58a3_4 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门负责本行政区域的科学技术进步工作，其他有关部门在各自的职责范围内负责科学技术进步的有关工作。
层级职责核对
-/
def check_ffcac9ec235b_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "科学技术行政部门"), false, .assignment, "本行政区域的科学技术进步工作，其他有关部门在各自的职责范围内负责科学技术进步的有关工作"⟩
theorem rule_ffcac9ec235b_5 (e : Evidence) :
    review check_ffcac9ec235b_5 e = .differentLevel ↔
    (e check_ffcac9ec235b_5).area = .yes ∧ ∃ k, (e check_ffcac9ec235b_5).category = some k ∧
      k ∉ check_ffcac9ec235b_5.named := other_level_iff check_ffcac9ec235b_5 e
example : tests check_ffcac9ec235b_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第二十二条（节选）　县级以上人民政府可以根据保护需要，在自愿、平等协商的基础上通过购买或者置换等方式对红色文化遗址进行保护。
层级权限核对
-/
def check_22c37e5f6dd7_22 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据保护需要，在自愿、平等协商的基础上通过购买或者置换等方式对红色文化遗址进行保护"⟩
theorem rule_22c37e5f6dd7_22 (e : Evidence) :
    review check_22c37e5f6dd7_22 e = .differentLevel ↔
    (e check_22c37e5f6dd7_22).area = .yes ∧ ∃ k, (e check_22c37e5f6dd7_22).category = some k ∧
      k ∉ check_22c37e5f6dd7_22.named := other_level_iff check_22c37e5f6dd7_22 e
example : tests check_22c37e5f6dd7_22 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第十二条（节选）　县级以上人民政府工业和信息化管理部门负责工业和信息化领域（不含能源领域）的节能监督管理工作，拟订并组织实施工业和信息化领域能源节约政策，指导行业和企业节能工作，组织协调相关重大示范工程和新产品、新技术、新设备、新材料的推广应用。
层级职责核对
-/
def check_97994a3462b1_12 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "工业和信息化管理部门"), false, .assignment, "工业和信息化领域（不含能源领域）的节能监督管理工作，拟订并组织实施工业和信息化领域能源节约政策，指导行业和企业节能工作，组织协调相关重大示范工程和新产品、新技术、新设备、新材料的推广应用"⟩
theorem rule_97994a3462b1_12 (e : Evidence) :
    review check_97994a3462b1_12 e = .differentLevel ↔
    (e check_97994a3462b1_12).area = .yes ∧ ∃ k, (e check_97994a3462b1_12).category = some k ∧
      k ∉ check_97994a3462b1_12.named := other_level_iff check_97994a3462b1_12 e
example : tests check_97994a3462b1_12 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第十三条（节选）　县级以上人民政府住房和城乡建设管理部门负责建筑节能的监督管理工作，推进新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源民用建筑应用管理等工作。
层级职责核对
-/
def check_97994a3462b1_13 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "住房和城乡建设管理部门"), false, .assignment, "建筑节能的监督管理工作，推进新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源民用建筑应用管理等工作"⟩
theorem rule_97994a3462b1_13 (e : Evidence) :
    review check_97994a3462b1_13 e = .differentLevel ↔
    (e check_97994a3462b1_13).area = .yes ∧ ∃ k, (e check_97994a3462b1_13).category = some k ∧
      k ∉ check_97994a3462b1_13.named := other_level_iff check_97994a3462b1_13 e
example : tests check_97994a3462b1_13 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第十四条（节选）　县级以上人民政府交通运输管理部门负责公路、水路交通运输的节能监督管理工作，引导运输企业加强车船用油定额管理、提高运输组织化程度和集约化水平，组织开展重点运输企业油耗统计、监测和考核工作。
层级职责核对
-/
def check_97994a3462b1_14 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "交通运输管理部门"), false, .assignment, "公路、水路交通运输的节能监督管理工作，引导运输企业加强车船用油定额管理、提高运输组织化程度和集约化水平，组织开展重点运输企业油耗统计、监测和考核工作"⟩
theorem rule_97994a3462b1_14 (e : Evidence) :
    review check_97994a3462b1_14 e = .differentLevel ↔
    (e check_97994a3462b1_14).area = .yes ∧ ∃ k, (e check_97994a3462b1_14).category = some k ∧
      k ∉ check_97994a3462b1_14.named := other_level_iff check_97994a3462b1_14 e
example : tests check_97994a3462b1_14 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十一条（节选）　县级以上人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上半年预算执行情况；
层级履行核对
-/
def check_b4b156ea0d40_21 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上半年预算执行情况"⟩
theorem rule_b4b156ea0d40_21 (e : Evidence) :
    review check_b4b156ea0d40_21 e = .differentLevel ↔
    (e check_b4b156ea0d40_21).area = .yes ∧ ∃ k, (e check_b4b156ea0d40_21).category = some k ∧
      k ∉ check_b4b156ea0d40_21.named := other_level_iff check_b4b156ea0d40_21 e
example : tests check_b4b156ea0d40_21 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第六条（节选）　县级以上人民政府商务主管部门负责本行政区域内预防和制止餐饮浪费行为的行业管理工作，建立健全预防和制止餐饮浪费的服务规范、标准体系，会同有关部门建立餐饮服务经营者预防和制止餐饮浪费工作制度。
层级职责核对
-/
def check_d1ab33cc2c2b_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "商务主管部门"), false, .assignment, "本行政区域内预防和制止餐饮浪费行为的行业管理工作，建立健全预防和制止餐饮浪费的服务规范、标准体系，会同有关部门建立餐饮服务经营者预防和制止餐饮浪费工作制度"⟩
theorem rule_d1ab33cc2c2b_6 (e : Evidence) :
    review check_d1ab33cc2c2b_6 e = .differentLevel ↔
    (e check_d1ab33cc2c2b_6).area = .yes ∧ ∃ k, (e check_d1ab33cc2c2b_6).category = some k ∧
      k ∉ check_d1ab33cc2c2b_6.named := other_level_iff check_d1ab33cc2c2b_6 e
example : tests check_d1ab33cc2c2b_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十五条（节选）　县（市、区）人民政府市场监督管理部门应当建立食品小作坊、小经营店和小摊点食品安全信用档案，记录许可或者备案信息、日常监督检查结果、违法行为查处等情况，并依法向社会公布。
层级履行核对
-/
def check_e87f9fb5337d_35 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "建立食品小作坊、小经营店和小摊点食品安全信用档案，记录许可或者备案信息、日常监督检查结果、违法行为查处等情况，并依法向社会公布"⟩
theorem rule_e87f9fb5337d_35 (e : Evidence) :
    review check_e87f9fb5337d_35 e = .differentLevel ↔
    (e check_e87f9fb5337d_35).area = .yes ∧ ∃ k, (e check_e87f9fb5337d_35).category = some k ∧
      k ∉ check_e87f9fb5337d_35.named := other_level_iff check_e87f9fb5337d_35 e
example : tests check_e87f9fb5337d_35 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第二十七条（节选）　县级以上人民政府应当因地制宜组织开展淤地坝建设，保障淤地坝建设用地，合理配置骨干坝、中型坝、小型坝；
层级履行核对
-/
def check_e0ce3311300c_27 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "因地制宜组织开展淤地坝建设，保障淤地坝建设用地，合理配置骨干坝、中型坝、小型坝"⟩
theorem rule_e0ce3311300c_27 (e : Evidence) :
    review check_e0ce3311300c_27 e = .differentLevel ↔
    (e check_e0ce3311300c_27).area = .yes ∧ ∃ k, (e check_e0ce3311300c_27).category = some k ∧
      k ∉ check_e0ce3311300c_27.named := other_level_iff check_e0ce3311300c_27 e
example : tests check_e0ce3311300c_27 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
