import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文节选
第四条（节选）　县级以上人民政府应当结合本地资源优势和产业优势，加快培育热带特色高效农业全产业链，统筹布局农产品生产、加工、流通，完善全产业链综合支持政策和产业链利益联结机制，推动劳动力、土地、资本、技术、数据等生产要素向重点产业链聚集，建设现代农业产业园、产业集群、产业强镇，促进农村一二三产业融合发展。
层级履行核对
-/
def check_06db1280a219_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "结合本地资源优势和产业优势，加快培育热带特色高效农业全产业链，统筹布局农产品生产、加工、流通，完善全产业链综合支持政策和产业链利益联结机制，推动劳动力、土地、资本、技术、数据等生产要素向重点产业链聚集，建设现代农业产业园、产业集群、产业强镇，促进农村一二三产业融合发展"⟩
theorem rule_06db1280a219_4 (e : Evidence) :
    review check_06db1280a219_4 e = .differentLevel ↔
    (e check_06db1280a219_4).area = .yes ∧ ∃ k, (e check_06db1280a219_4).category = some k ∧
      k ∉ check_06db1280a219_4.named := other_level_iff check_06db1280a219_4 e
example : tests check_06db1280a219_4 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十四条（节选）　省人民政府民政部门应当为机构养老服务提供服务合同示范文本。
层级履行核对
-/
def check_0fd56186d8c8_14 : Rule :=
  ⟨"省人民政府", [.province], (some "民政部门"), false, .duty, "为机构养老服务提供服务合同示范文本"⟩
theorem rule_0fd56186d8c8_14 (e : Evidence) :
    review check_0fd56186d8c8_14 e = .differentLevel ↔
    (e check_0fd56186d8c8_14).area = .yes ∧ ∃ k, (e check_0fd56186d8c8_14).category = some k ∧
      k ∉ check_0fd56186d8c8_14.named := other_level_iff check_0fd56186d8c8_14 e
example : tests check_0fd56186d8c8_14 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第九条（节选）　县级以上人民政府可以根据本级政府采购项目组织集中采购的需要设立集中采购机构，并报上一级人民政府备案。
层级权限核对
-/
def check_fcd4a79e07d1_9 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据本级政府采购项目组织集中采购的需要设立集中采购机构，并报上一级人民政府备案"⟩
theorem rule_fcd4a79e07d1_9 (e : Evidence) :
    review check_fcd4a79e07d1_9 e = .differentLevel ↔
    (e check_fcd4a79e07d1_9).area = .yes ∧ ∃ k, (e check_fcd4a79e07d1_9).category = some k ∧
      k ∉ check_fcd4a79e07d1_9.named := other_level_iff check_fcd4a79e07d1_9 e
example : tests check_fcd4a79e07d1_9 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第三十八条（节选）　乡镇人民政府应当对村民委员会及其成员执行《村民委员会组织法》和本办法的情况进行监督检查，每年定期进行一次检查考核，依法受理对违法行为的举报，并按职责分工负责调查处理，保障村民实行自治。
层级履行核对
-/
def check_c0a2890281fb_38 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "对村民委员会及其成员执行《村民委员会组织法》和本办法的情况进行监督检查，每年定期进行一次检查考核，依法受理对违法行为的举报，并按职责分工负责调查处理，保障村民实行自治"⟩
theorem rule_c0a2890281fb_38 (e : Evidence) :
    review check_c0a2890281fb_38 e = .differentLevel ↔
    (e check_c0a2890281fb_38).area = .yes ∧ ∃ k, (e check_c0a2890281fb_38).category = some k ∧
      k ∉ check_c0a2890281fb_38.named := other_level_iff check_c0a2890281fb_38 e
example : tests check_c0a2890281fb_38 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第十八条（节选）　省人民政府无线电主管部门可以开放部分无线电频率作为公共无线电频率，并制定公共无线电频率的适用范围、功率等技术规范，向社会公布。
层级权限核对
-/
def check_f42452526143_18 : Rule :=
  ⟨"省人民政府", [.province], (some "无线电主管部门"), false, .power, "开放部分无线电频率作为公共无线电频率，并制定公共无线电频率的适用范围、功率等技术规范，向社会公布"⟩
theorem rule_f42452526143_18 (e : Evidence) :
    review check_f42452526143_18 e = .differentLevel ↔
    (e check_f42452526143_18).area = .yes ∧ ∃ k, (e check_f42452526143_18).category = some k ∧
      k ∉ check_f42452526143_18.named := other_level_iff check_f42452526143_18 e
example : tests check_f42452526143_18 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十三条（节选）　省人民政府无线电主管部门负责组织对本省无线电电磁环境和无线电台（站）信号的监测，对监测中发现的问题责令有关单位或者个人限期整改，并定期向社会公布无线电电磁环境状况。
层级职责核对
-/
def check_f42452526143_33 : Rule :=
  ⟨"省人民政府", [.province], (some "无线电主管部门"), false, .assignment, "组织对本省无线电电磁环境和无线电台（站）信号的监测，对监测中发现的问题责令有关单位或者个人限期整改，并定期向社会公布无线电电磁环境状况"⟩
