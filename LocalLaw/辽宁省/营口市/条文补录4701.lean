import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十九条（节选）　市、县（市）区人民政府应当整合优质培训资源，构建多层次、分类别的企业经营管理者培训体系，进行系统性、针对性、专业化的理论培训；
层级履行核对
-/
def check_cb17a89e187d_19 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合优质培训资源，构建多层次、分类别的企业经营管理者培训体系，进行系统性、针对性、专业化的理论培训"⟩
theorem rule_cb17a89e187d_19 (e : Evidence) :
    review check_cb17a89e187d_19 e = .differentLevel ↔
    (e check_cb17a89e187d_19).area = .yes ∧ ∃ k, (e check_cb17a89e187d_19).category = some k ∧
      k ∉ check_cb17a89e187d_19.named := other_level_iff check_cb17a89e187d_19 e
example : tests check_cb17a89e187d_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第二十三条（节选）　市、县（市）区人民政府应当构建覆盖人才发展全过程的闭环管理体系，包括人才信息库建设、能力评估、引进服务、跟踪回访、激励保障及退出机制等环节。
层级履行核对
-/
def check_cb17a89e187d_23 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "构建覆盖人才发展全过程的闭环管理体系，包括人才信息库建设、能力评估、引进服务、跟踪回访、激励保障及退出机制等环节"⟩
theorem rule_cb17a89e187d_23 (e : Evidence) :
    review check_cb17a89e187d_23 e = .differentLevel ↔
    (e check_cb17a89e187d_23).area = .yes ∧ ∃ k, (e check_cb17a89e187d_23).category = some k ∧
      k ∉ check_cb17a89e187d_23.named := other_level_iff check_cb17a89e187d_23 e
example : tests check_cb17a89e187d_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十五条（节选）　市、县（市）区人民政府应当建立健全促进民营经济发展奖励制度，规范奖励项目、标准、程序等，对促进民营经济发展作出贡献的单位和个人予以奖励。
层级履行核对
-/
def check_f29c50d73e8b_25 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全促进民营经济发展奖励制度，规范奖励项目、标准、程序等，对促进民营经济发展作出贡献的单位和个人予以奖励"⟩
theorem rule_f29c50d73e8b_25 (e : Evidence) :
    review check_f29c50d73e8b_25 e = .differentLevel ↔
    (e check_f29c50d73e8b_25).area = .yes ∧ ∃ k, (e check_f29c50d73e8b_25).category = some k ∧
      k ∉ check_f29c50d73e8b_25.named := other_level_iff check_f29c50d73e8b_25 e
example : tests check_f29c50d73e8b_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第七条（节选）　市、县（市）区人民政府应当制定并公布基本养老服务清单，建立老年人状况统计调查和发布制度，开展基本养老服务统计监测工作，定期研究分析养老服务发展状况，根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加养老服务项目、扩大服务保障对象、提高服务标准。
层级履行核对
-/
def check_55da72512b7b_7 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定并公布基本养老服务清单，建立老年人状况统计调查和发布制度，开展基本养老服务统计监测工作，定期研究分析养老服务发展状况，根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加养老服务项目、扩大服务保障对象、提高服务标准"⟩
theorem rule_55da72512b7b_7 (e : Evidence) :
    review check_55da72512b7b_7 e = .differentLevel ↔
    (e check_55da72512b7b_7).area = .yes ∧ ∃ k, (e check_55da72512b7b_7).category = some k ∧
      k ∉ check_55da72512b7b_7.named := other_level_iff check_55da72512b7b_7 e
example : tests check_55da72512b7b_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十五条（节选）　市、县（市）区人民政府应当协调有关部门，统筹利用国家机关、事业单位以及国有企业的闲置房屋、场地等资产，改建为社区养老服务设施，并依法处理规划调整、土地房产使用性质变更、消防改造和审验等事项。
层级履行核对
-/
def check_55da72512b7b_15 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "协调有关部门，统筹利用国家机关、事业单位以及国有企业的闲置房屋、场地等资产，改建为社区养老服务设施，并依法处理规划调整、土地房产使用性质变更、消防改造和审验等事项"⟩
theorem rule_55da72512b7b_15 (e : Evidence) :
    review check_55da72512b7b_15 e = .differentLevel ↔
    (e check_55da72512b7b_15).area = .yes ∧ ∃ k, (e check_55da72512b7b_15).category = some k ∧
      k ∉ check_55da72512b7b_15.named := other_level_iff check_55da72512b7b_15 e
example : tests check_55da72512b7b_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十一条（节选）　市、县（市）区人民政府应当完善家庭养老支持政策，鼓励家庭成员与老年人共同生活或者就近居住，强化家庭养老基础作用。
层级履行核对
-/
def check_55da72512b7b_21 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善家庭养老支持政策，鼓励家庭成员与老年人共同生活或者就近居住，强化家庭养老基础作用"⟩
theorem rule_55da72512b7b_21 (e : Evidence) :
    review check_55da72512b7b_21 e = .differentLevel ↔
    (e check_55da72512b7b_21).area = .yes ∧ ∃ k, (e check_55da72512b7b_21).category = some k ∧
      k ∉ check_55da72512b7b_21.named := other_level_iff check_55da72512b7b_21 e
