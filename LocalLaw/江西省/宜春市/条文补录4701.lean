import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第十一条（节选）　市、县（市、区）人民政府应当安排农贸市场建设资金，用于支持农贸市场新建、改建、扩建。
层级履行核对
-/
def check_b3ff1089132b_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排农贸市场建设资金，用于支持农贸市场新建、改建、扩建"⟩
theorem rule_b3ff1089132b_11 (e : Evidence) :
    review check_b3ff1089132b_11 e = .differentLevel ↔
    (e check_b3ff1089132b_11).area = .yes ∧ ∃ k, (e check_b3ff1089132b_11).category = some k ∧
      k ∉ check_b3ff1089132b_11.named := other_level_iff check_b3ff1089132b_11 e
example : tests check_b3ff1089132b_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二十六条（节选）　市、县（市、区）人民政府市场监督管理部门应当将食用农产品监督抽样检测纳入年度检验检测工作计划，定期或者不定期对农贸市场食用农产品进行抽样检测，并依法公布抽样检测结果，核查处置不合格食用农产品，督促、指导农贸市场开办者加强食品安全检测。
层级履行核对
-/
def check_b3ff1089132b_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "将食用农产品监督抽样检测纳入年度检验检测工作计划，定期或者不定期对农贸市场食用农产品进行抽样检测，并依法公布抽样检测结果，核查处置不合格食用农产品，督促、指导农贸市场开办者加强食品安全检测"⟩
theorem rule_b3ff1089132b_26 (e : Evidence) :
    review check_b3ff1089132b_26 e = .differentLevel ↔
    (e check_b3ff1089132b_26).area = .yes ∧ ∃ k, (e check_b3ff1089132b_26).category = some k ∧
      k ∉ check_b3ff1089132b_26.named := other_level_iff check_b3ff1089132b_26 e
example : tests check_b3ff1089132b_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十八条（节选）　市、县（市、区）人民政府应当弘扬健康文化，打造健康环境，培育健康人群，构建健康社会。
层级履行核对
-/
def check_1657d9fc1d42_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "弘扬健康文化，打造健康环境，培育健康人群，构建健康社会"⟩
theorem rule_1657d9fc1d42_18 (e : Evidence) :
    review check_1657d9fc1d42_18 e = .differentLevel ↔
    (e check_1657d9fc1d42_18).area = .yes ∧ ∃ k, (e check_1657d9fc1d42_18).category = some k ∧
      k ∉ check_1657d9fc1d42_18.named := other_level_iff check_1657d9fc1d42_18 e
example : tests check_1657d9fc1d42_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
