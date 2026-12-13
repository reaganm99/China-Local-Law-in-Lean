import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十八条（节选）　市人民政府应当根据大气环境质量状况，依法划定高排放非道路移动机械禁止使用区域，并向社会公布。
层级履行核对
-/
def check_f7d4b1485ddf_18 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据大气环境质量状况，依法划定高排放非道路移动机械禁止使用区域，并向社会公布"⟩
theorem rule_f7d4b1485ddf_18 (e : Evidence) :
    review check_f7d4b1485ddf_18 e = .differentLevel ↔
    (e check_f7d4b1485ddf_18).area = .yes ∧ ∃ k, (e check_f7d4b1485ddf_18).category = some k ∧
      k ∉ check_f7d4b1485ddf_18.named := other_level_iff check_f7d4b1485ddf_18 e
example : tests check_f7d4b1485ddf_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