example : tests check_55da72512b7b_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十七条（节选）　市、县（市）区人民政府应当综合考虑本辖区老年人口状况、用餐服务需求、服务资源、服务半径等因素，合理布局社区食堂、老年助餐点等社区助餐服务场所，为有需求的老年人提供安全、卫生、方便、实惠的就餐、送餐服务，保证膳食安全和质量。
层级履行核对
-/
def check_55da72512b7b_27 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "综合考虑本辖区老年人口状况、用餐服务需求、服务资源、服务半径等因素，合理布局社区食堂、老年助餐点等社区助餐服务场所，为有需求的老年人提供安全、卫生、方便、实惠的就餐、送餐服务，保证膳食安全和质量"⟩
theorem rule_55da72512b7b_27 (e : Evidence) :
    review check_55da72512b7b_27 e = .differentLevel ↔
    (e check_55da72512b7b_27).area = .yes ∧ ∃ k, (e check_55da72512b7b_27).category = some k ∧
      k ∉ check_55da72512b7b_27.named := other_level_iff check_55da72512b7b_27 e
example : tests check_55da72512b7b_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十三条（节选）　市、县（市）区人民政府应当依托区域内资源禀赋，打造康养小镇、康养园区等康养载体，开发地方特色品牌康养项目，满足多样化养老消费需求。
层级履行核对
-/
def check_55da72512b7b_43 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托区域内资源禀赋，打造康养小镇、康养园区等康养载体，开发地方特色品牌康养项目，满足多样化养老消费需求"⟩
theorem rule_55da72512b7b_43 (e : Evidence) :
    review check_55da72512b7b_43 e = .differentLevel ↔
    (e check_55da72512b7b_43).area = .yes ∧ ∃ k, (e check_55da72512b7b_43).category = some k ∧
      k ∉ check_55da72512b7b_43.named := other_level_iff check_55da72512b7b_43 e
example : tests check_55da72512b7b_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十五条（节选）　市、县（市）区人民政府应当构建长效稳定的养老服务资金保障体系，将养老服务经费列入同级财政预算，建立与经济社会发展水平相适应的财政投入机制，根据经济社会发展状况和老年人实际需求，动态优化投入规模，确保养老服务经费稳步增长，保障养老服务设施建设、运营补贴、人才培养等经费需求。
层级履行核对
-/
def check_55da72512b7b_55 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "构建长效稳定的养老服务资金保障体系，将养老服务经费列入同级财政预算，建立与经济社会发展水平相适应的财政投入机制，根据经济社会发展状况和老年人实际需求，动态优化投入规模，确保养老服务经费稳步增长，保障养老服务设施建设、运营补贴、人才培养等经费需求"⟩
theorem rule_55da72512b7b_55 (e : Evidence) :
    review check_55da72512b7b_55 e = .differentLevel ↔
    (e check_55da72512b7b_55).area = .yes ∧ ∃ k, (e check_55da72512b7b_55).category = some k ∧
      k ∉ check_55da72512b7b_55.named := other_level_iff check_55da72512b7b_55 e
example : tests check_55da72512b7b_55 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十二条（节选）　市、县（市）区人民政府应当统筹规划，建立健全覆盖全域的养老服务应急救援体系，科学制定养老服务突发事件应急预案，定期组织开展应急演练，提高养老服务应急处置能力。
层级履行核对
-/
def check_55da72512b7b_62 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹规划，建立健全覆盖全域的养老服务应急救援体系，科学制定养老服务突发事件应急预案，定期组织开展应急演练，提高养老服务应急处置能力"⟩
theorem rule_55da72512b7b_62 (e : Evidence) :
    review check_55da72512b7b_62 e = .differentLevel ↔
    (e check_55da72512b7b_62).area = .yes ∧ ∃ k, (e check_55da72512b7b_62).category = some k ∧
      k ∉ check_55da72512b7b_62.named := other_level_iff check_55da72512b7b_62 e
example : tests check_55da72512b7b_62 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十五条（节选）　市、县（市）区人民政府应当构建完善的养老服务信用评价体系，依托公共信用信息平台，依法采集、归集和披露养老服务机构的信用信息。
层级履行核对
-/
def check_55da72512b7b_65 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "构建完善的养老服务信用评价体系，依托公共信用信息平台，依法采集、归集和披露养老服务机构的信用信息"⟩
theorem rule_55da72512b7b_65 (e : Evidence) :
    review check_55da72512b7b_65 e = .differentLevel ↔
    (e check_55da72512b7b_65).area = .yes ∧ ∃ k, (e check_55da72512b7b_65).category = some k ∧
      k ∉ check_55da72512b7b_65.named := other_level_iff check_55da72512b7b_65 e
