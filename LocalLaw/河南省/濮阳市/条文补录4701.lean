import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第十三条（节选）　市、县、区人民政府应当落实农村供水工程用地、用电和税收等优惠政策，将符合条件的农村供水工程建设和改造项目纳入地方政府专项债券支持范围，将符合条件的农村供水工程建设纳入巩固拓展脱贫攻坚成果和乡村振兴项目库，有序安排实施。
层级履行核对
-/
def check_076c07539ec0_13 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "落实农村供水工程用地、用电和税收等优惠政策，将符合条件的农村供水工程建设和改造项目纳入地方政府专项债券支持范围，将符合条件的农村供水工程建设纳入巩固拓展脱贫攻坚成果和乡村振兴项目库，有序安排实施"⟩
theorem rule_076c07539ec0_13 (e : Evidence) :
    review check_076c07539ec0_13 e = .differentLevel ↔
    (e check_076c07539ec0_13).area = .yes ∧ ∃ k, (e check_076c07539ec0_13).category = some k ∧
      k ∉ check_076c07539ec0_13.named := other_level_iff check_076c07539ec0_13 e
example : tests check_076c07539ec0_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第四条（节选）　市人民政府负责组织领导全市扬尘污染防治工作，根据大气环境保护目标和治理任务，制定扬尘污染防治总体方案，建立健全扬尘污染防治统筹协调、信息共享和资金保障等机制。
层级职责核对
-/
def check_3577e14b683f_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "组织领导全市扬尘污染防治工作，根据大气环境保护目标和治理任务，制定扬尘污染防治总体方案，建立健全扬尘污染防治统筹协调、信息共享和资金保障等机制"⟩
theorem rule_3577e14b683f_4 (e : Evidence) :
    review check_3577e14b683f_4 e = .differentLevel ↔
    (e check_3577e14b683f_4).area = .yes ∧ ∃ k, (e check_3577e14b683f_4).category = some k ∧
      k ∉ check_3577e14b683f_4.named := other_level_iff check_3577e14b683f_4 e
example : tests check_3577e14b683f_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
