import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十条（节选）　市、区（县）人民政府应当对在文明行为促进工作中成绩突出的单位和个人，给予表彰和奖励。
层级履行核对
-/
def check_830dcdfbbb1d_20 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "对在文明行为促进工作中成绩突出的单位和个人，给予表彰和奖励"⟩
theorem rule_830dcdfbbb1d_20 (e : Evidence) :
    review check_830dcdfbbb1d_20 e = .differentLevel ↔
    (e check_830dcdfbbb1d_20).area = .yes ∧ ∃ k, (e check_830dcdfbbb1d_20).category = some k ∧
      k ∉ check_830dcdfbbb1d_20.named := other_level_iff check_830dcdfbbb1d_20 e
example : tests check_830dcdfbbb1d_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第十四条（节选）　市、县（区）人民政府应当通过实施农业、工业、生活节水改造工程，水源、输水、跨流域调水等控制性工程，地下水污染防治、防风林建设及沙化土地治理、骆驼刺草场保护等生态环境保护工程，水资源与生态监测工程等，改善艾丁湖湿地生态环境。
层级履行核对
-/
def check_32a54ee923d0_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "通过实施农业、工业、生活节水改造工程，水源、输水、跨流域调水等控制性工程，地下水污染防治、防风林建设及沙化土地治理、骆驼刺草场保护等生态环境保护工程，水资源与生态监测工程等，改善艾丁湖湿地生态环境"⟩
theorem rule_32a54ee923d0_14 (e : Evidence) :
    review check_32a54ee923d0_14 e = .differentLevel ↔
    (e check_32a54ee923d0_14).area = .yes ∧ ∃ k, (e check_32a54ee923d0_14).category = some k ∧
      k ∉ check_32a54ee923d0_14.named := other_level_iff check_32a54ee923d0_14 e
example : tests check_32a54ee923d0_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
