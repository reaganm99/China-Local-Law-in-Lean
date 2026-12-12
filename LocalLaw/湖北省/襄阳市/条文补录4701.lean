import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第六条（节选）　市、县（市、区）人民政府负责本行政区域内汉江流域水环境保护工作，分级制定和实施水环境综合治理和生态保护规划,建立健全水环境投入保障机制和生态补偿机制。
层级职责核对
-/
def check_2abe3c5e78cf_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内汉江流域水环境保护工作，分级制定和实施水环境综合治理和生态保护规划,建立健全水环境投入保障机制和生态补偿机制"⟩
theorem rule_2abe3c5e78cf_6 (e : Evidence) :
    review check_2abe3c5e78cf_6 e = .differentLevel ↔
    (e check_2abe3c5e78cf_6).area = .yes ∧ ∃ k, (e check_2abe3c5e78cf_6).category = some k ∧
      k ∉ check_2abe3c5e78cf_6.named := other_level_iff check_2abe3c5e78cf_6 e
example : tests check_2abe3c5e78cf_6 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据法律、法规的有关规定，对能够或者已经转化为文化产品、文化服务的代表性项目，在市场准入、技术改造、科技创新、信贷扶持、电子商务、品牌创建等方面给予支持。
层级履行核对
-/
def check_0211900403ca_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据法律、法规的有关规定，对能够或者已经转化为文化产品、文化服务的代表性项目，在市场准入、技术改造、科技创新、信贷扶持、电子商务、品牌创建等方面给予支持"⟩
theorem rule_0211900403ca_14 (e : Evidence) :
    review check_0211900403ca_14 e = .differentLevel ↔
    (e check_0211900403ca_14).area = .yes ∧ ∃ k, (e check_0211900403ca_14).category = some k ∧
      k ∉ check_0211900403ca_14.named := other_level_iff check_0211900403ca_14 e
example : tests check_0211900403ca_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
