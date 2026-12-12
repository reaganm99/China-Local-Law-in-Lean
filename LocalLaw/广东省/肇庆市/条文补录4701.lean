import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当加强和支持创新创业园区、孵化基地、众创空间等创新创业孵化载体建设，在场所用地、基础设施建设、公共管理服务等方面按照规定给予政策与资金支持，降低市场主体初创成本，提高孵化成功率。
层级履行核对
-/
def check_6712f5221ae7_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "加强和支持创新创业园区、孵化基地、众创空间等创新创业孵化载体建设，在场所用地、基础设施建设、公共管理服务等方面按照规定给予政策与资金支持，降低市场主体初创成本，提高孵化成功率"⟩
theorem rule_6712f5221ae7_24 (e : Evidence) :
    review check_6712f5221ae7_24 e = .differentLevel ↔
    (e check_6712f5221ae7_24).area = .yes ∧ ∃ k, (e check_6712f5221ae7_24).category = some k ∧
      k ∉ check_6712f5221ae7_24.named := other_level_iff check_6712f5221ae7_24 e
example : tests check_6712f5221ae7_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十一条（节选）　市、县（市、区）人民政府电力管理部门应当会同有关部门与供电企业建立用电需求提前通报机制，适时将区域规划、产业布局调整或者重大项目引进等可能引起用电负荷重大变化的信息予以通报，及时安排供电设施建设项目，保障区域电力供应和项目落地用电需求。
层级履行核对
-/
def check_0ce5bdf6fc37_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "电力管理部门"), false, .duty, "会同有关部门与供电企业建立用电需求提前通报机制，适时将区域规划、产业布局调整或者重大项目引进等可能引起用电负荷重大变化的信息予以通报，及时安排供电设施建设项目，保障区域电力供应和项目落地用电需求"⟩
theorem rule_0ce5bdf6fc37_11 (e : Evidence) :
    review check_0ce5bdf6fc37_11 e = .differentLevel ↔
    (e check_0ce5bdf6fc37_11).area = .yes ∧ ∃ k, (e check_0ce5bdf6fc37_11).category = some k ∧
      k ∉ check_0ce5bdf6fc37_11.named := other_level_iff check_0ce5bdf6fc37_11 e
example : tests check_0ce5bdf6fc37_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第十七条（节选）　县（市、区）人民政府民政部门应当会同自然资源、住房和城乡建设等部门，综合考虑本行政区域老年人口、服务资源、服务需求、服务半径等因素，合理布局社区养老服务设施，构建十五分钟居家社区养老服务圈。
层级履行核对
-/
def check_f491f052fffd_17 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "民政部门"), false, .duty, "会同自然资源、住房和城乡建设等部门，综合考虑本行政区域老年人口、服务资源、服务需求、服务半径等因素，合理布局社区养老服务设施，构建十五分钟居家社区养老服务圈"⟩
theorem rule_f491f052fffd_17 (e : Evidence) :
    review check_f491f052fffd_17 e = .differentLevel ↔
    (e check_f491f052fffd_17).area = .yes ∧ ∃ k, (e check_f491f052fffd_17).category = some k ∧
      k ∉ check_f491f052fffd_17.named := other_level_iff check_f491f052fffd_17 e
example : tests check_f491f052fffd_17 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十七条（节选）　县（市、区）人民政府应当统筹协调相关部门及电力、电视、通信等各类管线运营单位合理规划、规范建设管线，定期维护，及时对有安全隐患或者影响村容村貌的管线进行整理、清理。
层级履行核对
-/
def check_2049b3595901_47 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "统筹协调相关部门及电力、电视、通信等各类管线运营单位合理规划、规范建设管线，定期维护，及时对有安全隐患或者影响村容村貌的管线进行整理、清理"⟩
theorem rule_2049b3595901_47 (e : Evidence) :
    review check_2049b3595901_47 e = .differentLevel ↔
    (e check_2049b3595901_47).area = .yes ∧ ∃ k, (e check_2049b3595901_47).category = some k ∧
      k ∉ check_2049b3595901_47.named := other_level_iff check_2049b3595901_47 e
example : tests check_2049b3595901_47 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第十五条（节选）　市、县（市、区）人民政府市容环境卫生行政主管部门应当对市容和环境卫生责任区的责任人进行培训和指导，对其履行责任的情况进行监督、检查和考评，纳入网格化管理，建立和完善考评奖惩机制。
层级履行核对
-/
def check_6d9a4a2ff15a_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市容环境卫生行政主管部门"), false, .duty, "对市容和环境卫生责任区的责任人进行培训和指导，对其履行责任的情况进行监督、检查和考评，纳入网格化管理，建立和完善考评奖惩机制"⟩
theorem rule_6d9a4a2ff15a_15 (e : Evidence) :
    review check_6d9a4a2ff15a_15 e = .differentLevel ↔
    (e check_6d9a4a2ff15a_15).area = .yes ∧ ∃ k, (e check_6d9a4a2ff15a_15).category = some k ∧
      k ∉ check_6d9a4a2ff15a_15.named := other_level_iff check_6d9a4a2ff15a_15 e
