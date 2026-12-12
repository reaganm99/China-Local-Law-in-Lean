import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十四条（节选）　市、县（区）人民政府应当结合新农村建设，优化教育资源配置，逐步增加对农村中小学校、幼儿园建设的投入。
层级履行核对
-/
def check_1ac784f9fbd1_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "结合新农村建设，优化教育资源配置，逐步增加对农村中小学校、幼儿园建设的投入"⟩
theorem rule_1ac784f9fbd1_14 (e : Evidence) :
    review check_1ac784f9fbd1_14 e = .differentLevel ↔
    (e check_1ac784f9fbd1_14).area = .yes ∧ ∃ k, (e check_1ac784f9fbd1_14).category = some k ∧
      k ∉ check_1ac784f9fbd1_14.named := other_level_iff check_1ac784f9fbd1_14 e
example : tests check_1ac784f9fbd1_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第六条（节选）　市、县人民政府负责组织制定本行政区域内的城乡规划编制计划，并将编制和管理经费纳入本级财政预算。
层级职责核对
-/
def check_52f23aa4c87d_6 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .assignment, "组织制定本行政区域内的城乡规划编制计划，并将编制和管理经费纳入本级财政预算"⟩
theorem rule_52f23aa4c87d_6 (e : Evidence) :
    review check_52f23aa4c87d_6 e = .differentLevel ↔
    (e check_52f23aa4c87d_6).area = .yes ∧ ∃ k, (e check_52f23aa4c87d_6).category = some k ∧
      k ∉ check_52f23aa4c87d_6.named := other_level_iff check_52f23aa4c87d_6 e
example : tests check_52f23aa4c87d_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十五条（节选）　市、县（区）人民政府应当设立学前教育专项经费，支持学前教育机构提高保育教育质量，奖励学前教育机构和人员，培训学前教育机构保育教育人员等。
层级履行核对
-/
def check_ce006ee71984_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "设立学前教育专项经费，支持学前教育机构提高保育教育质量，奖励学前教育机构和人员，培训学前教育机构保育教育人员等"⟩
theorem rule_ce006ee71984_25 (e : Evidence) :
    review check_ce006ee71984_25 e = .differentLevel ↔
    (e check_ce006ee71984_25).area = .yes ∧ ∃ k, (e check_ce006ee71984_25).category = some k ∧
      k ∉ check_ce006ee71984_25.named := other_level_iff check_ce006ee71984_25 e
example : tests check_ce006ee71984_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
