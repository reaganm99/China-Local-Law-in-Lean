import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十六条（节选）　市人民政府应当拓展并利用国际友好城市、国际机构、外国政府领事机构、海外侨胞、港澳台同胞等资源，推动与其他国家和地区政府与民间交流，服务内陆开放型经济建设。
层级履行核对
-/
def check_6021afe05ab6_36 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "拓展并利用国际友好城市、国际机构、外国政府领事机构、海外侨胞、港澳台同胞等资源，推动与其他国家和地区政府与民间交流，服务内陆开放型经济建设"⟩
theorem rule_6021afe05ab6_36 (e : Evidence) :
    review check_6021afe05ab6_36 e = .differentLevel ↔
    (e check_6021afe05ab6_36).area = .yes ∧ ∃ k, (e check_6021afe05ab6_36).category = some k ∧
      k ∉ check_6021afe05ab6_36.named := other_level_iff check_6021afe05ab6_36 e
example : tests check_6021afe05ab6_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十一条（节选）　乡、镇人民政府负责综合协调、监督等行政管理，提供必要的工作和生活条件，配合区县（自治县）农业技术推广行政部门做好乡、镇农业技术推广机构的人员管理。
层级职责核对
-/
def check_103868b70616_11 : Rule :=
  ⟨"乡、镇人民政府", [.township, .town], none, false, .assignment, "综合协调、监督等行政管理，提供必要的工作和生活条件，配合区县（自治县）农业技术推广行政部门做好乡、镇农业技术推广机构的人员管理"⟩
theorem rule_103868b70616_11 (e : Evidence) :
    review check_103868b70616_11 e = .differentLevel ↔
    (e check_103868b70616_11).area = .yes ∧ ∃ k, (e check_103868b70616_11).category = some k ∧
      k ∉ check_103868b70616_11.named := other_level_iff check_103868b70616_11 e
example : tests check_103868b70616_11 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第六条（节选）　市人民政府应当合理调整产业结构、企业结构、产品结构和能源消费结构，推动企业降低单位产值能耗和单位产品能耗，淘汰落后生产能力，改进能源的开发、加工、转换、输送、储存和供应，提高能源利用效率，建立健全绿色低碳循环发展的经济体系。
层级履行核对
-/
def check_e23e4cd68bef_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "合理调整产业结构、企业结构、产品结构和能源消费结构，推动企业降低单位产值能耗和单位产品能耗，淘汰落后生产能力，改进能源的开发、加工、转换、输送、储存和供应，提高能源利用效率，建立健全绿色低碳循环发展的经济体系"⟩
theorem rule_e23e4cd68bef_6 (e : Evidence) :
    review check_e23e4cd68bef_6 e = .differentLevel ↔
    (e check_e23e4cd68bef_6).area = .yes ∧ ∃ k, (e check_e23e4cd68bef_6).category = some k ∧
      k ∉ check_e23e4cd68bef_6.named := other_level_iff check_e23e4cd68bef_6 e
example : tests check_e23e4cd68bef_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
