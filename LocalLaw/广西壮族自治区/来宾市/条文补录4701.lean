import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第四条（节选）　市、县（市、区）人民政府负责领导本行政区域内农贸市场的管理工作，建立属地管理和部门协调配合、分工负责的监督管理机制。
层级职责核对
-/
def check_114f15131365_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "领导本行政区域内农贸市场的管理工作，建立属地管理和部门协调配合、分工负责的监督管理机制"⟩
theorem rule_114f15131365_4 (e : Evidence) :
    review check_114f15131365_4 e = .differentLevel ↔
    (e check_114f15131365_4).area = .yes ∧ ∃ k, (e check_114f15131365_4).category = some k ∧
      k ∉ check_114f15131365_4.named := other_level_iff check_114f15131365_4 e
example : tests check_114f15131365_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第九条（节选）　市、县（市、区）人民政府市场监督管理部门应当会同其他有关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划及其内容等。
层级履行核对
-/
def check_114f15131365_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "会同其他有关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划及其内容等"⟩
theorem rule_114f15131365_9 (e : Evidence) :
    review check_114f15131365_9 e = .differentLevel ↔
    (e check_114f15131365_9).area = .yes ∧ ∃ k, (e check_114f15131365_9).category = some k ∧
      k ∉ check_114f15131365_9.named := other_level_iff check_114f15131365_9 e
example : tests check_114f15131365_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第四条（节选）　市、县（市、区）人民政府负责领导本行政区域内的秸秆露天禁烧和综合利用工作，建立秸秆露天禁烧和综合利用工作协调机制，协调解决秸秆露天禁烧和综合利用工作中的重大事项。
层级职责核对
-/
def check_cc5b01ca839c_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "领导本行政区域内的秸秆露天禁烧和综合利用工作，建立秸秆露天禁烧和综合利用工作协调机制，协调解决秸秆露天禁烧和综合利用工作中的重大事项"⟩
theorem rule_cc5b01ca839c_4 (e : Evidence) :
    review check_cc5b01ca839c_4 e = .differentLevel ↔
    (e check_cc5b01ca839c_4).area = .yes ∧ ∃ k, (e check_cc5b01ca839c_4).category = some k ∧
      k ∉ check_cc5b01ca839c_4.named := other_level_iff check_cc5b01ca839c_4 e
example : tests check_cc5b01ca839c_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第二十二条（节选）　市、县（市、区）人民政府农业农村主管部门负责秸秆饲料化利用相关工作，推广先进的秸秆饲料化利用方式和技术，鼓励、支持秸秆饲料规模化生产，引导、鼓励畜禽养殖生产经营者采用秸秆饲料，重点推进甘蔗秸秆饲料化利用。
层级职责核对
-/
def check_cc5b01ca839c_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "秸秆饲料化利用相关工作，推广先进的秸秆饲料化利用方式和技术，鼓励、支持秸秆饲料规模化生产，引导、鼓励畜禽养殖生产经营者采用秸秆饲料，重点推进甘蔗秸秆饲料化利用"⟩
theorem rule_cc5b01ca839c_22 (e : Evidence) :
    review check_cc5b01ca839c_22 e = .differentLevel ↔
    (e check_cc5b01ca839c_22).area = .yes ∧ ∃ k, (e check_cc5b01ca839c_22).category = some k ∧
      k ∉ check_cc5b01ca839c_22.named := other_level_iff check_cc5b01ca839c_22 e
example : tests check_cc5b01ca839c_22 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第二十五条（节选）　市、县（市、区）人民政府工业和信息化主管部门负责秸秆原料化利用相关工作，积极发展以秸秆为原料的加工业，鼓励和支持以秸秆为原料的工业企业发展，提高秸秆工业化利用水平。
层级职责核对
-/
def check_cc5b01ca839c_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "工业和信息化主管部门"), false, .assignment, "秸秆原料化利用相关工作，积极发展以秸秆为原料的加工业，鼓励和支持以秸秆为原料的工业企业发展，提高秸秆工业化利用水平"⟩
theorem rule_cc5b01ca839c_25 (e : Evidence) :
    review check_cc5b01ca839c_25 e = .differentLevel ↔
    (e check_cc5b01ca839c_25).area = .yes ∧ ∃ k, (e check_cc5b01ca839c_25).category = some k ∧
      k ∉ check_cc5b01ca839c_25.named := other_level_iff check_cc5b01ca839c_25 e
example : tests check_cc5b01ca839c_25 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当支持、鼓励个人以及企业、农业经营者和其他社会组织，在本行政区域按照划片收储、集中转运、规模利用的原则，建立秸秆收储运体系。
层级履行核对
-/
def check_cc5b01ca839c_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "支持、鼓励个人以及企业、农业经营者和其他社会组织，在本行政区域按照划片收储、集中转运、规模利用的原则，建立秸秆收储运体系"⟩
theorem rule_cc5b01ca839c_28 (e : Evidence) :
    review check_cc5b01ca839c_28 e = .differentLevel ↔
    (e check_cc5b01ca839c_28).area = .yes ∧ ∃ k, (e check_cc5b01ca839c_28).category = some k ∧
      k ∉ check_cc5b01ca839c_28.named := other_level_iff check_cc5b01ca839c_28 e
example : tests check_cc5b01ca839c_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第三十条（节选）　市、县（市、区）人民政府应当根据有关规定，结合本地实际，制定秸秆综合利用的奖励、补贴政策，将秸秆综合利用的技术、设备、项目纳入奖励和资金补贴的扶持范围，并加强奖励、补贴政策的落实和宣传。
层级履行核对
-/
def check_cc5b01ca839c_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据有关规定，结合本地实际，制定秸秆综合利用的奖励、补贴政策，将秸秆综合利用的技术、设备、项目纳入奖励和资金补贴的扶持范围，并加强奖励、补贴政策的落实和宣传"⟩
theorem rule_cc5b01ca839c_30 (e : Evidence) :
    review check_cc5b01ca839c_30 e = .differentLevel ↔
    (e check_cc5b01ca839c_30).area = .yes ∧ ∃ k, (e check_cc5b01ca839c_30).category = some k ∧
      k ∉ check_cc5b01ca839c_30.named := other_level_iff check_cc5b01ca839c_30 e
example : tests check_cc5b01ca839c_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
