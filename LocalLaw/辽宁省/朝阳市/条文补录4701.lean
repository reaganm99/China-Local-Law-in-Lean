import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第四条（节选）　市、县（市）区人民政府负责本行政区域内的历史文化名城保护和监督管理工作，将历史文化名城保护纳入本行政区域国民经济和社会发展规划。
层级职责核对
-/
def check_5a7a2972cd09_4 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的历史文化名城保护和监督管理工作，将历史文化名城保护纳入本行政区域国民经济和社会发展规划"⟩
theorem rule_5a7a2972cd09_4 (e : Evidence) :
    review check_5a7a2972cd09_4 e = .differentLevel ↔
    (e check_5a7a2972cd09_4).area = .yes ∧ ∃ k, (e check_5a7a2972cd09_4).category = some k ∧
      k ∉ check_5a7a2972cd09_4.named := other_level_iff check_5a7a2972cd09_4 e
example : tests check_5a7a2972cd09_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第三十九条（节选）　市、县（市）区人民政府应当对供热问题频发、诉求反映集中的住宅小区、用热单位等开展供热专项治理，对查找出的供热突出问题，制定解决方案，确定完成时限，并及时向社会公布专项治理结果。
层级履行核对
-/
def check_61d3247671f5_39 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对供热问题频发、诉求反映集中的住宅小区、用热单位等开展供热专项治理，对查找出的供热突出问题，制定解决方案，确定完成时限，并及时向社会公布专项治理结果"⟩
theorem rule_61d3247671f5_39 (e : Evidence) :
    review check_61d3247671f5_39 e = .differentLevel ↔
    (e check_61d3247671f5_39).area = .yes ∧ ∃ k, (e check_61d3247671f5_39).category = some k ∧
      k ∉ check_61d3247671f5_39.named := other_level_iff check_61d3247671f5_39 e
example : tests check_61d3247671f5_39 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十四条（节选）　市、县（市）区人民政府应当完善气象灾害预报预警体系建设，保障灾害性天气警报和气象灾害预警信号接收、播发设施的正常运行和及时更新，确保预警信息传播通道畅通、安全可靠。
层级履行核对
-/
def check_5f9258328499_24 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善气象灾害预报预警体系建设，保障灾害性天气警报和气象灾害预警信号接收、播发设施的正常运行和及时更新，确保预警信息传播通道畅通、安全可靠"⟩
theorem rule_5f9258328499_24 (e : Evidence) :
    review check_5f9258328499_24 e = .differentLevel ↔
    (e check_5f9258328499_24).area = .yes ∧ ∃ k, (e check_5f9258328499_24).category = some k ∧
      k ∉ check_5f9258328499_24.named := other_level_iff check_5f9258328499_24 e
example : tests check_5f9258328499_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第三十条（节选）　市、县（市）区人民政府应当将生活垃圾污染防治情况纳入生态环境状况和生态环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。
层级履行核对
-/
def check_56f412c2b1ac_30 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将生活垃圾污染防治情况纳入生态环境状况和生态环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告"⟩
theorem rule_56f412c2b1ac_30 (e : Evidence) :
    review check_56f412c2b1ac_30 e = .differentLevel ↔
    (e check_56f412c2b1ac_30).area = .yes ∧ ∃ k, (e check_56f412c2b1ac_30).category = some k ∧
      k ∉ check_56f412c2b1ac_30.named := other_level_iff check_56f412c2b1ac_30 e
example : tests check_56f412c2b1ac_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第七条（节选）　市人民政府负责建设全市统一的社会信用信息共享平台及其平台官方网站（以下简称市共享平台及其官方网站），汇集有关部门、组织和县（市）区人民政府建立的信用信息服务系统，实现社会信用信息跨部门、跨领域、跨地区互联互通、共享使用。
层级职责核对
-/
def check_a432044acb04_7 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "建设全市统一的社会信用信息共享平台及其平台官方网站（以下简称市共享平台及其官方网站），汇集有关部门、组织和县（市）区人民政府建立的信用信息服务系统，实现社会信用信息跨部门、跨领域、跨地区互联互通、共享使用"⟩
theorem rule_a432044acb04_7 (e : Evidence) :
    review check_a432044acb04_7 e = .differentLevel ↔
    (e check_a432044acb04_7).area = .yes ∧ ∃ k, (e check_a432044acb04_7).category = some k ∧
      k ∉ check_a432044acb04_7.named := other_level_iff check_a432044acb04_7 e
example : tests check_a432044acb04_7 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
