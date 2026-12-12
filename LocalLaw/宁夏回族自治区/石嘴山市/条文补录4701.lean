import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第十八条（节选）　市、县（区）人民政府应当根据保护饮用水水源的实际需要，在饮用水水源准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水体，确保饮用水安全。
层级履行核对
-/
def check_ee218804171f_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据保护饮用水水源的实际需要，在饮用水水源准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水体，确保饮用水安全"⟩
theorem rule_ee218804171f_18 (e : Evidence) :
    review check_ee218804171f_18 e = .differentLevel ↔
    (e check_ee218804171f_18).area = .yes ∧ ∃ k, (e check_ee218804171f_18).category = some k ∧
      k ∉ check_ee218804171f_18.named := other_level_iff check_ee218804171f_18 e
example : tests check_ee218804171f_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
