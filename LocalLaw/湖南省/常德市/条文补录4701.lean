import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第二十条（节选）　县（市、区）人民政府应当分别建立城镇、农村地区的生活垃圾清扫制度，明确清扫区域、责任和标准。
层级履行核对
-/
def check_b9067eec8956_20 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "分别建立城镇、农村地区的生活垃圾清扫制度，明确清扫区域、责任和标准"⟩
theorem rule_b9067eec8956_20 (e : Evidence) :
    review check_b9067eec8956_20 e = .differentLevel ↔
    (e check_b9067eec8956_20).area = .yes ∧ ∃ k, (e check_b9067eec8956_20).category = some k ∧
      k ∉ check_b9067eec8956_20.named := other_level_iff check_b9067eec8956_20 e
example : tests check_b9067eec8956_20 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
