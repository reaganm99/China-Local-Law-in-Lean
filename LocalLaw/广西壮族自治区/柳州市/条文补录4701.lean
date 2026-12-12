import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第五条（节选）　区人民政府负责本行政区域内历史文化名城的保护和监督管理工作，建立城区历史文化名城保护工作协调机制。
层级职责核对
-/
def check_9134ee6f3886_5 : Rule :=
  ⟨"区人民政府", [.district], none, false, .assignment, "本行政区域内历史文化名城的保护和监督管理工作，建立城区历史文化名城保护工作协调机制"⟩
theorem rule_9134ee6f3886_5 (e : Evidence) :
    review check_9134ee6f3886_5 e = .differentLevel ↔
    (e check_9134ee6f3886_5).area = .yes ∧ ∃ k, (e check_9134ee6f3886_5).category = some k ∧
      k ∉ check_9134ee6f3886_5.named := other_level_iff check_9134ee6f3886_5 e
example : tests check_9134ee6f3886_5 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第六条（节选）　市、县（区）人民政府应当在禁钓区和非禁钓区合理设置标识标牌，分别标明禁钓区范围和垂钓禁止行为及相关注意事项。
层级履行核对
-/
def check_c07b507d3d43_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在禁钓区和非禁钓区合理设置标识标牌，分别标明禁钓区范围和垂钓禁止行为及相关注意事项"⟩
theorem rule_c07b507d3d43_6 (e : Evidence) :
    review check_c07b507d3d43_6 e = .differentLevel ↔
    (e check_c07b507d3d43_6).area = .yes ∧ ∃ k, (e check_c07b507d3d43_6).category = some k ∧
      k ∉ check_c07b507d3d43_6.named := other_level_iff check_c07b507d3d43_6 e
example : tests check_c07b507d3d43_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十五条（节选）　市、县（区）人民政府应当对柳江流域生态环境保护范围内石漠化的土地进行治理，因地制宜采取综合治理措施，修复生态系统。
层级履行核对
-/
def check_ced97e37df00_35 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对柳江流域生态环境保护范围内石漠化的土地进行治理，因地制宜采取综合治理措施，修复生态系统"⟩
theorem rule_ced97e37df00_35 (e : Evidence) :
    review check_ced97e37df00_35 e = .differentLevel ↔
    (e check_ced97e37df00_35).area = .yes ∧ ∃ k, (e check_ced97e37df00_35).category = some k ∧
      k ∉ check_ced97e37df00_35.named := other_level_iff check_ced97e37df00_35 e
example : tests check_ced97e37df00_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第七条（节选）　市、县（区）人民政府应当结合职业教育活动周、柳州企业日、柳州工匠日等活动，加强对职业教育产教融合的宣传，引导全社会支持、参与职业教育产教融合工作。
层级履行核对
-/
def check_e7f245f3fbe7_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "结合职业教育活动周、柳州企业日、柳州工匠日等活动，加强对职业教育产教融合的宣传，引导全社会支持、参与职业教育产教融合工作"⟩
theorem rule_e7f245f3fbe7_7 (e : Evidence) :
    review check_e7f245f3fbe7_7 e = .differentLevel ↔
    (e check_e7f245f3fbe7_7).area = .yes ∧ ∃ k, (e check_e7f245f3fbe7_7).category = some k ∧
      k ∉ check_e7f245f3fbe7_7.named := other_level_iff check_e7f245f3fbe7_7 e
example : tests check_e7f245f3fbe7_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
