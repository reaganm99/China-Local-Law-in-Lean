import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二十八条（节选）　市人民政府应当在上述生态空间的边界设立明确的地理界标。
层级履行核对
-/
def check_16696d088346_28 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在上述生态空间的边界设立明确的地理界标"⟩
theorem rule_16696d088346_28 (e : Evidence) :
    review check_16696d088346_28 e = .differentLevel ↔
    (e check_16696d088346_28).area = .yes ∧ ∃ k, (e check_16696d088346_28).category = some k ∧
      k ∉ check_16696d088346_28.named := other_level_iff check_16696d088346_28 e
example : tests check_16696d088346_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
