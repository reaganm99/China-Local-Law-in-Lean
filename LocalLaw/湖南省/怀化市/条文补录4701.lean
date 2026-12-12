import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十九条（节选）　市、县（市、区）人民政府应当积极打造市场化、法治化、国际化的一流营商环境，以最低市场准入、最简权力清单、最优审批服务、最有效监管为目标，一体推进简政放权、放管结合、优化服务改革，确保经营主体权利平等、机会平等、规则平等、待遇平等，促进投资贸易便利化。
层级履行核对
-/
def check_c32f4876f2f3_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "积极打造市场化、法治化、国际化的一流营商环境，以最低市场准入、最简权力清单、最优审批服务、最有效监管为目标，一体推进简政放权、放管结合、优化服务改革，确保经营主体权利平等、机会平等、规则平等、待遇平等，促进投资贸易便利化"⟩
theorem rule_c32f4876f2f3_19 (e : Evidence) :
    review check_c32f4876f2f3_19 e = .differentLevel ↔
    (e check_c32f4876f2f3_19).area = .yes ∧ ∃ k, (e check_c32f4876f2f3_19).category = some k ∧
      k ∉ check_c32f4876f2f3_19.named := other_level_iff check_c32f4876f2f3_19 e
example : tests check_c32f4876f2f3_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域的扬尘污染防治工作，制定扬尘污染防治专项方案，建立扬尘污染防治统筹协调、信息共享、资金保障、监测预警、责任考核机制。
层级职责核对
-/
def check_0abd37a36a3b_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域的扬尘污染防治工作，制定扬尘污染防治专项方案，建立扬尘污染防治统筹协调、信息共享、资金保障、监测预警、责任考核机制"⟩
theorem rule_0abd37a36a3b_4 (e : Evidence) :
    review check_0abd37a36a3b_4 e = .differentLevel ↔
    (e check_0abd37a36a3b_4).area = .yes ∧ ∃ k, (e check_0abd37a36a3b_4).category = some k ∧
      k ∉ check_0abd37a36a3b_4.named := other_level_iff check_0abd37a36a3b_4 e
example : tests check_0abd37a36a3b_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第四条（节选）　乡（镇）人民政府负责村庄规划和村民建房的管理、监督和服务工作，根据法律法规规章规定以及县级人民政府有关主管部门的委托，行使行政执法权。
层级职责核对
-/
def check_b4ed4de3f226_4 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .assignment, "村庄规划和村民建房的管理、监督和服务工作，根据法律法规规章规定以及县级人民政府有关主管部门的委托，行使行政执法权"⟩
theorem rule_b4ed4de3f226_4 (e : Evidence) :
    review check_b4ed4de3f226_4 e = .differentLevel ↔
    (e check_b4ed4de3f226_4).area = .yes ∧ ∃ k, (e check_b4ed4de3f226_4).category = some k ∧
      k ∉ check_b4ed4de3f226_4.named := other_level_iff check_b4ed4de3f226_4 e
example : tests check_b4ed4de3f226_4 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第五条（节选）　县（市、区）人民政府文物行政部门应当对未定级不可移动革命文物开展定期巡查。
层级履行核对
-/
def check_632cbe3493c1_5 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "文物行政部门"), false, .duty, "对未定级不可移动革命文物开展定期巡查"⟩
theorem rule_632cbe3493c1_5 (e : Evidence) :
    review check_632cbe3493c1_5 e = .differentLevel ↔
    (e check_632cbe3493c1_5).area = .yes ∧ ∃ k, (e check_632cbe3493c1_5).category = some k ∧
      k ∉ check_632cbe3493c1_5.named := other_level_iff check_632cbe3493c1_5 e
example : tests check_632cbe3493c1_5 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
