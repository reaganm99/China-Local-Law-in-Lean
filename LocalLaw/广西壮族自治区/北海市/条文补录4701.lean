import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内海丝史迹的保护工作，建立海丝史迹保护协调机制，统筹解决海丝史迹保护中的重大问题。
层级职责核对
-/
def check_cdb6d0aa831b_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内海丝史迹的保护工作，建立海丝史迹保护协调机制，统筹解决海丝史迹保护中的重大问题"⟩
theorem rule_cdb6d0aa831b_5 (e : Evidence) :
    review check_cdb6d0aa831b_5 e = .differentLevel ↔
    (e check_cdb6d0aa831b_5).area = .yes ∧ ∃ k, (e check_cdb6d0aa831b_5).category = some k ∧
      k ∉ check_cdb6d0aa831b_5.named := other_level_iff check_cdb6d0aa831b_5 e
example : tests check_cdb6d0aa831b_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第四条（节选）　市、县（区）人民政府负责组织、指导、监督、保障网格化服务管理工作，统筹和督促有关部门依法履行网格化服务管理职责，并将网格化服务管理工作经费列入本级预算。
层级职责核对
-/
def check_bd1c3c02e585_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "组织、指导、监督、保障网格化服务管理工作，统筹和督促有关部门依法履行网格化服务管理职责，并将网格化服务管理工作经费列入本级预算"⟩
theorem rule_bd1c3c02e585_4 (e : Evidence) :
    review check_bd1c3c02e585_4 e = .differentLevel ↔
    (e check_bd1c3c02e585_4).area = .yes ∧ ∃ k, (e check_bd1c3c02e585_4).category = some k ∧
      k ∉ check_bd1c3c02e585_4.named := other_level_iff check_bd1c3c02e585_4 e
example : tests check_bd1c3c02e585_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第二十二条（节选）　市、县（区）人民政府应当对网格化服务管理中反映频率高、持续时间长和解决难度大的问题开展重点治理。
层级履行核对
-/
def check_bd1c3c02e585_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对网格化服务管理中反映频率高、持续时间长和解决难度大的问题开展重点治理"⟩
theorem rule_bd1c3c02e585_22 (e : Evidence) :
    review check_bd1c3c02e585_22 e = .differentLevel ↔
    (e check_bd1c3c02e585_22).area = .yes ∧ ∃ k, (e check_bd1c3c02e585_22).category = some k ∧
      k ∉ check_bd1c3c02e585_22.named := other_level_iff check_bd1c3c02e585_22 e
example : tests check_bd1c3c02e585_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