example : tests check_6d9a4a2ff15a_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当将生活垃圾污染环境防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。
层级履行核对
-/
def check_6b16d6615c3e_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将生活垃圾污染环境防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告"⟩
theorem rule_6b16d6615c3e_33 (e : Evidence) :
    review check_6b16d6615c3e_33 e = .differentLevel ↔
    (e check_6b16d6615c3e_33).area = .yes ∧ ∃ k, (e check_6b16d6615c3e_33).category = some k ∧
      k ∉ check_6b16d6615c3e_33.named := other_level_iff check_6b16d6615c3e_33 e
example : tests check_6b16d6615c3e_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将扬尘污染应急措施纳入大气污染应急预案。
层级履行核对
-/
def check_7915c59f7f4d_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将扬尘污染应急措施纳入大气污染应急预案"⟩
theorem rule_7915c59f7f4d_12 (e : Evidence) :
    review check_7915c59f7f4d_12 e = .differentLevel ↔
    (e check_7915c59f7f4d_12).area = .yes ∧ ∃ k, (e check_7915c59f7f4d_12).category = some k ∧
      k ∉ check_7915c59f7f4d_12.named := other_level_iff check_7915c59f7f4d_12 e
example : tests check_7915c59f7f4d_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当积极将云计算、大数据、人工智能、物联网等新技术应用到暴雨灾害监测预警、分析研判、应急救援等方面，提升暴雨灾害防御的数字化、智能化水平。
层级履行核对
-/
def check_05738ec084b0_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "积极将云计算、大数据、人工智能、物联网等新技术应用到暴雨灾害监测预警、分析研判、应急救援等方面，提升暴雨灾害防御的数字化、智能化水平"⟩
theorem rule_05738ec084b0_11 (e : Evidence) :
    review check_05738ec084b0_11 e = .differentLevel ↔
    (e check_05738ec084b0_11).area = .yes ∧ ∃ k, (e check_05738ec084b0_11).category = some k ∧
      k ∉ check_05738ec084b0_11.named := other_level_iff check_05738ec084b0_11 e
example : tests check_05738ec084b0_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十条（节选）　市、县（市、区）人民政府应急管理部门应当对专业应急救援队伍、基层应急救援队伍、社会应急力量进行统筹管理和指导协调，推动各类应急救援力量开展联合培训和演练，提高协同应急、联合处置能力。
层级履行核对
-/
def check_05738ec084b0_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "应急管理部门"), false, .duty, "对专业应急救援队伍、基层应急救援队伍、社会应急力量进行统筹管理和指导协调，推动各类应急救援力量开展联合培训和演练，提高协同应急、联合处置能力"⟩
theorem rule_05738ec084b0_20 (e : Evidence) :
    review check_05738ec084b0_20 e = .differentLevel ↔
    (e check_05738ec084b0_20).area = .yes ∧ ∃ k, (e check_05738ec084b0_20).category = some k ∧
      k ∉ check_05738ec084b0_20.named := other_level_iff check_05738ec084b0_20 e
example : tests check_05738ec084b0_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当优化抗洪抢险、排水防涝、水域搜救等先进适用装备配备，在暴雨灾害易发多发区以及易受外来洪水影响的区域、重点防汛单位和气象监测站点等，加强配备卫星电话、通信无人机、应急对讲机、发电机、抽水机、大容量蓄电池等特殊装备，提高断路、断电、断网等极端情况下的应急保障能力。
层级履行核对
-/
def check_05738ec084b0_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化抗洪抢险、排水防涝、水域搜救等先进适用装备配备，在暴雨灾害易发多发区以及易受外来洪水影响的区域、重点防汛单位和气象监测站点等，加强配备卫星电话、通信无人机、应急对讲机、发电机、抽水机、大容量蓄电池等特殊装备，提高断路、断电、断网等极端情况下的应急保障能力"⟩
theorem rule_05738ec084b0_26 (e : Evidence) :
    review check_05738ec084b0_26 e = .differentLevel ↔
    (e check_05738ec084b0_26).area = .yes ∧ ∃ k, (e check_05738ec084b0_26).category = some k ∧
      k ∉ check_05738ec084b0_26.named := other_level_iff check_05738ec084b0_26 e
example : tests check_05738ec084b0_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十三条（节选）　市、县（市、区）人民政府及其有关部门应当根据暴雨灾害发展情况，按规定适时调整应急响应级别，或者作出解除应急响应决定，并向社会公告。
层级履行核对
-/
def check_05738ec084b0_43 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "根据暴雨灾害发展情况，按规定适时调整应急响应级别，或者作出解除应急响应决定，并向社会公告"⟩
theorem rule_05738ec084b0_43 (e : Evidence) :
    review check_05738ec084b0_43 e = .differentLevel ↔
    (e check_05738ec084b0_43).area = .yes ∧ ∃ k, (e check_05738ec084b0_43).category = some k ∧
      k ∉ check_05738ec084b0_43.named := other_level_iff check_05738ec084b0_43 e
example : tests check_05738ec084b0_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
