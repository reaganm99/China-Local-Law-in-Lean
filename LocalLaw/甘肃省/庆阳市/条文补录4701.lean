import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第三十一条（节选）　市、县（区）人民政府负责推动相关部门与乡（镇）人民政府建立联动运行的网上乡村建设规划许可、宅基地用地审查、农房建设质量安全监管等并联审批管理机制，并在乡（镇）、村便民服务中心设立的综合服务窗口，为农村村民提供审批和办证服务。
层级职责核对
-/
def check_f78c0f63a0fc_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "推动相关部门与乡（镇）人民政府建立联动运行的网上乡村建设规划许可、宅基地用地审查、农房建设质量安全监管等并联审批管理机制，并在乡（镇）、村便民服务中心设立的综合服务窗口，为农村村民提供审批和办证服务"⟩
theorem rule_f78c0f63a0fc_31 (e : Evidence) :
    review check_f78c0f63a0fc_31 e = .differentLevel ↔
    (e check_f78c0f63a0fc_31).area = .yes ∧ ∃ k, (e check_f78c0f63a0fc_31).category = some k ∧
      k ∉ check_f78c0f63a0fc_31.named := other_level_iff check_f78c0f63a0fc_31 e
example : tests check_f78c0f63a0fc_31 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十条（节选）　市、县（区）人民政府应当将停车设施用地纳入年度国有建设用地供应计划。
层级履行核对
-/
def check_75c11ec3df8f_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将停车设施用地纳入年度国有建设用地供应计划"⟩
theorem rule_75c11ec3df8f_10 (e : Evidence) :
    review check_75c11ec3df8f_10 e = .differentLevel ↔
    (e check_75c11ec3df8f_10).area = .yes ∧ ∃ k, (e check_75c11ec3df8f_10).category = some k ∧
      k ∉ check_75c11ec3df8f_10.named := other_level_iff check_75c11ec3df8f_10 e
example : tests check_75c11ec3df8f_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第三十六条（节选）　县（区）人民政府应当监督协议执行情况。
层级履行核对
-/
def check_75c11ec3df8f_36 : Rule :=
  ⟨"县（区）人民政府", [.county, .district], none, false, .duty, "监督协议执行情况"⟩
theorem rule_75c11ec3df8f_36 (e : Evidence) :
    review check_75c11ec3df8f_36 e = .differentLevel ↔
    (e check_75c11ec3df8f_36).area = .yes ∧ ∃ k, (e check_75c11ec3df8f_36).category = some k ∧
      k ∉ check_75c11ec3df8f_36.named := other_level_iff check_75c11ec3df8f_36 e
example : tests check_75c11ec3df8f_36 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
