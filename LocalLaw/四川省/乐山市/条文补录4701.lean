import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全违法建设的快速发现、快速报告责任制。
层级履行核对
-/
def check_2aaf9b5d74ea_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全违法建设的快速发现、快速报告责任制"⟩
theorem rule_2aaf9b5d74ea_8 (e : Evidence) :
    review check_2aaf9b5d74ea_8 e = .differentLevel ↔
    (e check_2aaf9b5d74ea_8).area = .yes ∧ ∃ k, (e check_2aaf9b5d74ea_8).category = some k ∧
      k ∉ check_2aaf9b5d74ea_8.named := other_level_iff check_2aaf9b5d74ea_8 e
example : tests check_2aaf9b5d74ea_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第二十五条（节选）　市、县（市、区）人民政府环境卫生主管部门负责组织开展厨余垃圾资源化、无害化处理工作，建立产生登记、定点回收、集中处理制度。
层级职责核对
-/
def check_2aaf9b5d74ea_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "环境卫生主管部门"), false, .assignment, "组织开展厨余垃圾资源化、无害化处理工作，建立产生登记、定点回收、集中处理制度"⟩
theorem rule_2aaf9b5d74ea_25 (e : Evidence) :
    review check_2aaf9b5d74ea_25 e = .differentLevel ↔
    (e check_2aaf9b5d74ea_25).area = .yes ∧ ∃ k, (e check_2aaf9b5d74ea_25).category = some k ∧
      k ∉ check_2aaf9b5d74ea_25.named := other_level_iff check_2aaf9b5d74ea_25 e
example : tests check_2aaf9b5d74ea_25 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第十七条（节选）　市、县级人民政府住房城乡建设主管部门应当将海绵城市建设施工等相关内容纳入监督，督促各方责任主体严格履职。
层级履行核对
-/
def check_0388459e1c40_17 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "住房城乡建设主管部门"), false, .duty, "将海绵城市建设施工等相关内容纳入监督，督促各方责任主体严格履职"⟩
theorem rule_0388459e1c40_17 (e : Evidence) :
    review check_0388459e1c40_17 e = .differentLevel ↔
    (e check_0388459e1c40_17).area = .yes ∧ ∃ k, (e check_0388459e1c40_17).category = some k ∧
      k ∉ check_0388459e1c40_17.named := other_level_iff check_0388459e1c40_17 e
example : tests check_0388459e1c40_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织水行政等主管部门将水质良好、水量稳定、适宜划定保护区的江河、湖泊、水库等地表水体或者地下水体作为集中式饮用水水源。
层级履行核对
-/
def check_ee8a81935659_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织水行政等主管部门将水质良好、水量稳定、适宜划定保护区的江河、湖泊、水库等地表水体或者地下水体作为集中式饮用水水源"⟩
theorem rule_ee8a81935659_8 (e : Evidence) :
    review check_ee8a81935659_8 e = .differentLevel ↔
    (e check_ee8a81935659_8).area = .yes ∧ ∃ k, (e check_ee8a81935659_8).category = some k ∧
      k ∉ check_ee8a81935659_8.named := other_level_iff check_ee8a81935659_8 e
example : tests check_ee8a81935659_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
