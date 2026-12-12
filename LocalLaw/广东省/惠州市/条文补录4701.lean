import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第三条（节选）　市、县（区）人民政府负责暴雨灾害预警与响应工作的组织、领导和协调，统筹基础设施建设，健全隐患排查整治机制，制定应急预案，加强应急联动和救援力量建设，畅通区域和流域间信息共享渠道，将暴雨灾害防御工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算。
层级职责核对
-/
def check_827649f3ef20_3 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "暴雨灾害预警与响应工作的组织、领导和协调，统筹基础设施建设，健全隐患排查整治机制，制定应急预案，加强应急联动和救援力量建设，畅通区域和流域间信息共享渠道，将暴雨灾害防御工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算"⟩
theorem rule_827649f3ef20_3 (e : Evidence) :
    review check_827649f3ef20_3 e = .differentLevel ↔
    (e check_827649f3ef20_3).area = .yes ∧ ∃ k, (e check_827649f3ef20_3).category = some k ∧
      k ∉ check_827649f3ef20_3.named := other_level_iff check_827649f3ef20_3 e
example : tests check_827649f3ef20_3 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
