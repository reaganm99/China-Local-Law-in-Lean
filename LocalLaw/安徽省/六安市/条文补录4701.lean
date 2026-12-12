import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十二条（节选）　市、县（区）人民政府应当规范政务服务中心建设，推行综合窗口服务模式，实现一窗受理、综合服务，落实当场办结、一次办结、限时办结等制度。
层级履行核对
-/
def check_48e94eece620_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "规范政务服务中心建设，推行综合窗口服务模式，实现一窗受理、综合服务，落实当场办结、一次办结、限时办结等制度"⟩
theorem rule_48e94eece620_12 (e : Evidence) :
    review check_48e94eece620_12 e = .differentLevel ↔
    (e check_48e94eece620_12).area = .yes ∧ ∃ k, (e check_48e94eece620_12).category = some k ∧
      k ∉ check_48e94eece620_12.named := other_level_iff check_48e94eece620_12 e
example : tests check_48e94eece620_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第二十三条（节选）　市、县（区）人民政府及有关部门应当整合律师、公证、司法鉴定等公共法律服务资源，健全完善覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系，为市场主体提供全方位的法律服务。
层级履行核对
-/
def check_48e94eece620_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "整合律师、公证、司法鉴定等公共法律服务资源，健全完善覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系，为市场主体提供全方位的法律服务"⟩
theorem rule_48e94eece620_23 (e : Evidence) :
    review check_48e94eece620_23 e = .differentLevel ↔
    (e check_48e94eece620_23).area = .yes ∧ ∃ k, (e check_48e94eece620_23).category = some k ∧
      k ∉ check_48e94eece620_23.named := other_level_iff check_48e94eece620_23 e
example : tests check_48e94eece620_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