theorem rule_f42452526143_33 (e : Evidence) :
    review check_f42452526143_33 e = .differentLevel ↔
    (e check_f42452526143_33).area = .yes ∧ ∃ k, (e check_f42452526143_33).category = some k ∧
      k ∉ check_f42452526143_33.named := other_level_iff check_f42452526143_33 e
example : tests check_f42452526143_33 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十八条（节选）　省人民政府无线电主管部门可以根据需要，委托无线电技术服务机构或者企业开展无线电监测和检测工作。
层级权限核对
-/
def check_f42452526143_48 : Rule :=
  ⟨"省人民政府", [.province], (some "无线电主管部门"), false, .power, "根据需要，委托无线电技术服务机构或者企业开展无线电监测和检测工作"⟩
theorem rule_f42452526143_48 (e : Evidence) :
    review check_f42452526143_48 e = .differentLevel ↔
    (e check_f42452526143_48).area = .yes ∧ ∃ k, (e check_f42452526143_48).category = some k ∧
      k ∉ check_f42452526143_48.named := other_level_iff check_f42452526143_48 e
example : tests check_f42452526143_48 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第十四条（节选）　省人民政府农业农村主管部门可以根据国家规定和本省动物疫病控制需要，提出禁止免疫病种，报省人民政府批准后向社会公布。
层级权限核对
-/
def check_3a76c6a7c110_14 : Rule :=
  ⟨"省人民政府", [.province], (some "农业农村主管部门"), false, .power, "根据国家规定和本省动物疫病控制需要，提出禁止免疫病种，报省人民政府批准后向社会公布"⟩
theorem rule_3a76c6a7c110_14 (e : Evidence) :
    review check_3a76c6a7c110_14 e = .differentLevel ↔
    (e check_3a76c6a7c110_14).area = .yes ∧ ∃ k, (e check_3a76c6a7c110_14).category = some k ∧
      k ∉ check_3a76c6a7c110_14.named := other_level_iff check_3a76c6a7c110_14 e
example : tests check_3a76c6a7c110_14 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内生态保护红线的监督管理，并将生态保护红线的监督管理工作作为政府及其负责人环境保护考核评价的内容。
层级职责核对
-/
def check_5b94af03ea2b_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内生态保护红线的监督管理，并将生态保护红线的监督管理工作作为政府及其负责人环境保护考核评价的内容"⟩
theorem rule_5b94af03ea2b_5 (e : Evidence) :
    review check_5b94af03ea2b_5 e = .differentLevel ↔
    (e check_5b94af03ea2b_5).area = .yes ∧ ∃ k, (e check_5b94af03ea2b_5).category = some k ∧
      k ∉ check_5b94af03ea2b_5.named := other_level_iff check_5b94af03ea2b_5 e
example : tests check_5b94af03ea2b_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二十条（节选）　县级以上人民政府财政主管部门负责审核资金分配建议方案和下达预算，组织开展预算绩效管理和预算监管。
层级职责核对
-/
def check_edc8d98f497f_20 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政主管部门"), false, .assignment, "审核资金分配建议方案和下达预算，组织开展预算绩效管理和预算监管"⟩
theorem rule_edc8d98f497f_20 (e : Evidence) :
    review check_edc8d98f497f_20 e = .differentLevel ↔
    (e check_edc8d98f497f_20).area = .yes ∧ ∃ k, (e check_edc8d98f497f_20).category = some k ∧
      k ∉ check_edc8d98f497f_20.named := other_level_iff check_edc8d98f497f_20 e
example : tests check_edc8d98f497f_20 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第二十七条（节选）　省人民政府发展改革部门应当因地制宜推动传统能源与风能、太阳能等新能源协同发展；
层级履行核对
-/
def check_b939f600d908_27 : Rule :=
  ⟨"省人民政府", [.province], (some "发展改革部门"), false, .duty, "因地制宜推动传统能源与风能、太阳能等新能源协同发展"⟩
theorem rule_b939f600d908_27 (e : Evidence) :
    review check_b939f600d908_27 e = .differentLevel ↔
    (e check_b939f600d908_27).area = .yes ∧ ∃ k, (e check_b939f600d908_27).category = some k ∧
      k ∉ check_b939f600d908_27.named := other_level_iff check_b939f600d908_27 e
example : tests check_b939f600d908_27 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第十六条（节选）　县级以上人民政府工业和信息化主管部门负责工业节能的监督管理工作，组织实施工业节能技术政策，推进工业结构调整优化，推动企业节能技术改造，推广应用工业节能新工艺、新技术、新设备和新产品，淘汰落后产能。
层级职责核对
-/
def check_2eb23fab9946_16 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "工业和信息化主管部门"), false, .assignment, "工业节能的监督管理工作，组织实施工业节能技术政策，推进工业结构调整优化，推动企业节能技术改造，推广应用工业节能新工艺、新技术、新设备和新产品，淘汰落后产能"⟩
theorem rule_2eb23fab9946_16 (e : Evidence) :
    review check_2eb23fab9946_16 e = .differentLevel ↔
    (e check_2eb23fab9946_16).area = .yes ∧ ∃ k, (e check_2eb23fab9946_16).category = some k ∧
      k ∉ check_2eb23fab9946_16.named := other_level_iff check_2eb23fab9946_16 e
example : tests check_2eb23fab9946_16 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