example : tests check_55da72512b7b_65 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第六条（节选）　市、县（市）区人民政府应当重点发展热电联产集中供热，加快供热区域热网互联互通建设，逐步替代管网覆盖范围内的燃煤锅炉。
层级履行核对
-/
def check_1c75d3640d9e_6 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "重点发展热电联产集中供热，加快供热区域热网互联互通建设，逐步替代管网覆盖范围内的燃煤锅炉"⟩
theorem rule_1c75d3640d9e_6 (e : Evidence) :
    review check_1c75d3640d9e_6 e = .differentLevel ↔
    (e check_1c75d3640d9e_6).area = .yes ∧ ∃ k, (e check_1c75d3640d9e_6).category = some k ∧
      k ∉ check_1c75d3640d9e_6.named := other_level_iff check_1c75d3640d9e_6 e
example : tests check_1c75d3640d9e_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十一条（节选）　市、县（市）区人民政府应当安排民用建筑节能资金，用于既有建筑围护结构和供热系统的节能改造，以及民用建筑节能示范工程、节能项目的推广，有计划、分步骤地对既有建筑实施节能改造。
层级履行核对
-/
def check_1c75d3640d9e_11 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排民用建筑节能资金，用于既有建筑围护结构和供热系统的节能改造，以及民用建筑节能示范工程、节能项目的推广，有计划、分步骤地对既有建筑实施节能改造"⟩
theorem rule_1c75d3640d9e_11 (e : Evidence) :
    review check_1c75d3640d9e_11 e = .differentLevel ↔
    (e check_1c75d3640d9e_11).area = .yes ∧ ∃ k, (e check_1c75d3640d9e_11).category = some k ∧
      k ∉ check_1c75d3640d9e_11.named := other_level_iff check_1c75d3640d9e_11 e
example : tests check_1c75d3640d9e_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十七条（节选）　市、县（市）区人民政府应当推动未安装供热计量和室温调控装置的既有建筑进行供热节能改造，及时组织安装供热计量和室温调控装置。
层级履行核对
-/
def check_1c75d3640d9e_17 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推动未安装供热计量和室温调控装置的既有建筑进行供热节能改造，及时组织安装供热计量和室温调控装置"⟩
theorem rule_1c75d3640d9e_17 (e : Evidence) :
    review check_1c75d3640d9e_17 e = .differentLevel ↔
    (e check_1c75d3640d9e_17).area = .yes ∧ ∃ k, (e check_1c75d3640d9e_17).category = some k ∧
      k ∉ check_1c75d3640d9e_17.named := other_level_iff check_1c75d3640d9e_17 e
example : tests check_1c75d3640d9e_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第六条（节选）　市、县（市）区人民政府应当组织各机关、团体、企事业单位、街道办事处、社区等，加强城市市容和环境卫生法律、法规和科学知识的宣传教育，增强公民维护城市市容和环境卫生意识。
层级履行核对
-/
def check_b26aa68bdaf5_6 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织各机关、团体、企事业单位、街道办事处、社区等，加强城市市容和环境卫生法律、法规和科学知识的宣传教育，增强公民维护城市市容和环境卫生意识"⟩
theorem rule_b26aa68bdaf5_6 (e : Evidence) :
    review check_b26aa68bdaf5_6 e = .differentLevel ↔
    (e check_b26aa68bdaf5_6).area = .yes ∧ ∃ k, (e check_b26aa68bdaf5_6).category = some k ∧
      k ∉ check_b26aa68bdaf5_6.named := other_level_iff check_b26aa68bdaf5_6 e
example : tests check_b26aa68bdaf5_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十八条（节选）　市、县（市）区人民政府应当建立健全由政府组织协调、各部门分工负责的以气象灾害预警为先导的气象灾害应急响应机制，将气象灾害应对纳入本级突发事件应急指挥体系。
层级履行核对
-/
def check_ecbdbed0905e_18 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全由政府组织协调、各部门分工负责的以气象灾害预警为先导的气象灾害应急响应机制，将气象灾害应对纳入本级突发事件应急指挥体系"⟩
theorem rule_ecbdbed0905e_18 (e : Evidence) :
    review check_ecbdbed0905e_18 e = .differentLevel ↔
    (e check_ecbdbed0905e_18).area = .yes ∧ ∃ k, (e check_ecbdbed0905e_18).category = some k ∧
      k ∉ check_ecbdbed0905e_18.named := other_level_iff check_ecbdbed0905e_18 e
example : tests check_ecbdbed0905e_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十二条（节选）　市、县（市）区人民政府应当指导、扶持居（村）民委员会的物业管理工作。
层级履行核对
-/
def check_c3e7ee6c0924_52 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "指导、扶持居（村）民委员会的物业管理工作"⟩
theorem rule_c3e7ee6c0924_52 (e : Evidence) :
    review check_c3e7ee6c0924_52 e = .differentLevel ↔
    (e check_c3e7ee6c0924_52).area = .yes ∧ ∃ k, (e check_c3e7ee6c0924_52).category = some k ∧
      k ∉ check_c3e7ee6c0924_52.named := other_level_iff check_c3e7ee6c0924_52 e
example : tests check_c3e7ee6c0924_52 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
